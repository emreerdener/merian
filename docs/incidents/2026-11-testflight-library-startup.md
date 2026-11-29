# Incident: TestFlight library startup and protocol compatibility

- **Date detected:** 2026-11-28
- **Status:** Protocol defect mitigated in source; local-store failure
  investigating
- **Affected versions/environments:** Naturebook 1.1.0 (275), existing beta
  backend
- **Affected surfaces:** iOS persistent startup, Supabase scan read policies
- **Current contracts:**
  [Startup recovery](../backend-and-data/08-startup-store-recovery.md),
  [protocol compatibility](../backend-and-data/22-gemini-generation3-release.md)

## Summary and impact

After a TestFlight update, the app displayed an update-required alert, an
unavailable local library, and a retained-observation restoration warning. The
Profile message confirmed the persistent bootstrap boundary fallback. Existing
database, WAL and SHM files were present in a bounded read-only device metadata
listing. Their contents and integrity were not inspected; recovery and data loss
cannot be determined from file presence.

The device reports version 1.1.0 (275). Multiple local archives share that
version/build, so the installed source revision and predecessor schema remain
unproven. No reset, sign-out, installation or scan-content inspection occurred.

## Detection and timeline

| Time (UTC)             | Event                                                                                                | Evidence status              |
| ---------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------- |
| 2026-11-29 02:09–02:18 | Update alert and library safe mode shown after TestFlight update                                     | User screenshots             |
| 2026-11-29 02:29:40    | Hosted review-reader definition admits exactly protocol 6, not native protocol 7                     | Read-only catalog inspection |
| 2026-11-29             | Fresh disposable replay rejects protocol 7 before repair and passes the focused regression afterward | Local executed evidence      |

## Root cause and reproduction

The native Supabase client sends identification protocol 7. Scan read policies
call `internal.require_identification_review_reader(jsonb)`, whose legacy
predicate admits only protocol 6 for reviewed/community-linked records. Those
reads raise `PT426 client_update_required`. The app retains that rejection by
account and version/build, so an alert alone does not establish a fresh
rejection.

The independent local-store failure is unresolved. The exact safe-mode message
maps to the outer bootstrap catch, which covers session acquisition and later
boundary failures. It does not prove that migration was never attempted. That
catch previously discarded diagnostics, explaining the missing diagnostic
export.

A strict no-symlink directory walk rejects the system `/var` alias in a local
host reproduction. This is a hypothesis for the phone, not its diagnosed cause.
No path normalization or filesystem protection was changed on that basis.

## Repository mitigation

Forward migration
`20261129023034_allow_protocol7_identification_review_readers.sql` admits
explicit protocols 6 and 7. Its exact-one predicate guard rejects unexpected
source drift. It changes no row ownership, grants, provider assignments or
activation controls.

Native startup now retains a sanitized boundary stage, build identity, error
codes and system path categories for the existing diagnostics UI. It retains no
container paths or user content. Database opening, retry admission and recovery
remain unchanged. Sanitized boundary summaries are shareable without an App
Store receipt so locally signed Release builds can expose this failure; other
diagnostics retain Debug/TestFlight eligibility.

Initial validation used `48c06f1555497ebdae545a0adff58407adab763a`. Preparation
also preserves its observer-only main successor `372cbb46d`; that integration
changes no tested native or database runtime source. Source manifests and run
receipts are retained under `.artifacts/startup-incident-20261128/`; these are
local evidence, not a release.

## Regression coverage and candidate validation

- Managed native tests: 35 passed across `StartupStoreDiagnosticTests`,
  `ModelContainerBootstrapperTests`, `PersistentStoreBootstrapSessionTests` and
  `StoreRecoveryArchitectureTests`. XCResult:
  `.artifacts/local-ios/cdf58368d9564a4690b13ad7a431c6b6.xcresult`.
- Disposable pre-repair test reproduced `client_update_required`; all 11 focused
  post-repair assertions passed, including owner/public access, private-row
  denial, unsupported protocols and absent/malformed headers.
- Migration static contracts: 605 passed across 160 files.
- Migration guardrails, managed preflight, 16 preflight-policy checks, generated
  project/resource checks and formatting passed.
- Independent read-only review found no remaining contract blocker after the
  drift guard and public/denial cases were added.
- Complete disposable catalog gate: 221 files and 12,506 assertions passed. The
  private test project was stopped and removed successfully. Standard and other
  owners’ local databases were unchanged.
- Complete portable iOS tooling gate (`make test-ios-ci-tooling`) passed.
- The subsequent receipt-independent boundary-sharing change passed all 14
  focused diagnostic/app-root tests, plus 15 preflight-policy checks. Its
  XCResult is `.artifacts/local-ios/4e8d14631e72422ea7a9f3acbde1e373.xcresult`.
  Previously completed database and unchanged native checks are reused.

## Production deployment and runtime verification

**Not performed.** No hosted repair, phone update or successful library
reopening is claimed. A signed diagnostic candidate has not been prepared by the
simulator test run. Deployment and installation require their separately scoped
approval.

## Data recovery

**Not performed.** Preserve existing stores and media while obtaining the actual
startup diagnostic. Do not clear or move the library to bypass the failure.

## Privacy and security review

Evidence excludes credentials, personal data, coordinates, auth state and
production response bodies. Hosted inspection read routine metadata only.
Synthetic regression cases retain private-row and unsupported-reader denial.

## Exit criteria and follow-ups

- [x] Protocol failure reproduced and source repair independently reviewed.
- [x] Complete local candidate gates and record their dispositions.
- [ ] Authorize and deploy the exact compatibility repair to the named beta
      target.
- [ ] Prepare and authorize a diagnostic phone update; obtain its startup error.
- [ ] Resolve the actual persistent-store failure and verify preserved library
      access.
- [ ] Verify compatibility recovery, including retained update-required state.
- [ ] Establish whether any data recovery is needed before incident closure.

Automatic prompts remain paused throughout this investigation.

## Dated corrections

None yet.
