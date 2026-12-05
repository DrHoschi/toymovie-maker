# SM-CA-01 – Project-wide specification cross-audit

**2026-12-05 · PASS after test-plan clarifications · specification review only**

Reviewed revision `07a7a752f7d4e75ab854551c894ca8c166af060e` against SM-00 through SM-09 on the V1 development branch. The accompanying changes to SM-09 close two test-design gaps and clarify one eligibility check. The snapshot decision is the next gate.

## Traceability check

Extract the atomic IDs from the SM-02 requirement inventory and the primary IDs from the SM-09 case tables. Compare the sorted lists and check uniqueness: 106 source IDs, 106 distinct test assignments, zero missing, extra or duplicated. Compare each group with its component in SM-08 and the applicable functional contract.

| Requirements | Count | Primary test cases | Contract checked |
|---|---:|---|---|
| PRJ, SET | 9 + 6 | P1–P4 | Project identity, independent copies, formats, project defaults and DE/EN |
| CAP, ONS, AST | 20 + 5 + 5 | C1–C7 | Effective camera state, capability, guarded capture and clean originals |
| TML, PLY, EDT | 6 + 10 + 14 | T1–T7 | Stable IDs, mutable order, selection/playhead, project FPS, non-destructive edits and Undo |
| RCV | 14 | R1–R4 | Durable original before registration, acknowledgement, restart and recovery |
| IMG, EXP, ARC | 2 + 5 + 10 | R5–R9 | Ordered image import, rendered movie/image series and editable archive roundtrip |

## Contract boundaries reviewed

- **Scope and decisions (SM-00/01/02).** The phone-first client and tablet parity implement the existing product definition. Native Swift, SQLite and H.264 are architecture choices. Optional aids and deferred features have no new mandatory acceptance criteria. The architecture decision carries DECIDED status. Frozen contract revisions follow SM-01.
- **UI and hardware (SM-03/04/08/09).** U1 exercises the shared navigation and project-format rules on both form factors. Device rows agree on iPhone 16 Pro and 12.9-inch iPad Pro (6th generation), with deployment floors of 18.0. C2–C5 distinguish supported controls, current availability and effective state. Guard warnings leave capture eligibility under SM-04.
- **Capture and durability (SM-04/06/08/09).** One accepted trigger yields up to one usable original. An original staged before registration can be recovered using identity and placement evidence. The sequence count and saved acknowledgement follow successful registration and persistence. R1–R4 check identity, ordering, retries, incomplete writes and prior valid state.
- **Editing and playback (SM-05/06/07/08/09).** Selection, playhead and sequence order have distinct owners. Edits preserve originals and stable identities. Undo changes project content and triggers autosave. Reopen restores durable state. The exporter consumes an eligible sequence including edits, independent of playhead and loop. For 24 frames at 12 FPS the expected length including the final frame is two seconds.
- **Transfer (SM-05/06/07/08/09).** Individual image registration, durable saving, rendered export and editable project import have distinct outcomes. R5 covers the successful prefix of a failed batch. R6–R9 cover complete artifacts, portable references and validation before import into a new local project. Media-export eligibility is specific to media export.

## Findings and disposition

| Finding on the reviewed revision | Resolution in this revision |
|---|---|
| SM-00/06/08 require durability after power loss. SM-09's priority test named a controlled restart without specifying a loss-of-unsynchronized-writes procedure. | Added fault injection around the commits, inventory and hash comparison, and explicit limits on what that test proves on real hardware. |
| SM-06 distinguishes normal close from backgrounding with pending writes. SM-09 tested abrupt termination but lacked an explicit oracle for these two paths. | Added both to R1 with their respective success and attempt criteria. |
| R7 used the broad term “pending recovery”. | Named recovery completion pending and recovery failed explicitly, preserving the separate rule for pending autosave. |

The [OD register](OPEN_DETAILS_AND_HANDOFFS.md) accounts for 58 decisions (46 resolved/frozen, nine open/non-blocking, three deferred). The 18 prior boundary checks are recorded in [SM-AUD-04](SM-AUD-04_V1_Functional_Completeness_Gate.md). The present review examined their downstream architecture and test handoffs. Numerical camera thresholds and deferred archive policies retain their existing classifications.

**Exit:** zero outstanding specification blockers identified. SM-09 execution remains NOT RUN and SM-AUD-05 remains blocked on implementation evidence. The separate snapshot gate may now consider `STOPMOTION_V1_SPEC_SNAPSHOT_001`. The first subsequent implementation block is project management, settings, storage and recovery.
