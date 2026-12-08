# V1 Implementation and Test Readiness Roadmap

## Purpose

This roadmap connects the verified functional baseline to a testable V1 product. It is a sequencing guide, not an implementation authorization. Each following work block still needs its own scope and gate.

## Current position

- SM-AUD-04: V1 Functional Completeness VERIFIED.
- SM-AUD-05: BLOCKED because implementation and implementation-verification evidence are not established.
- SM-05: FROZEN / FINAL-VERIFIED / 30/30 / 0 blocker.
- [SM-08 architecture decision](SM-08_Technical_Architecture_and_Platform.md): DECIDED for native iPhone and iPad, deployable from OS 18.0. Required device evidence passes to SM-09.
- [SM-09 test plan](SM-09_Validation_and_Test_Specification.md): 106 requirements assigned to planned cases. [SM-CA-01](SM-CA-01_Project_Wide_Specification_Cross_Audit.md) passed. The project owner approved the snapshot on 2026-12-08.
- No V1 implementation baseline or V1-mapped test suite is evidenced at audited head `821c39592bdf5ebdd99cb5475720024988907740`.

The 9 OPEN/NON-BLOCKING and 3 DEFERRED OD identities remain as recorded in `OPEN_DETAILS_AND_HANDOFFS.md`. Their classifications are not a reason to invent behavior.

## Gate sequence before implementation

| Order | Work | Exit evidence |
|---:|---|---|
| 1 | SM-05L – Specification Assembly V0.1 | **COMPLETE** – assembled contract with traceability preserved |
| 2 | SM-05 Final Verification | **COMPLETE / PASS** – assembled SM-05 verified at `ce454acd1ee91859e54123a5cf963b8cadfd9381` |
| 3 | SM-05 Freeze Gate | **COMPLETE** – SM-05 FROZEN / FINAL-VERIFIED / 30/30 / 0 blocker |
| 4 | SM-08 – Technical Architecture & Platform | **DECIDED** — see the [SM-08 architecture decision](SM-08_Technical_Architecture_and_Platform.md) for the rationale, component ownership and pending device evidence |
| 5 | SM-09 – Validation & Test Specification | **PLAN RECORDED** — [SM-09 test plan](SM-09_Validation_and_Test_Specification.md), including device matrix, fixtures, evidence and exit criteria. Execution NOT RUN. |
| 6 | SM-CA-01 – project-wide cross-audit | **PASS** — [SM-CA-01](SM-CA-01_Project_Wide_Specification_Cross_Audit.md), including test-plan corrections and review evidence |
| 7 | V1 specification snapshot | **APPROVED** — [STOPMOTION_V1_SPEC_SNAPSHOT_001](STOPMOTION_V1_SPEC_SNAPSHOT_001.md) |

The old `STATUS.md` label that SM-05 was frozen conflicted with its documented assembly state. SM-05L assembled V0.1; Final Verification passed and the separately authorized Freeze Gate is complete. These status transitions change no product contract.

## Implementation work order

After specification readiness, implementation can be split into independently scoped blocks:

1. **Project model, settings, persistence and recovery** — PRJ 9, SET 6, RCV 14.
2. **Capture and capture assistance** — CAP 20, ONS 5, AST 5.
3. **Sequence, timeline and frame editing** — TML 6, EDT 14.
4. **Playback** — PLY 10.
5. **Image import, media export and portable project archive** — IMG 2, EXP 5, ARC 10.

This order reflects dependencies: capture output is not a Sequence frame until persistence/registration; editing and playback depend on authoritative project/frame identity and Sequence state; import/export depend on the resulting canonical project model.

For each block, record the exact requirements and contract boundaries, implementation files, persistence behavior, allowed OD assumptions, focused automated tests, regression tests and any manual device evidence. Keep implementation and verification changes reviewable and traceable to the V1 baseline.

## Test evidence required for a testable V1

The [SM-09 test plan](SM-09_Validation_and_Test_Specification.md) defines these checks. At minimum, the eventual evidence must cover:

- **Requirement traceability:** every one of the 106 V1 requirements maps to implementation and a suitable verification method, including justified non-runtime accounting.
- **Unit and contract tests:** project/frame identity, Sequence mutations, FPS/playback rules, annotation/Undo behavior, persistence/recovery transitions, import/export validation and archive round-trip invariants.
- **Integration tests:** capture-to-durable-frame registration; mutation-to-autosave; close/reopen and recovery; import-to-Sequence; project state-to-export.
- **Build/runtime checks:** reproducible test build and supported browser/native runtime checks chosen by SM-08/09.
- **Real-device verification:** camera capabilities and failure states, capture, orientation/layout, storage/recovery and import/export on the agreed target devices. Each result must name the tested build and device/OS configuration.
- **Regression evidence:** rerun affected suites for each implementation block and retain results tied to its commit/head.
- **Test data and evidence:** deterministic fixtures, expected results, logs/screenshots or recordings where useful, and explicit PASS/FAIL/BLOCKED criteria.

SM-08 owns the selected platform and technical architecture. SM-09 specifies the validation environments, test methods and evidence criteria. Hardware results must be tied to the concrete build and OS.

## Definition of “ready for V1 testing”

V1 is ready for the planned verification phase only when:

1. The required specification gates and project-wide audit are complete.
2. An executable V1 build exists on the implementation branch.
3. The implementation is traceable across the full authoritative 106-row baseline.
4. The SM-09 test strategy, target-device matrix and acceptance criteria are in place.
5. Focused, integration and regression tests can run against the build.
6. Device results are tied to specific builds/configurations, with failures and gaps recorded.
7. SM-AUD-05 is rerun against the concrete implementation and verification evidence.

This is test readiness, not release readiness or App Store approval.
