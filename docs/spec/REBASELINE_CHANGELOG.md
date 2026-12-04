# Rebaseline Changelog

## Branch

`feature/stopmotion-v1-spec-rebaseline`

## Purpose

Capture the newly structured StopMotion V1 specification independently from the legacy prototype code on `main`.

## Baseline documentation transferred

- README and specification navigation
- MASTER_INDEX
- STATUS
- consolidated PROJECT_DOCUMENTATION
- SOURCE_BASELINE_REFERENCE
- SM-00 Project Master & Scope
- SM-01 Decision & Change Log
- SM-02 Functional Specification with the authoritative 106-row SM-02A inventory
- SM-03 frozen UI/UX & Navigation contract
- SM-04 frozen Camera & Capture Engine contract
- SM-05 Timeline, Playback & Frame Editing contract
- SM-06 frozen Persistence, Autosave & Recovery contract
- SM-07 frozen Import & Export contract
- OPEN_DETAILS_AND_HANDOFFS

## V1 total-audit documentation added

- `SM-AUD-00_V1_Total_Audit_Scope_and_Evidence.md`
- `SM-AUD-01A_Authoritative_106_Row_Baseline_Recovery.md`

Repository inspection recovered the exact authoritative SM-02A requirement inventory from `SM-02_Functional_Specification.md`.

`SM-AUD-01-EG-001` is therefore resolved as an evidence blocker.

## Historical documentation-sync observation

At the original rebaseline documentation-sync point, the recovered SM-02A inventory contained ten V1 REQUIRED Portable Project Archive requirements (`ARC-001…ARC-010`) while the then-later SM-07 contract locally deferred Project File / Project Data Import. That sync deliberately did not reconcile or rewrite the contradiction; it became the SM-AUD-01 audit target.

The later authorized `SM-AUD-01R` / `SM-CHG-0001` chain corrected and verified the archive contract, recovered the affected SM-07B OD provenance, re-froze SM-07, and closed `SM-AUD-01-FND-001`. SM-AUD-01 subsequently reached `COMPLETE / PASS / 106 COVERED / 0 CONTRADICTED / 0 EVIDENCE GAP`.

## SM-AUD-02 OD Master Register Reconciliation

After the SM-AUD-01 post-correction endpoint, the already planned SM-AUD-02 OD Master Register Reconciliation was authorized and performed.

The former `OPEN_DETAILS_AND_HANDOFFS.md` registry, which explicitly represented only the state through SM-05K, was reconciled against the latest applicable authorities through corrected/final-verified/re-frozen SM-07 and updated as the current OD Master Register & Handoffs.

Verified master inventory:

- unique OD identities: 58
- `RESOLVED / FROZEN`: 46
- `OPEN / NON-BLOCKING`: 9
- `DEFERRED`: 3
- `STATUS CONFLICT`: 0

`46 + 9 + 3 + 0 = 58`.

The reconciliation preserved historical handoff states, did not silently resolve the nine open ODs, did not re-decide the three deferred SM-07B OD identities, introduced no new OD or product semantic change, and began no SM-AUD-03 work.

`SM-AUD-02 OD MASTER INVENTORY & CLASSIFICATION VERIFICATION = PASS`.

`SM-AUD-02 COMPLETION / CONSISTENCY GATE = PASS`.

`SM-AUD-02 = COMPLETE / PASS`.

## Current authoritative endpoint

`SM-AUD-02 = COMPLETE / PASS / 58/58 OD IDENTITIES ACCOUNTED / 0 STATUS CONFLICT`.

## Explicitly not done by this SM-AUD-02 completion/status backfill

- no legacy implementation reconciliation
- no merge to `main`
- no modification of frozen product contracts
- no new or re-decided OD semantics
- no SM-AUD-03 work

The earlier changelog statement `no SM-AUD-02+ work` described the original documentation-sync boundary and is superseded by the later explicitly authorized SM-AUD-02 audit chain recorded above.


## Subsequent audit and implementation-readiness documentation

The following gate outcomes were completed in the project conversation and recorded on this branch at audited baseline `821c39592bdf5ebdd99cb5475720024988907740`:

- SM-AUD-04: V1 Functional Completeness VERIFIED (106/106 requirements, 58/58 OD identities and 18/18 cross-boundary contracts accounted).
- SM-AUD-05: BLOCKED – EXPECTED IMPLEMENTATION GAP. The 40 commits from `main` to this branch change README and `docs/spec/*`, with no runtime product-file changes; no V1 implementation against the rebuilt contracts is established.
- SM-MIG-01: read-only migration assessment and dependency-ordered implementation scope recorded.
- `V1_IMPLEMENTATION_AND_TEST_ROADMAP.md`: remaining documentation, implementation and test sequence recorded.

The current status is maintained in `STATUS.md`; these records do not change product requirements or authorize implementation. They supersede this changelog's earlier “current endpoint” and “not done” statements where those statements named SM-AUD-02 or SM-AUD-03 as the latest endpoint. The SM-05 status is reconciled to ASSEMBLY-READY / NOT FROZEN because its own SM-05K endpoint requires SM-05L and no later freeze record exists at the audited baseline.


## SM-05L – Specification Assembly V0.1

SM-05A…K were assembled into the formal V0.1 document at `docs/spec/SM-05_Timeline_Playback_and_Frame_Editing.md`. The assembly adds a consolidated contract summary, requirement coverage summary and source-block traceability while retaining all detailed SM-05A…K records. It introduces no requirements, OD identities or product decisions.

Result: `SM-05L = ASSEMBLED`; TML 6/6, PLY 10/10, EDT 14/14 (30/30 carried forward). Final Verification was not performed and SM-05 remains NOT FROZEN. The next separate gate is SM-05 Final Verification.

## SM-05 – Final Verification and Freeze

SM-05 Final Verification was performed against assembled head `ce454acd1ee91859e54123a5cf963b8cadfd9381` and resulted in **PASS**.

- all eleven source blocks SM-05A…K are present
- their detailed text remains unchanged
- coverage matches the V1 baseline: TML 6/6, PLY 10/10 and EDT 14/14, for 30/30 total
- the consolidated contract remains traceable to its source blocks
- no new requirement or OD was introduced
- responsibility boundaries to SM-04, SM-06 and SM-07 remain preserved
- SM-05J's RCV-OD statuses remain historical handoffs; the current OD master register remains authoritative
- no runtime code or tests were changed or executed

After the PASS result, the separately authorized SM-05 Freeze Gate was completed.

Result: `SM-05 = FROZEN / FINAL-VERIFIED / 30/30 / 0 BLOCKER`.

The freeze changes status and change-control state only; it does not modify the detailed SM-05A…K contracts, establish implementation completeness, or authorize runtime implementation. The next separate documentation step is SM-08 – Technical Architecture & Platform.

## SM-08 – Technical Architecture & Platform, 2026-12-04

[SM-08 architecture decision](SM-08_Technical_Architecture_and_Platform.md) records SM-D08-001 as DECIDED. The first client uses native Swift/SwiftUI for iPhone and iPad from OS 18.0, AVFoundation capture and offline export, and a transactional SQLite project store. SM-09 receives the device-qualification questions and is the next documentation step. SM-AUD-05 retains its implementation-evidence gap.

## SM-09 – Validation & Test Specification, 2026-12-04

The [SM-09 test plan](SM-09_Validation_and_Test_Specification.md) maps the 106 functional requirements to planned cases and defines fixtures, expected outcomes, execution environments and evidence. SM-08 and SM-09 identify the reference tablet as the 12.9-inch iPad Pro (6th generation). OS/build will be recorded at execution. The next specification step is SM-CA-01. The test plan has no runtime or device results yet.
