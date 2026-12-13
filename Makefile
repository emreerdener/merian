.PHONY: help validate-markdown-format test-markdown-format-tooling validate-agent-assets xcodegen validate-ios-project validate-ios-event-routing validate-ios-privacy-manifest validate-ios-transport-security validate-ios-versioning test-ios-project-resources test-ios-event-routing test-ios-privacy-manifest test-ios-transport-security test-ios-archive-validation test-ios-exported-ipa-validation test-ios-versioning test-ios-xcode-release-workflow test-ios-ci-tooling validate-ios-migration-guardrails generate-edge-dto-contract generate-captured-media-dto-contract validate-captured-media-dto-contract validate-edge-dto-contract test-supabase-tooling validate-supabase-migrations test-supabase-privileged-routines audit-supabase-privileged-routines audit-ghost-users cleanup-ghost-users audit-revenuecat-customers cleanup-revenuecat-shells reset-revenuecat-customers-prelaunch grant-beta-pro grant-account-access db-push functions-deploy

SUPABASE_WORKDIR := services

.PHONY: ios-local-build ios-local-test ios-build-storage ios-clean-build-cache test-ios-local-build ios-fast-preflight test-ios-fast-preflight

help:
	@printf "Available targets:\n"
	@printf "  make validate-markdown-format         Check changed and untracked Markdown formatting\n"
	@printf "  make test-markdown-format-tooling     Test the diff-aware Markdown format checker\n"
	@printf "  make validate-agent-assets            Validate Codex skills, agents, pointers, and eval infrastructure\n"
	@printf "  make xcodegen                         Regenerate Merian.xcodeproj from project.yml\n"
	@printf "  make ios-local-build ARGS='...'       Run local validation with reusable build caches\n"
	@printf "  make ios-local-test ARGS='...'        Run local tests on a disposable simulator\n"
	@printf "  make ios-build-storage                Report free space and largest build/report folders\n"
	@printf "  make ios-clean-build-cache            Preview managed build cleanup (ARGS=--apply to delete)\n"
	@printf "  iOS release: Product > Archive, then Organizer > Distribute App\n"
	@printf "  make validate-ios-project             Check generated iOS project guardrails\n"
	@printf "  make validate-ios-event-routing       Enforce typed app events/routes and reviewed framework bridges\n"
	@printf "  make validate-ios-privacy-manifest    Validate app privacy declarations and required API reasons\n"
	@printf "  make validate-ios-transport-security  Enforce ATS defaults and HTTPS-only app origins\n"
	@printf "  make validate-ios-versioning          Check iOS version/build source-of-truth rules\n"
	@printf "  make test-ios-project-resources       Test adversarial generated-project phase fixtures\n"
	@printf "  make test-ios-event-routing           Test adversarial event-routing guard fixtures\n"
	@printf "  make test-ios-privacy-manifest        Test privacy manifest fail-closed validation\n"
	@printf "  make test-ios-transport-security      Test ATS/HTTPS fail-closed validation\n"
	@printf "  make test-ios-archive-validation      Test archived-app privacy and ATS enforcement\n"
	@printf "  make test-ios-exported-ipa-validation Test exported-IPA privacy and ATS enforcement\n"
	@printf "  make test-ios-versioning              Run focused release-versioning script tests\n"
	@printf "  make test-ios-xcode-release-workflow  Check Xcode-only release workflow invariants\n"
	@printf "  make test-ios-ci-tooling              Test portable iOS CI workflow/result invariants\n"
	@printf "  make validate-ios-migration-guardrails Check SwiftData migration source invariants\n"
	@printf "  make generate-edge-dto-contract       Regenerate Identify Swift DTOs from the executable contract\n"
	@printf "  make generate-captured-media-dto-contract Regenerate captured-media Swift DTOs from the executable contract\n"
	@printf "  make validate-captured-media-dto-contract Validate the captured-media runtime/generated-Swift contract\n"
	@printf "  make validate-edge-dto-contract       Validate Identify and captured-media runtime/generated-Swift contracts\n"
	@printf "  make test-supabase-tooling            Run complete discovery-based Supabase tooling tests\n"
	@printf "  make validate-supabase-migrations     Check Supabase migration contracts\n"
	@printf "  make test-supabase-privileged-routines Run every checked-in Supabase pgTAP catalog locally\n"
	@printf "  make audit-supabase-privileged-routines Audit MERIAN_DATABASE_URL and fail on drift\n"
	@printf "  make audit-ghost-users ARGS='...'     Run read-only Supabase ghost-user audit\n"
	@printf "  make cleanup-ghost-users ARGS='...'   Dry-run or execute guarded ghost-user cleanup\n"
	@printf "  make audit-revenuecat-customers ARGS='...' Compare Supabase and RevenueCat CSV exports offline\n"
	@printf "  make cleanup-revenuecat-shells ARGS='...' Plan or apply guarded empty-shell deletion\n"
	@printf "  make reset-revenuecat-customers-prelaunch ARGS='...' Exact prelaunch RevenueCat project reset\n"
	@printf "  make grant-beta-pro ARGS='...'        Audit the retired RevenueCat beta cohort path (dry-run only)\n"
	@printf "  make grant-account-access ARGS='...'  Plan or apply account-owned access through the private ledger\n"
	@printf "  make db-push                          Push Supabase database migrations\n"
	@printf "  make functions-deploy                 Deploy all Supabase Edge Functions\n"

ios-fast-preflight:
	python3 -B scripts/check-ios-fast-preflight.py $(ARGS)

test-ios-fast-preflight:
	python3 -B scripts/test-ios-fast-preflight.py --swift-parity

ios-local-build:
	python3 scripts/local-ios-build.py $(if $(filter audit,$(firstword $(ARGS))),,run) $(ARGS)

ios-local-test:
	python3 scripts/local-ios-build.py run --disposable-simulator simulator -- $(ARGS)

ios-build-storage:
	python3 scripts/local-ios-build.py report

ios-clean-build-cache:
	python3 scripts/local-ios-build.py clean $(ARGS)

test-ios-local-build:
	python3 -B scripts/test-local-ios-build.py

validate-markdown-format:
	bash scripts/check-changed-markdown-format.sh

.PHONY: test-initial-preparation test-initial-preparation-retained-inputs

test-initial-preparation:
	python3 -B scripts/initial-preparation/test_preparation_reference.py
	python3 -B scripts/initial-preparation/test_artifact.py
	python3 -B scripts/initial-preparation/test_owner_protocol.py
	python3 -B scripts/initial-preparation/test_owner_process.py
	python3 -B scripts/initial-preparation/test_bootstrap.py
	python3 -B scripts/initial-preparation/test_wav_validation_bootstrap.py
	deno test --no-config --no-lock --no-remote --no-npm scripts/initial-preparation/wav-validation-bootstrap_test.ts scripts/initial-preparation/owner-exchange_test.ts
	deno fmt --check scripts/initial-preparation
	deno check --no-config --no-lock --no-remote --no-npm scripts/initial-preparation/*.ts
	deno lint --no-config scripts/initial-preparation/*.ts

test-initial-preparation-retained-inputs:
	python3 -B scripts/initial-preparation/test_local_inputs.py

test-markdown-format-tooling:
	bash scripts/test-check-changed-markdown-format.sh

validate-agent-assets: validate-identification-research
	deno fmt --check \
		scripts/validate-agent-assets.ts \
		scripts/render-agent-eval-input.ts \
		scripts/score-agent-evals.ts \
		scripts/score-agent-evals_test.ts \
		skills/evals/agent-quality.json \
		.github/codex/agent-eval-output.schema.json
	deno lint \
		scripts/validate-agent-assets.ts \
		scripts/render-agent-eval-input.ts \
		scripts/score-agent-evals.ts \
		scripts/score-agent-evals_test.ts
	deno run --allow-read=. scripts/validate-agent-assets.ts
	bash scripts/test-ci-detect-agent-quality-source-changes.sh
	deno test --allow-read=. scripts/score-agent-evals_test.ts
	deno test --frozen \
		--config services/supabase/functions/deno.json \
		--allow-read=. \
		services/supabase/scripts/merian_supabase_skill_contract_test.ts \
		services/supabase/scripts/codex_user_supabase_skills_contract_test.ts
	bash scripts/test-ios-xcode-release-workflow.sh

xcodegen:
	xcodegen generate

validate-ios-project:
	bash scripts/check-ios-project-resources.sh

validate-ios-event-routing:
	bash scripts/check-ios-event-routing.sh

validate-ios-privacy-manifest:
	bash scripts/validate-ios-privacy-manifest.sh

validate-ios-transport-security:
	bash scripts/validate-ios-transport-security.sh \
		apps/ios/Merian/Configuration/Info.plist \
		--allow-build-settings

validate-ios-versioning:
	bash scripts/validate-ios-versioning.sh

test-ios-project-resources:
	bash scripts/test-check-ios-project-resources.sh

test-ios-event-routing:
	bash scripts/test-check-ios-event-routing.sh

test-ios-privacy-manifest:
	bash scripts/test-validate-ios-privacy-manifest.sh

test-ios-transport-security:
	bash scripts/test-validate-ios-transport-security.sh

test-ios-archive-validation:
	bash scripts/test-validate-ios-archive.sh

test-ios-exported-ipa-validation:
	bash scripts/test-validate-ios-exported-ipa.sh

test-ios-versioning:
	bash scripts/test-ios-versioning.sh

test-ios-xcode-release-workflow:
	bash scripts/test-ios-xcode-release-workflow.sh

test-ios-ci-tooling:
	python3 -B scripts/test-ios-evidence-recovery.py
	python3 -B scripts/test-ios-consolidation-acceptance.py
	python3 -B scripts/test-ios-native-baseline.py
	python3 -B scripts/test-ios-consolidation-incident.py
	python3 -B scripts/test-ios-unit-shards.py
	python3 -B scripts/test-ios-internal-testflight.py
	python3 -B scripts/test-prepare-ios-unit-simulator.py
	python3 -B scripts/test-discover-ios27-simulator.py
	python3 -B scripts/test-ios-fast-preflight.py
	python3 -B scripts/test-ios-device-review-schemes.py
	python3 -B scripts/test-ios-runtime-audit.py
	python3 -B scripts/test-local-ios-build.py
	bash scripts/test-check-ios-project-resources.sh
	bash scripts/test-check-ios-event-routing.sh
	bash scripts/test-check-ios-migration-source-guardrails.sh
	bash scripts/test-validate-ios-privacy-manifest.sh
	bash scripts/test-validate-ios-transport-security.sh
	bash scripts/test-validate-ios-archive.sh
	bash scripts/test-validate-ios-exported-ipa.sh
	bash scripts/test-ios-versioning.sh
	bash scripts/test-ios-xcode-release-workflow.sh
	bash scripts/test-ci-detect-ios-build-source-changes.sh
	bash scripts/test-ci-detect-startup-safety-source-changes.sh
	bash scripts/test-ios-build-and-test-workflow.sh
	bash scripts/test-extract-ios-test-failure-diagnostics.sh
	bash scripts/test-validate-ios-critical-test-results.sh
	bash scripts/test-validate-ios-focused-test-results.sh

validate-ios-migration-guardrails:
	bash scripts/check-ios-migration-source-guardrails.sh

generate-edge-dto-contract:
	deno run --frozen \
		--config services/supabase/scripts/validate_edge_dtos.deno.json \
		--allow-read=apps/ios \
		--allow-write=apps/ios/Merian/Core/AI/InferenceEdgeDTOs.swift \
		services/supabase/scripts/validate_edge_dtos.ts \
		--write-swift

generate-captured-media-dto-contract:
	deno run --frozen \
		--config services/supabase/scripts/validate_edge_dtos.deno.json \
		--allow-read=apps/ios \
		--allow-write=apps/ios/Merian/Core/Data/Database/CapturedMediaWireDTOs.swift \
		services/supabase/scripts/validate_captured_media_dtos.ts \
		--write-swift

validate-captured-media-dto-contract:
	deno run --frozen \
		--config services/supabase/scripts/validate_edge_dtos.deno.json \
		--allow-read=apps/ios \
		services/supabase/scripts/validate_captured_media_dtos.ts

validate-edge-dto-contract:
	bash services/supabase/scripts/validate_edge_dto_contract.sh

test-supabase-tooling:
	bash scripts/test-ci-detect-supabase-candidate-source-changes.sh
	bash services/supabase/scripts/test_supabase_tooling.sh

validate-supabase-migrations:
	bash services/supabase/scripts/validate_migration_contracts.sh

test-supabase-privileged-routines:
	bash services/supabase/scripts/require_supabase_cli_version.sh
	SUPABASE_TELEMETRY_DISABLED=1 supabase --workdir $(SUPABASE_WORKDIR) db start
	bash services/supabase/scripts/test_database_catalogs.sh

audit-supabase-privileged-routines:
	deno run --frozen --config services/supabase/functions/deno.json \
		--allow-env \
		--allow-net \
		services/supabase/scripts/audit_privileged_routine_acl.ts \
		--enforce

audit-ghost-users:
	deno run --config services/supabase/functions/deno.json \
		--allow-net --allow-env --allow-read --allow-write \
		services/supabase/scripts/audit_ghost_users.ts $(ARGS)

cleanup-ghost-users:
	deno run --config services/supabase/functions/deno.json \
		--allow-net --allow-env --allow-read --allow-write \
		services/supabase/scripts/cleanup_ghost_users.ts $(ARGS)

audit-revenuecat-customers:
	deno run --frozen --config services/supabase/functions/deno.json \
		--allow-read --allow-write \
		services/supabase/scripts/audit_revenuecat_customers.ts $(ARGS)

cleanup-revenuecat-shells:
	deno run --frozen --config services/supabase/functions/deno.json \
		--allow-env=REVENUECAT_CLEANUP_V2_API_KEY,REVENUECAT_PROJECT_ID \
		--allow-net=api.revenuecat.com \
		--allow-read --allow-write \
		services/supabase/scripts/cleanup_revenuecat_customer_shells.ts $(ARGS)

reset-revenuecat-customers-prelaunch:
	deno run --frozen --config services/supabase/functions/deno.json \
		--allow-env=REVENUECAT_PRELAUNCH_RESET_V2_API_KEY \
		--allow-net=api.revenuecat.com \
		--allow-read --allow-write \
		services/supabase/scripts/reset_revenuecat_customers_prelaunch.ts $(ARGS)

grant-beta-pro:
	deno run --frozen --config services/supabase/functions/deno.json \
		--allow-read --allow-write \
		services/supabase/scripts/grant_revenuecat_beta_entitlements.ts $(ARGS)

grant-account-access:
	deno run --frozen --config services/supabase/functions/deno.json \
		--allow-env=MERIAN_DATABASE_URL,MERIAN_ACCOUNT_ACCESS_GRANT_APPLY_CONFIRMATION \
		--allow-net --allow-read --allow-write --allow-run=git \
		services/supabase/scripts/grant_account_access_entitlements.ts $(ARGS)

db-push:
	@bash services/supabase/scripts/require_supabase_cli_version.sh
	@db_url="$$(bash scripts/supabase-db-url.sh)"; \
	if [ -n "$$db_url" ]; then \
		supabase --workdir $(SUPABASE_WORKDIR) db push --db-url "$$db_url"; \
	else \
		supabase --workdir $(SUPABASE_WORKDIR) db push; \
	fi

functions-deploy:
	@bash services/supabase/scripts/require_supabase_cli_version.sh
	supabase --workdir $(SUPABASE_WORKDIR) functions deploy

.PHONY: generate-identification-research validate-identification-research
generate-identification-research:
	deno run --allow-read=docs --allow-write=docs/research/identification --allow-run=deno scripts/identification-research-catalog.ts --write

validate-identification-research:
	deno fmt --check scripts/identification-research-catalog*.ts docs/research/identification/catalog.json docs/research/identification/capabilities.json
	deno lint scripts/identification-research-catalog*.ts
	deno test --allow-read=docs/research/identification/catalog.json,docs/research/identification/capabilities.json scripts/identification-research-catalog_test.ts
	deno run --allow-read=docs --allow-run=deno scripts/identification-research-catalog.ts --check

.PHONY: validate-ios-consolidation-acceptance
validate-ios-consolidation-acceptance:
	python3 -B scripts/ios-consolidation-acceptance.py assess $(ARGS)
