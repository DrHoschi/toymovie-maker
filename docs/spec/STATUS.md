# StopMotion V1 – Current Status

## Current gate status

| ID | Document / gate | Current status |
|---|---|---|
| SM-00 | Project Master & Scope | V0.1 DRAFT / internally consistent |
| SM-01 | Decision & Change Log | V0.1 DRAFT / PASS / 0 blocker |
| SM-02 | Functional Specification | V0.1 DRAFT / 106/106 / PASS / authoritative SM-02A rows present |
| SM-03 | UI/UX & Navigation | FROZEN |
| SM-04 | Camera & Capture Engine | FROZEN / CAP 20/20 / ONS 5/5 / AST 5/5 |
| SM-05 | Timeline, Playback & Frame Editing | **FROZEN / FINAL-VERIFIED / 30/30 / 0 blocker** |
| SM-06 | Persistence, Autosave & Recovery | COMPLETE / FINAL-VERIFIED / FROZEN |
| SM-07 | Import & Export | CORRECTED / FINAL-VERIFIED / RE-FROZEN |
| SM-08 | [SM-08 architecture decision](SM-08_Technical_Architecture_and_Platform.md) | DECIDED / first native iPhone and iPad client / device evidence pending |
| SM-09 | [SM-09 test plan](SM-09_Validation_and_Test_Specification.md) | PLAN RECORDED / 106 of 106 requirements mapped / execution NOT RUN |
| SM-CA-01 | [SM-CA-01](SM-CA-01_Project_Wide_Specification_Cross_Audit.md) | PASS after test-plan clarification |
| SM-AUD-00 | V1 total-audit evidence inventory | COMPLETE / inventory only |
| SM-AUD-01 | Requirement coverage | COMPLETE / PASS / 106 covered / 0 contradicted |
| SM-AUD-01A | Authoritative baseline recovery | PASS |
| SM-AUD-02 | OD master reconciliation | COMPLETE / PASS / 58/58 accounted / 0 status conflict |
| SM-AUD-03 | Cross-boundary contracts | COMPLETE / PASS / 18/18 / 0 conflict / 0 evidence gap |
| SM-AUD-04 | V1 Functional Completeness | COMPLETE / PASS / VERIFIED |
| SM-AUD-05 | V1 Implementation / Verification Completeness | COMPLETE / **BLOCKED – EXPECTED IMPLEMENTATION GAP** |

## Status interpretation

SM-05L assembled the A…K blocks into the formal V0.1 document. Final Verification then passed against head `ce454acd1ee91859e54123a5cf963b8cadfd9381`, and the separately authorized Freeze Gate completed. The detailed source-block contracts remain unchanged; no new requirement or OD was introduced.

SM-AUD-04 verifies completeness of the defined V1 functional baseline (106 requirements, 58 OD identities accounted, 18 cross-boundary contracts). It does not claim implementation complete, implementation verified, release ready, or final specification snapshot frozen.

SM-AUD-05 found no repository evidence that the inherited prototype had been reconciled to the new V1 contracts. The branch-specific 40-commit change from `main` to audited head `821c39592bdf5ebdd99cb5475720024988907740` consists of README and `docs/spec/*` changes; no runtime product files changed. Thus V1 implementation and implementation verification are not established. This does not mean the legacy prototype has no working features.

## Audited functional baseline

Authoritative V1 requirement count:
`PRJ 9 + CAP 20 + ONS 5 + AST 5 + TML 6 + PLY 10 + EDT 14 + RCV 14 + IMG 2 + EXP 5 + ARC 10 + SET 6 = 106`.

OD master:
- 58 unique identities
- 46 RESOLVED / FROZEN
- 9 OPEN / NON-BLOCKING
- 3 DEFERRED
- 0 STATUS CONFLICT

SM-AUD-03:
- 18 cross-boundary contracts audited
- 18 PASS
- 0 conflict
- 0 evidence gap

## Implementation and test readiness

The V1 implementation baseline and migration findings are in `SM-MIG-01_V1_Implementation_Baseline_and_Migration_Scope.md`. The dependency-ordered work from remaining specification gates through implementation and test evidence is in `V1_IMPLEMENTATION_AND_TEST_ROADMAP.md`.

No SM-AUD-05 PASS is implied. It can be revisited only after concrete implementation and verification evidence is produced and mapped to the V1 requirements.

## Approved specification snapshot

Approved 2026-12-08: [STOPMOTION_V1_SPEC_SNAPSHOT_001](STOPMOTION_V1_SPEC_SNAPSHOT_001.md) fixes the reviewed specification at `786013f91a04494ac8962ead642d1b926a7f63c4`.

The first planned implementation block covers projects, settings, persistence and recovery. Device execution remains pending.
