# Delete Scan

Handles secure single-scan deletion and coordinates cleanup of all associated
durable image, video, standalone-audio, and derived spectrogram-thumbnail media
in Cloudflare R2 (`media.merian.app`).

## Architecture

To enforce clean routing boundaries and prevent IDOR exploits, the logic is
decoupled:

- **`index.ts`**: Validates the JSON payload and `scanId`, then passes the
  verified session owner to `handler.ts`.
- **`handler.ts`**: Calls the service-only deletion RPC. Only after that
  transaction accepts deletion does it collect source and derived media, require
  every R2 delete to return 2xx/idempotent 404, and call the completion RPC that
  removes the database row.
- **`db.ts`**: Persists the owner-bound deletion request, distinguishes a real
  missing row from a database failure, reads the now-immutable canonical media
  snapshot, and completes deletion through the guarded RPC. Relational or RPC
  failures bubble to the shared public error boundary.

An observation enrolled in versioned identification history rejects this legacy
request with HTTP `409` and code `legacy_observation_delete_requires_upgrade`.
The rejection creates no tombstone and performs no media lookup, external
erasure, or deletion completion. An old request may be a queued replacement
deletion and is not authorization to erase all retained analyses.

Every finished private capture is enrolled, so a person deleting one sends the
optional Boolean `includesHistory: true`. `db.ts` then calls
`request_observation_deletion`, which applies the same ownership check, terminal
settlement and permanent tombstone as `request_scan_deletion` without the
history refusal. Completing the deletion removes the observation, its
identification history and its private evidence rows. A missing or false field
keeps the refusal, and a non-Boolean value is rejected with HTTP `400`. The
refusal is never returned for an explicit request; `db.ts` treats it there as an
invalid state.

The app sends the field only for a pending deletion whose saved intent is
`explicitUserDeletion` for the current account. Replacement and
automatic-retention deletions still omit it, and the app holds them durably when
the server refuses. Missing legacy provenance is quarantined before dispatch.
Reconciling those held requests remains required by the
[activation hold](../../../../docs/backend-and-data/06-supabase-deployment-runbook.md#observation-analysis-history-activation-hold).

The
[native deletion contract](../../../../docs/backend-and-data/01-offline-sync-pipeline.md#2-cloud-deletion-tasking-pendingclouddeletiontask)
owns hold persistence, continuation paging and restart behavior. The
[support diagnostics](../../../../docs/development-guides/04-logging-and-debugging.md#legacy-history-deletion-holds)
distinguish an unaccepted legacy request from an accepted server tombstone
awaiting cleanup.

`internal.scan_deletion_tombstones` is the durable generation fence. It is
written before external erasure and retained after completion. Scan
insert/update, inference claim, finalization, replay, and owner-row recovery all
fail closed for a tombstoned UUID. A lost HTTP response is therefore safe: the
iOS `PendingCloudDeletionTask` retries, R2 absence is idempotent, and no stale
device can recreate the observation while deletion is incomplete or after it
finishes. The owner UUID exists only while erasure is pending; successful
completion or account deletion clears that linkage without removing the scan
UUID fence.

The iOS `PendingCloudDeletionTask` provides the immediate retry path, but is not
the sole durability mechanism. `reconcile-scan-deletions` leases and
deadline-drains pending server tombstones every five minutes, with
compare-before-release retry semantics. The independent Scan Media Health
Monitor alerts on expired leases, backlog, and oldest-pending age even when the
database scheduler or Vault dispatch configuration is absent.

The media helper does not rely on a prefix alone. Every candidate must be an
exact HTTPS URL on `media.merian.app` whose key has the flat canonical shape
`public_uploads/{free|pro}/{verified-owner-uuid}/{safe-filename}`. URLs for a
different owner, nested/dot paths, query strings, credentials, fragments,
avatars, staging objects, and malformed names are rejected without logging the
value. This prevents a poisoned database row from turning the service-role
delete path into cross-user object deletion.

Authenticated Data API roles cannot insert/delete scans or update ownership,
media, privacy, or model-result columns. Current iOS releases use the
owner-derived `update_owned_scan_custom_tags` and
`update_owned_scan_identification_review` RPCs. A temporary five-column UPDATE
grant remains solely for already-installed clients and must be removed after the
minimum supported app version contains those RPC call sites.
