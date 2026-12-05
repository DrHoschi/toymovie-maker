# SM-09 – Validation & Test Specification

**Test plan recorded · 2026-12-04 · Execution status: NOT RUN**

This plan covers all 106 V1 requirements from [SM-02](SM-02_Functional_Specification.md) on the native platform selected in [SM-08](SM-08_Technical_Architecture_and_Platform.md). The first device run needs a traceable installable build. The project-wide specification review is recorded in [SM-CA-01](SM-CA-01_Project_Wide_Specification_Cross_Audit.md). Runtime qualification and SM-AUD-05 remain open.

## First physical-device run

Repeat these three checks independently on **iPhone 16 Pro** and **iPad Pro 12.9-inch (6th generation, M2)**. Fill in the OS version and build from Settings → General → About at the time of each run.

| Priority | Scenario | Procedure and pass evidence |
|---|---|---|
| 1 | Photograph a figure with a fixed camera | Put the device on a stand. Allow automatic settings to settle, select a rear lens and enable its supported focus, exposure and white-balance locks. Move the figure for a series of photos. Repeat on each available physical rear lens and after a camera interruption. Match the displayed lens and lock states to the recorded effective settings and stored originals. Check the iPad's wide and ultra-wide cameras separately. See C1–C5. |
| 2 | Terminate immediately after “saved” | Capture an identifiable frame. Use a test-build hook to terminate the process at the saved acknowledgement, bypassing normal close and background autosave. Reopen twice. The acknowledged frame appears exactly once at the expected position with its original ID and content hash. Compare with pre-commit and interrupted-registration cases in R1–R4. Record a controlled restart separately. For abrupt power loss, inject loss of unsynchronized writes at each commit boundary in a disposable storage fixture and reopen twice. Check the acknowledged inventory and hashes. Mark physical power-loss behavior unverified until there is matching device evidence. |
| 3 | Export two seconds in airplane mode | Disconnect Wi-Fi and cellular connectivity, open the local 24-frame fixture at 12 FPS and export to a local destination. Independently decode the MP4. Check 24 distinguishable images, their presentation timestamps, and a final duration of exactly 2 seconds. Preserve the file and probe results. See R6. |

The iPad model was identified by its owner on 2025-11-24. Apple specifies its M2 chip and wide and ultra-wide rear cameras. Effective capabilities, locks and the currently installed iPadOS version are observations to record for each build. [iPad hardware specification](https://support.apple.com/en-us/111841)

## Environments and fixtures

| Environment | Use | Coverage boundary |
|---|---|---|
| XCTest on the build Mac or simulator | Pure Swift state transitions, capture adapter fakes, injectable playback clock, file-backed SQLite including interrupted commits, import/archive fixtures and independent media decoding. | Retain test logs, identity/sequence diffs and decoded sample reports. |
| Xcode Simulator and UI tests, one phone and one tablet configuration | Run the SM-03 navigation graph, layouts, DE/EN, interrupted project flows and deterministic camera/recovery states. | Live lens behavior and physical storage or hardware encoder behavior require the device rows. |
| iPhone 16 Pro / user’s 12.9-inch iPad Pro (6th generation) | Install the same build. Run the three priority scenarios and remaining applicable hardware/integration and UI parity cases. | Record exact installed OS/build, exposed lenses, orientation, available storage, app version and commit. |
| Deployment floor, iOS 18.0 / iPadOS 18.0 | Check deployment targets, API availability and supported behavior on the minimum runtime for each family, including physical coverage for hardware claims. | If only newer physical OS versions are available, record the missing minimum-version evidence separately. |

Reset to the stated fixture before each independent scenario. Generate fixtures locally from known inputs. Use independent manifests of expected frame IDs, order and content hashes. Provide an empty library, projects in all three formats, distinct A/B/C originals, a numbered 24-frame series, visible annotations, a valid Empty Frame, missing/damaged originals and valid/invalid versioned archives. Use a disposable project store for fault injection and capture its event trace. Exercise process death, write failure, restart and power interruption as distinct conditions. Identify modeled failures in the evidence. A simulated fault and a controlled device restart each support only the failure actually exercised.

## Requirement test cases

### Projects and settings

| Case | Primary requirements | Action and acceptance oracle |
|---|---|---|
| P1 Create and list | PRJ-001, PRJ-002, PRJ-003, PRJ-004, PRJ-005, PRJ-006 | From an empty library create three named projects in portrait, landscape and square. Verify distinct project identities, correct names, independent formats, a complete library listing and the route into capture. |
| P2 Reopen and isolate projects | PRJ-007, PRJ-008, PRJ-009 | Open a populated project, duplicate it and change the copy. Reopen both after relaunch. Check their expected independent states. Delete the copy, relaunch again and verify the source and another control project against their original manifests. |
| P3 Languages | SET-001, SET-002 | Navigate the library, capture, sequence, editor and settings in German and English. Controls initiate equivalent operations. Project names and user text remain verbatim across language switches. |
| P4 Project defaults | SET-003, SET-004, SET-005, SET-006 | Change onion count/opacity, capture-assistance defaults and default project format, then create a project. Verify the initial values. Change defaults again, relaunch, and check old and new projects against their own recorded values. |

### Capture, assistance and device-class parity

Run each hardware case on the iPhone 16 Pro and 12.9-inch iPad Pro (6th generation). Record model, OS/build, app commit, lens reference, capabilities and effective settings. Use a tripod, marked near/far targets and controllable lighting. Pair hardware observations with deterministic adapter tests for interruption and unavailable capabilities.

| Case | SM-02 requirements | Fixture and action | Expected result |
|---|---|---|---|
| C1 Preview and commit | CAP-001, CAP-002, CAP-003 | Move target in live view. Enable aids, capture, double-tap while busy, deny storage preflight, interrupt a second attempt, deliver its late callback after resume. Reopen project. | Preview tracks movement. One accepted trigger yields at most one clean output. Successful registration adds exactly one durable frame. Failed attempts add none. No preview aids appear in originals. No background capture. Resume revalidates the session and ignores stale callbacks. |
| C2 Lens and zoom | CAP-004, CAP-005, CAP-006, CAP-007 | Enumerate rear devices, select each offered lens, change zoom. Simulate an absent lens and temporary unavailability. | Active lens has stable identity, zoom readout follows effective zoom. Capability, availability, requested and effective values remain distinguishable. |
| C3 Focus | CAP-008, CAP-009, CAP-010, CAP-011 | Run autofocus, tap alternate targets, settle, lock, move target, shoot a series and unlock. | Supported adjustments take effect; effective focus mode and visible lock agree through the series. Unsupported or unknown settings never show a successful lock. |
| C4 Exposure and color | CAP-012, CAP-013, CAP-014, CAP-015, CAP-016, CAP-017, CAP-018 | Change light intensity and color under automatic modes; adjust compensation, lock exposure and white balance separately, shoot again, unlock. | Readback reflects applied compensation and lock states. Indicators match hardware; supported locks hold across captures. |
| C5 Camera guard | CAP-019, CAP-020 | Compare known match, clear mismatch, missing values, required unsupported control and mixed mismatch/unknown across lens, zoom, focus/exposure/WB locks and compensation. | Deviation outranks unknown, then match. Deviation warns, permits otherwise eligible capture; comparison alters neither settings nor expectations. |
| C6 Onion | ONS-001, ONS-002, ONS-003, ONS-004, ONS-005 | Use five ordered, distinct registered frames and one unregistered output. Toggle off/on, vary count 1–5 and opacity, reorder frames, vary base opacity at a fixed count and inspect the resulting composite. | The displayed count and base opacity match the setting. Prior registered frames follow sequence order, newest strongest, older progressively weaker. Off removes all. |
| C7 Aids | AST-001, AST-002, AST-003, AST-004, AST-005 | Toggle grid/thirds/horizon; tilt, steady and move device. Inject known stable, unstable, unknown and unassessable inputs. | Overlays follow controls; horizon reflects available measurement. Stability classification is visible; instability alone cannot block capture. No numeric threshold is assumed. |
| U1 Navigation parity | SM-03 cross-cutting | On both devices open library → project → capture ↔ sequence → editor → sequence; visit settings, transfers and recovery from their contract owners. Rotate with square project open. | Identical capabilities, ownership and state transitions for like hardware capabilities; layout may adapt. Project aspect ratio survives rotation. |

### Timeline, playback and editor

Use registered A/B/C frames with distinct images and recorded UUIDs. Repeat relevant paths with an empty Sequence, an Empty Frame and Missing/Damaged content. Record selected, editor, start and playhead identities separately. Use an injectable clock for playback. Detailed oracles follow [SM-05, blocks B–I](SM-05_Timeline_Playback_and_Frame_Editing.md).

| Case | Primary requirements | Action and acceptance oracle |
|---|---|---|
| T1 Timeline projection | TML-001, TML-002, TML-003, TML-004, TML-005, TML-006 | Select B and move it after C. Thumbnails show A/C/B, B remains visibly selected, and the UUID set and count match the original. Reject an unknown selection. An empty Sequence has no selected frame. |
| T2 Playback controls | PLY-001, PLY-002, PLY-003, PLY-004, PLY-005 | Start at selected B, pause at C, resume, then explicitly stop. Resume retains the playhead and Stop returns to B. Natural end without loop stops at C. Loop returns to B. With no selection start at A. With no frames playback cannot start. |
| T3 Navigation and faults | PLY-006, PLY-007, PLY-008 | Scrub during playback: pause before moving. While paused, scrub again and resume. Preserve the start identity. Counter shows playhead position and total. Encountering Missing/Damaged pauses visibly at that frame. Empty advances normally. Request structural mutation while playing: pause first and revalidate both identities; deleting the last frame clears both and stops. |
| T4 Project timing | PLY-009, PLY-010 | Switch between two supported project FPS values mid-interval. Timestamp trace retains the running interval and uses the new period from the next interval. Change FPS while paused and verify timing on resume. |
| T5 Frame editing | EDT-001, EDT-002, EDT-003, EDT-004, EDT-005 | Open B, reorder and duplicate. Copy follows source and is selected, with fresh frame/annotation UUIDs and independently editable properties. Insert Empty after selection, otherwise append or create first; select it. Delete selected frame: select successor, else predecessor, else none. Deleting the editor frame returns to Sequence. |
| T6 Undo | EDT-006 | Reverse all supported frame and text mutations in LIFO order across autosave. Restore original identities, order, properties and applicable selection. Each committed edit session or continuous gesture contributes one unit. Failed, cancelled and ineffective edits add none. Closing/reopening, switching projects or restarting cannot reuse prior project history. |
| T7 Text and originals | EDT-007, EDT-008, EDT-009, EDT-010, EDT-011, EDT-012, EDT-013, EDT-014 | Add overlapping labels, edit text, drag, resize, recolor, toggle bold and delete. Verify stable annotation IDs, newest label foremost, frame-relative bounded anchors, reproducible wrapping and unchanged original image digest. Blank new text creates nothing; clearing existing text deletes it. A damaged base retains annotations and locks normal editing. |

### Persistence, recovery and transfers

Use disposable project copies. Record stable frame IDs, original-content hashes, Sequence order and annotation values before each run. Inject failures at named persistence boundaries. Repeat termination and offline export on physical devices.

| Case and primary requirements | Fixture and procedure | Expected result and evidence |
|---|---|---|
| R1 Save boundary · RCV-001, RCV-002, RCV-003 | Capture a numbered image. Terminate before original persistence, between original and metadata commit, and immediately after the saved acknowledgement. Repeat with competing autosaves after reorder, annotation and FPS edits. | Nothing incomplete earns acknowledgement. Every acknowledged frame reopens exactly once with its original hash. Failed writes preserve the previous coherent state. A stale completion cannot reverse newer edits. Repeat with a normal close and with backgrounding while writes are pending. A regular close requires successful final persistence. Backgrounding must attempt the write and may leave it pending. Keep the event log and reopened inventory. |
| R2 Recovery · RCV-004, RCV-005, RCV-006, RCV-007 | Corrupt the newest revision. Supply a prior valid revision, orphan evidence with known and unknown intended positions, and an unrelated image. Restart twice. Repeat without any coherent revision. | Recover the valid revision. Register only eligible orphans at proven positions, preserving IDs and order. The second restart introduces no duplicates. If no valid revision exists, report recovery failure and prevent editing. |
| R3 Capacity · RCV-008, RCV-009 | Simulate insufficient space before capture, then inject a disk-full write failure after a successful preflight. Reopen after each attempt. | The first attempt is prevented and the second aborts safely. No incomplete frame is reported saved. Compare the prior acknowledged inventory and recovery evidence. |
| R4 Damage and status · RCV-010, RCV-011, RCV-012, RCV-013, RCV-014 | Remove one original or corrupt its content. Exercise clean startup, automatic recovery and user-review fixtures. Interrupt persistence after accepting recovery. | Where coherent, the project opens and identifies the affected frame. Damaged evidence survives. Record recovery level 0/1/2 separately from the visible project statuses Normal, Saving, Recovered and Attention Required. Normal mutations resume only after the accepted recovery result commits. |
| R5 Image import · IMG-001, IMG-002 | Import PNG and JPEG individually and repeat one file. Exercise selected, unselected and empty Sequences. Import a batch with a corrupt middle entry. | New IDs are distinct. Insert after selection, otherwise append or become first, then select. Only the successful ordered prefix remains. The failing entry stops processing. Registration and durable save are separately observable. |
| R6 Offline movie · EXP-001, EXP-002, EXP-003 | Export 24 numbered frames at 12 FPS offline, including an annotated black Empty Frame. Enable guides and loop, select a middle frame, and interrupt a second export. Repeat at a second supported rate and with a one-frame sequence. | Independently decode the MP4. Expect all 24 positions once in order, presentation times i/12 and duration two seconds. For the repeat fixtures verify each interval including the last and total duration N/F. Visible annotations appear, guides do not. Partial output never earns success. |
| R7 Image series · EXP-004, EXP-005 | Export the same Sequence once as PNG and once as JPEG. Repeat both media classes with an empty Sequence, a damaged frame and recovery completion pending or failed. | Each successful ZIP contains one correctly rendered image per position in recoverable order. Check the visible annotation and black Empty Frame in both formats. Ineligible states block media export. Pending autosave alone permits export of coherent state. |
| R8 Editable roundtrip · ARC-001, ARC-002, ARC-003, ARC-004, ARC-005, ARC-006, ARC-009, ARC-010 | Offline, export a populated project, transfer the archive to a clean container, import twice and edit an annotation in one copy. | Validate schema/version and reconstruct content without source-device paths. Each import creates an independent local project. Compare settings, FPS, Sequence, frame identities, originals and editable annotation properties/order. Source and sibling retain their original values. |
| R9 Archive rejection · ARC-007, ARC-008 | Attempt imports with unsupported version, truncation and missing required references over a populated library. | Validation fails before destructive effects. Existing projects retain their identities and contents. No merge, replacement or successful import is reported. |

## Execution, results and exit criteria

For each case, record case ID, linked requirement IDs, app build/commit, test target and level, device/model and OS build, fixture revision, preconditions, actions, expected and actual results, and supporting artifact or defect ID. Store the exported movie and decoded samples for R6, the pre/post inventory and event log for R1, and the lens/readback trace plus clean originals for C1–C5. For camera configuration with a missing capability, exercise the defined unavailable/unknown path and list which positive physical case still needs suitable hardware.

| Result | Meaning |
|---|---|
| NOT RUN | No execution on that build and target. This is the initial state for every case. |
| PASS | All specified assertions for that case and configuration were observed, with evidence. |
| FAIL | An observed result differs from the contract. Link the defect, input and reproducible steps. |
| BLOCKED | A dependency prevented a verdict. Identify the missing build, hardware, runtime, contract decision or other dependency. |

For combined UI/hardware cases keep separate results per applicable method and device. An unexercised hardware assertion stays visible. For open behavioral details use only settled contract invariants. Record a dependency where a numerical threshold or an undecided behavior would otherwise be needed. See the [open-detail register](OPEN_DETAILS_AND_HANDOFFS.md).

At each implementation block run its unit and contract checks, the cross-component flows affected by the change and regressions on previously delivered blocks. Attach evidence to the exact build. Rerun a failed case on the fix, including related regression cases. For the overall verification review, account for every SM-02 ID, all applicable device/OS rows and the three priority scenarios. Open failures, blocked assertions and missing evidence keep their recorded status. SM-AUD-05 can be reevaluated against those implementation and execution records. This document supplies test design only.
