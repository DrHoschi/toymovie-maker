# SM-08 – Technical Architecture & Platform

**Decision record SM-D08-001 · DECIDED · 2026-12-04**  
Build the first V1 client as one native Swift / SwiftUI application for iPhone and iPad. Use AVFoundation for capture and local video writing, and SQLite for project storage and recovery. The decision is based on the published APIs and the V1 contracts. Physical-device and build verification belong to [SM-09 test plan](SM-09_Validation_and_Test_Specification.md).

## Target devices

| Target | Deployment floor | First evidence required |
|---|---|---|
| iPhone with a rear camera | iOS 18.0 | iPhone 16 Pro. Record installed OS/build, exposed rear devices, locks and the actual lens used. |
| iPad with a rear camera | iPadOS 18.0 | iPad Pro 12.9-inch (6th generation, M2). Record installed iPadOS version/build at execution and run the same workflows on its available rear lenses. |
| Lower-bound coverage | Each platform's 18.0 deployment target | Verify availability at build time and the oldest supported runtime on physical hardware. Record any untested combination explicitly. |

18.0 is a project choice anchored to the iPhone 16 generation and including older compatible iPads. Exact camera capabilities vary by model and lens. A single-lens iPad gets the same capture, recovery and export semantics. Its selector offers only its available rear camera. The two form factors share the feature set and may use different layouts. The initial delivery targets Apple devices. Android remains a future platform decision. Build and sign with Xcode on a compatible Mac, recording the Xcode and SDK versions separately from the deployment floor. [Apple deployment targets](https://developer.apple.com/xcode/system-requirements/) · [Compatible iPads](https://support.apple.com/en-ie/104986)

## Alternatives assessed against the three acceptance questions

| Approach | Lens and capture controls | Persistence and restart | Offline MP4 | Decision |
|---|---|---|---|---|
| Native Swift | Direct discovery of physical cameras and per-device inspection of effective focus, exposure and white balance. | App-owned storage with transactional writes, explicit acknowledgement and recovery. | AVAssetWriter accepts local media with explicit presentation times. | Selected for both reference devices. One capture and export implementation serves both. |
| Web app / PWA | Available camera tracks expose browser- and device-dependent capabilities. Full lock and lens readback on the reference devices needs separate proof. | IndexedDB or origin-private files can work offline. WebKit applies quota, eviction and a heuristic persistence grant. | A local encoder and MP4 muxer are feasible subject to codec support. Stream recording alone does not establish exact sequence timing. | Useful for the prototype. The extra evidence needed for camera control and retained projects makes it the weaker first delivery route. |
| Cross-platform app, represented by Flutter | A camera plugin or Swift adapter can access AVFoundation. Each device-specific control still needs capability and effective-state checks. | A native-backed store can implement the same commit and recovery protocol. | A native writer can be called from the shared app. | Viable for shared Apple/Android delivery. For the two Apple reference devices it adds an integration layer, with little immediate reuse beyond the native universal app. |

Platform evidence: [Apple camera discovery](https://developer.apple.com/documentation/avfoundation/choosing-a-capture-device) · [Apple camera control](https://developer.apple.com/documentation/avfoundation/avcapturedevice) · [W3C camera capability model](https://www.w3.org/TR/image-capture/) · [Safari Image Capture](https://webkit.org/blog/16574/webkit-features-in-safari-18-4/) · [WebKit storage policy](https://webkit.org/blog/14403/updates-to-storage-policy/) · [WebCodecs codec support](https://www.w3.org/TR/webcodecs/) · [Flutter native integration](https://docs.flutter.dev/platform-integration/platform-channels) · [AVAssetWriter](https://developer.apple.com/documentation/avfoundation/avassetwriter)

## Architecture and requirement owners

| Component and owner | V1 requirements | Interface and responsibility |
|---|---|---|
| Project library and settings, SM-02/03 | PRJ 9, SET 6 | SwiftUI screens call project operations by stable ID. Defaults initialize new projects. Device layout and language share one domain model. |
| Capture session, SM-04 | CAP 20 | A serialized AVFoundation session returns at most one clean photo per accepted attempt. Publish effective device state separately from requested settings. |
| Preview and assistance, SM-04 | ONS 5, AST 5 | Composite live preview, up to five prior registered frames, guides, status and controls on screen. Consume motion data where available for horizon and stability. Originals exclude these overlays. |
| Sequence and editing, SM-05 | TML 6, EDT 14 | A Swift domain model owns frame identity, mutable sequence order, selection, annotation state and session Undo. Apply persistent mutations through the project store. |
| Playback, SM-05 | PLY 10 | Use the authoritative ordered sequence and project FPS. Use a distinct playback playhead and a shared renderer for originals, empty frames and editable annotations. |
| Project store and recovery, SM-06 | RCV 14 | Serialize project writes. Commit complete frame content before registration, retain a previous valid state, and reconcile interrupted writes on restart. |
| Import, media export and editable archives, SM-07 | IMG 2, EXP 5, ARC 10 | Decode individual images into import candidates. Media jobs consume an eligible snapshot. A separate versioned archive adapter transfers originals, metadata, ordering and annotations with portable references. Validate into staging before publishing a new editable project instance. All three paths work locally. |

The groups cover the 106 rows of [SM-02](SM-02_Functional_Specification.md) at architecture level. The [open-detail register](OPEN_DETAILS_AND_HANDOFFS.md) retains authority over its nine open and three deferred entries.

## Feasibility and acceptance evidence for SM-09

### 1. Stable camera series

Discover rear devices by position and type. Bind the session to a physical device for an explicit lens selection. Query supported focus, exposure and white-balance modes and current availability for each lens. Apply supported locks, read back effective values, and display their actual states. Include identity, zoom, focus/exposure/white-balance modes and exposure compensation in the read-only camera guard. Revalidate after an interruption or a return to the foreground. Render onion skins from the registered sequence in a separate preview layer. [SM-04](SM-04_Camera_and_Capture_Engine.md) · [Apple capture controls](https://developer.apple.com/documentation/avfoundation/avcapturedevice)

Device check: select each exposed rear lens, capture a numbered series with the supported locks engaged, move a foreground figure and vary illumination. Record effective lens, modes and observable capture values across the series. Repeat after interruption and on the iPad's actual lens set. Verify truthful unavailable states, discrepancy warnings and clean original photos.

### 2. Acknowledged captures survive interruption

Store durable projects in Application Support. Use a project-local SQLite database in WAL mode with synchronous=FULL on each writing connection. Read back the effective configuration. Stage the complete encoded original, its stable frame ID, project ownership and recoverable placement evidence in one transaction. In the next transaction register the frame against the current project revision, retain the previous valid revision and make registration idempotent by ID. Report a saved frame only after that final successful commit covers all required resources. A storage check precedes capture and each write still handles an actual full-disk failure. Keep an independently readable last-known-good recovery snapshot and retain its referenced resources. Verify the snapshot before replacing the previous one. [SM-06](SM-06_Persistence_Autosave_and_Recovery.md) · [SQLite durability settings](https://www.sqlite.org/pragma.html#pragma_synchronous)

On restart, resolve a committed original with interrupted registration through the SM-06 orphan rules. Unknown placement goes to review. A partial write cannot create a normal sequence member. Preserve evidence of damage and persist accepted recovery before resuming edits. Simultaneous saves or retries cannot regress the project revision or add a frame twice.

Device check: inject termination before staging commit, between the two commits, and immediately after the saved acknowledgement. Compare frame IDs, order and original contents on reopen. Repeat recovery to check idempotence. Include low space, invalid latest state, interrupted background work and the previous valid state. Run process termination separately from the restart/power-loss durability checks and identify which failure was actually exercised.

### 3. Frame-accurate offline MP4

Use the current eligible authoritative sequence and capture its order, project FPS and visible edits in one export snapshot. Render one frame at a time with bounded buffers. Compose original content plus visible annotations, or an opaque black canvas plus visible annotations for an Empty Frame. Follow SM-07 eligibility for missing/damaged frames and recovery. Pending autosave alone permits export. Write locally to an MP4 container with AVAssetWriter. H.264 is the initial encoder choice. At rate F the frame at zero-based index i starts at rational time i/F, displays for 1/F, and the session ends at N/F. Publish the temporary output only after successful finalization. [SM-07](SM-07_Import_and_Export.md) · [Apple AVAssetWriter](https://developer.apple.com/documentation/avfoundation/avassetwriter) · [End of writing session](https://developer.apple.com/documentation/avfoundation/avassetwriter/endsession(atsourcetime:))

Device check: export 24 numbered frames at 12 FPS in airplane mode, including an annotated Empty Frame. Decode the MP4 independently and check the visible order 1–24, 24 presentation samples and exactly 2 seconds including the last frame. Repeat at a second supported project rate, with a one-frame sequence, and with an interrupted or space-limited export. Only a complete file qualifies as success.

## Handoff

SM-09 specifies the device and OS matrix, executable fixtures, evidence format and acceptance criteria for all requirement groups. Attach build/commit, model and OS to each device result. Platform choice is decided; device qualification, implementation verification (SM-AUD-05) and release readiness are open. After SM-09 and the [project-wide specification review](V1_IMPLEMENTATION_AND_TEST_ROADMAP.md), the first implementation block covers project identity, settings, persistent saves, reopen and recovery (PRJ, SET, RCV).
