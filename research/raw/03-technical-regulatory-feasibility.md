# 03 - Technical and Regulatory Feasibility (raw research notes)

- Date of research: 2026-12-16
- Scope: pose-estimation options on iOS, published accuracy, multi-view capture, "muscle tension", rep/velocity methods, regulatory and privacy, setup ergonomics.
- Status: raw notes. Not legal advice. Regulatory sections need review by counsel before any claim wording ships.

## How to read this file

Confidence tags:

- **[Certain]** - stated by a primary source (statute, regulator, vendor documentation, the paper itself) as surfaced in search results, or corroborated by several independent sources.
- **[Likely]** - stated by one or two credible secondary sources (law-firm alerts, reviews, developer write-ups), or a reasoned inference from cited evidence.
- **[Guessing]** - inference with thin or no direct evidence. Treat as a hypothesis to test.

**Important method limitation.** In this session, direct page fetches were blocked by the network allowlist (developer.apple.com and ai.google.dev both failed to resolve). Everything below comes from web-search result summaries, not from reading the full primary pages. Where a claim rests on a search snippet of an Apple or FDA page rather than the page itself, I have capped it at [Likely] unless multiple sources agree. Section 9 lists what must be re-verified against primary documents.

"Not found" means I searched and did not find evidence; it does not mean the thing does not exist.

---

## 1. iOS pose estimation options

### 1.0 Platform baseline

- iOS 26 shipped in autumn 2025; iOS 27 is reported by a third-party blog as released 14 September 2026 with ARKit object tracking as its main ARKit addition. [Likely] Source: https://www.kivicube.com/post/visionos27-arkit-update/ , https://developer.apple.com/videos/play/wwdc2026/283/
- Since iOS 18 the Vision framework has a Swift-only API (`DetectHumanBodyPoseRequest`, `DetectHumanBodyPose3DRequest`) alongside the older `VN`-prefixed classes. [Likely] Source: https://developer.apple.com/documentation/vision.md
- WWDC 2025 / WWDC 2026 body-pose additions: **not found.** Searches surfaced no new body-pose request or revision for iOS 26 or iOS 27. A third-party reference lists a WWDC 2026 session 237 "What's new in image understanding" but its contents were not retrievable. A miniswift summary says the iOS 27 ARKit SDK has "35 new APIs, 2 deprecated"; whether any touch body tracking is unverified. Sources: https://charleswiltgen.github.io/Axiom/reference/vision-ref , https://miniswift.run/whats-new/arkit/

### 1.1 Comparison table

| Option | Joints | 2D / 3D | Device / OS requirement | Licensing | Frame rate on recent iPhones |
|---|---|---|---|---|---|
| Apple Vision 2D body pose (`VNDetectHumanBodyPoseRequest` / `DetectHumanBodyPoseRequest`) | Up to 19 body points [Certain]; newer revision can also return hand joints alongside the body skeleton [Likely] | 2D, normalized image coordinates, origin bottom-left | iOS 14+ (VN API); Swift API iOS 18+. Works with front or rear camera and with recorded video | Part of the OS SDK, no separate licence or fee [Likely] | Not published by Apple. Developer reports: 8-12 ms per frame on iPhone 13+, about 9 ms on iPhone 15/16 class; 30 fps sustained on iPhone 12+, 60 fps on iPhone 13 Pro+ [Guessing - blog figures, unverified] |
| Apple Vision 3D body pose (`VNDetectHumanBodyPose3DRequest`) | 17 joints [Certain] | 3D, metres, relative to root (hip) joint | iOS 17+ (VN API); Swift API iOS 18+. Depth input optional; without depth metadata height falls back to a 1.8 m reference [Likely] | OS SDK | Not found. One skeleton only, for the most prominent person [Likely] |
| ARKit body tracking (`ARBodyTrackingConfiguration`) | Commonly cited as 91 joints in the 3D skeleton; **not confirmed** in this research | 3D, world space, with 2D skeleton too | Rear camera only [Certain]; A12 chip or later [Likely]. LiDAR is not stated as required | OS SDK | Not found |
| Google MediaPipe Pose Landmarker (BlazePose GHUM) | 33 landmarks [Certain] | 2D normalized plus 3D "world" landmarks; optional segmentation mask | iOS via MediaPipe Tasks library; Lite / Full / Heavy models | Framework code Apache 2.0 [Likely]; licence coverage of the downloadable `.task` model bundle is asked about on Google's forum with no official answer found [unverified] | Legacy docs: Pixel 3 GPU 20 / 25 / 53 ms for Lite / Full / Heavy. iPhone 12 CPU reported about 18 / 35 / 55 ms; one developer reports GPU-delegate thermal throttling from 30 fps to 18 fps after about 8 minutes on iPhone 12 [Guessing - single blog] |
| MoveNet (Lightning / Thunder) | 17 COCO keypoints | 2D | TFLite / LiteRT model; 192x192 and 256x256 inputs | Apache 2.0 per a third-party model table [Likely] | iPhone figures not found |
| Ultralytics YOLO pose (v8 / 11 family) | 17 COCO keypoints by default | 2D, multi-person | Core ML export possible | **AGPL-3.0** by default; Ultralytics states embedded / edge / SaaS commercial use needs a paid Enterprise Licence [Certain] | iPhone figures not found |
| RTMPose / RTMW (OpenMMLab) | RTMPose: 17 COCO body keypoints; RTMW whole-body: 133 (17 body, 6 foot, 68 face, 42 hand) | 2D (RTMW has a 3D variant) | Needs conversion to Core ML / LiteRT; top-down, so needs a person detector first | Apache 2.0 [Certain] | Paper: RTMPose-s 70+ fps, RTMPose-m 35+ fps on Snapdragon 865. iPhone figures not found |

Sources for the table:

- Vision 2D, 19 points, iOS 14: https://developer.apple.com/documentation/vision/vndetecthumanbodyposerequest.md , https://developer.apple.com/tutorials/data/documentation/vision/detecting-human-body-poses-in-images.md
- Vision hands-with-body and newer revision: https://developer.apple.com/documentation/updates/vision.md , https://www.kodeco.com/ios/paths/apple-ai-models/49307523-vision-framework/04-unveiling-new-vision-framework-features-in-ios-18-ios-26/02
- Vision 3D, 17 joints, metres, single person, 1.8 m fallback: https://developer.apple.com/videos/play/wwdc2023/111241/ , https://wwdcnotes.com/notes/wwdc23/111241 , https://developer.apple.com/documentation/vision/humanbodypose3dobservation.md
- Vision speed (blogs): https://dev.to/benjamin_pires_59127eddff/on-device-pose-estimation-on-ios-what-actually-works-in-production-not-just-research-papers-48ma , https://lionvaplus.com/blog/blazepose-vs-apple-vision-2026-27-fps-is-37-ms-per-frame.php
- ARKit rear camera only / A12: https://developer.apple.com/documentation/arkit/arbodytrackingconfiguration.md , https://developer.apple.com/forums/thread/687484 , https://developer.apple.com/forums/thread/127463
- MediaPipe: https://developers.google.com/edge/mediapipe/solutions/vision/pose_landmarker , https://github.com/google-ai-edge/mediapipe/blob/master/docs/solutions/pose.md , https://dev.to/diyoraharshit52/mediapipe-on-ios-what-the-docs-leave-out-22bl , https://discuss.ai.google.dev/t/commercial-use-of-mediapipe-pose-landmarker-full/184033
- MoveNet: https://pocketpose.github.io/models
- Ultralytics licence: https://www.ultralytics.com/license , https://www.ultralytics.com/blog/is-yolo-free-for-commercial-use
- RTMPose / RTMW: https://arxiv.org/abs/2303.07399 , https://arxiv.org/abs/2407.08634 , https://github.com/open-mmlab/mmpose/releases

### 1.2 Notes and known weaknesses per option

**Apple Vision 2D**

- Apple publishes no model card and no accuracy figures for body pose. [Likely] Source: https://aifitnessapi.com/motion/apple-vision-body-pose
- Google's MediaPipe quality table (a competitor's benchmark) ranks Apple Vision below all three BlazePose variants. [Likely - secondary report of a vendor benchmark] Source: https://lionvaplus.com/blog/blazepose-vs-apple-vision-2026-27-fps-is-37-ms-per-frame.php
- 19 points cover head, shoulders, elbows, wrists, hips, knees, ankles, neck and root. No foot (heel / toe) landmarks, which limits ankle and heel-lift analysis. [Likely - the absence of foot points is inferred from the joint list; confirm against the JointName page]
- One peer-reviewed validation found: shoulder range of motion from Apple's Vision framework tracked marker-based mocap closely (R squared above 0.93) but slightly overestimated. 20 healthy people, preliminary study. [Certain that the study reports this] Source: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10818695/

**Apple Vision 3D**

- Returns one person only; positions in metres relative to the root joint; exposes a camera-origin matrix and a body-height estimate. Height is measured only when depth metadata is present, otherwise assumes 1.8 m, so absolute scale is unreliable without depth. [Likely] Source: https://developer.apple.com/videos/play/wwdc2023/111241/
- Peer-reviewed accuracy validation of Vision 3D for exercise joint angles: **not found.**
- Real-time frame rate: **not found.**

**ARKit body tracking**

- Rear camera only. This means the user cannot see the screen while being tracked unless the phone faces away from them (audio feedback or a second display required). [Certain for the constraint; the UX consequence is an inference]
- Reliability risk: developers reported `ARBodyTrackingConfiguration` returned no valid `ARBodyAnchor` on LiDAR devices on iOS 26.0 and 26.1 (feedback FB15128723); a forum reply says it works again in iOS 26.3. A similar regression was reported on iOS 18.0 / 18.1. Status on iOS 27: **not found.** [Likely] Sources: https://developer.apple.com/forums/thread/804899 , https://developer.apple.com/forums/thread/803714 , https://developer.apple.com/forums/thread/766086
- Validation against Vicon (TUM, eight bodyweight exercises, two iPads): ARKit "accurately tracks the movement itself" but shows "significant limitations in tracking the full range of motion in joints"; accuracy depends mainly on joint visibility. An earlier ARKit-vs-Vicon squat study reported a mean correlation of 0.705 for the knee angle. [Certain that the studies report this] Sources: https://mdpi.com/2076-3417/12/10/4806 , https://mediatum.ub.tum.de/doc/1661262/1661262.pdf , https://www.researchgate.net/publication/351446785_Mobile_Motion_Tracking_for_Disease_Prevention_and_Rehabilitation_Using_Apple_ARKit

**MediaPipe / BlazePose**

- 33 landmarks include heels and foot index points, which Vision 2D lacks. [Certain] Source: https://developers.google.com/edge/mediapipe/solutions/vision/pose_landmarker
- 3D world landmarks depend strongly on camera viewing angle and exercise. [Likely] Source: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12378739/
- Sustained use heats the phone; a full workout is far longer than the 8 minutes at which throttling was reported. [Guessing - single developer report] Source: https://dev.to/diyoraharshit52/mediapipe-on-ios-what-the-docs-leave-out-22bl

**YOLO-pose**

- Licence is the blocker, not the technology: shipping it in a closed-source App Store app requires an Ultralytics Enterprise Licence. Price: **not found.** [Certain for the licence position] Source: https://www.ultralytics.com/license

**RTMPose / RTMW**

- Permissive licence and strong accuracy-for-speed, but no first-party iOS runtime; integration and Core ML conversion effort falls on us. [Likely]

### 1.3 Shared weaknesses (all single-camera models)

Evidence found:

- Accuracy "mainly depended on the visibility of the tracked joints". [Certain] Source: https://mdpi.com/2076-3417/12/10/4806
- 2D joint angles are "highly sensitive to perspective distortion, and non-sagittal recordings can produce misleading trajectories even when the underlying movement is technically sound"; performance "depended strongly on camera orientation and visual occlusion" for squat, bench and deadlift. [Certain that the preprint states this; it is a preprint] Source: https://arxiv.org/pdf/2608.24384
- Pose estimation "tends to be especially noisy for tasks with unusual poses and for tasks that must be analysed on the side view". [Certain that the paper states this] Source: https://arxiv.org/pdf/2312.11340
- More markers are lost in squatting than in other tasks, attributed to object and self-occlusion. [Certain that the paper states this] Source: https://arxiv.org/pdf/2404.01576

Evidence **not found** (no study isolating these variables):

- Occlusion specifically by barbell plates.
- Loose clothing.
- Low light.
- Floor exercises (supine, prone, plank positions).

These are widely reported by practitioners as failure modes, and it is reasonable to expect them [Guessing], but we have no numbers. They must be measured in our own test protocol.

---

## 2. Published accuracy versus marker-based motion capture

### 2.1 What the studies report

| System / setup | Task | Reference | Reported error | Source |
|---|---|---|---|---|
| OpenCap, two iPhones | Walking, squat, sit-to-stand, drop jump; 10 healthy adults | Marker mocap + force plates | Joint-angle mean absolute error about 4.5 deg; RMSE range 2.0-10.2 deg across lower-limb angles; marker error about 32 mm | https://pmc.ncbi.nlm.nih.gov/articles/PMC10586693 , https://www.termedia.pl/,78,56930,1,0.html , https://mdpi.com/1424-8220/24/10/3091 |
| OpenCap, two iPhones | Loaded barbell squat, 60% and 70% 1RM; 21 participants | Marker mocap | "Moderate agreement"; largest errors at pelvis and sagittal hip and ankle. Numeric RMSE: not retrieved | https://utheses-gateway.univie.ac.at/api/document/get/file/79741 (thesis, not peer-reviewed) |
| OpenCap | Bodyweight air squat, athletes | Marker mocap | RMSE 8.127 (units as reported), R squared 0.957 | https://par.nsf.gov/biblio/10587710 |
| OpenCap | Back squat, knee, small pilot | Marker mocap | Mean difference 16.9 deg (SD 18.3) | https://doaj.org/article/2f8bee3e12284d718a78a40be7d59c36 |
| OpenCap Monocular (one phone, WHAM + optimisation, cloud) | Walking, squat, sit-to-stand | Marker mocap + force plates | 4.8 deg rotational MAE, 3.4 cm translational MAE; regression-only baseline 9.3 deg / 11.0 cm | https://arxiv.org/abs/2603.24733 (preprint, March 2026) |
| Single-camera pose estimation (not Apple) | Several tasks | Multi-camera mocap | Joint-angle RMSE 2.10-10.98 deg; trajectory RMSE 5.95 cm | https://doi.org/10.1109/access.2026.3687207 |
| 2D AI pose model, single camera | Single-leg squat | Marker mocap | RMSE hip 5.6 deg, knee 2.9 deg, ankle 3.5 deg | https://www.researchgate.net/publication/364090852_Validity_of_an_artificial_intelligence_human_pose_estimation_model_for_measuring_single-leg_squat_kinematics |
| MediaPipe BlazePose Heavy, one lateral phone | Squat, knee flexion; 15 adults | Goniometer + Kinovea (not mocap) | Without quality gating: ICC 0.428, RMSE 25.43 deg. Static: ICC 0.874, RMSE 15.49 deg, angle-dependent bias | https://pmc.ncbi.nlm.nih.gov/articles/PMC13730411 |
| MediaPipe, three cameras | Deep squat; 6 adults | Vicon | Mean segment orientation error 9.6 deg; overall angle error 6.4 deg | https://www.mdpi.com/1424-8220/26/21/6773 |
| MediaPipe Pose, single camera | Knee valgus, single-leg landing | Vicon | Valgus angle error 18.83-19.68 deg | https://www.cell.com/heliyon/fulltext/S2405-8440(24)12369-9 |
| BlazePose | Gait | Vicon | RMSE up to 14.2 deg (left knee, slow gait) | https://www.researchsquare.com/article/rs-3239200/v1 |
| OpenPose, varying camera angle | Front lunge | Mocap | Knee RMSE 15.50-29.44 deg; hip 15.20-25.25 deg depending on view | https://doi.org/10.3390/s25030799 |
| Apple ARKit | Squat | Vicon | Knee angle correlation 0.705; range of motion under-tracked | https://www.researchgate.net/publication/351446785 , https://mdpi.com/2076-3417/12/10/4806 |
| Apple Vision 2D | Shoulder range of motion; 20 adults | Marker mocap | R squared above 0.93, slight overestimate | https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10818695/ |

Confidence on the table as a whole: [Likely] - figures are taken from search-result summaries of the papers, several of which are preprints or theses. Per-joint tables were not read.

Headline reading of the evidence:

- Best case, purpose-built pipeline with biomechanical model (OpenCap, two views or monocular with cloud optimisation): about 4-5 deg mean error in healthy adults doing unloaded movements. [Likely]
- Off-the-shelf single-camera on-device models, sagittal view: high single digits to mid-teens of degrees, with outliers above 25 deg when detection quality is not gated. [Likely]
- Frontal-plane angles (knee valgus) from a single camera: errors near 19 deg in the one direct study, which is larger than the effect being measured. [Likely]
- Peer-reviewed validation of **Apple Vision or ARKit for loaded barbell squat or deadlift**: **not found.** The only loaded-barbell validation found is an OpenCap thesis.

### 2.2 What this implies for form-fault detection

These are reasoned inferences from the error magnitudes above, not findings of any single study. All [Likely] unless marked.

Reliably detectable from **one** well-placed camera (large-amplitude, in-plane, or timing-based):

- Rep count, tempo, phase durations, pauses, time under tension (timing, not angle accuracy).
- Squat depth relative to a threshold, in a side view (hip-crease versus knee height is a relative position, tolerant of a several-degree error).
- Gross range-of-motion shortfalls (partial reps, incomplete lockout).
- Gross torso lean change and "hips rise first" patterns in side view (relative timing of hip and shoulder trajectories).
- Bar path and bar speed in side view when the plate is tracked directly (section 5).
- Rep-to-rep consistency (comparing the user with themselves cancels much systematic bias). [Guessing - plausible but not directly evidenced]

Marginal with one camera; needs the correct view and should be shown as low-confidence:

- Knee valgus / knee cave: needs a frontal view, and even then the single-camera error reported (about 19 deg) exceeds typical fault magnitudes. Only gross collapse is plausibly detectable.
- Left-right asymmetry and hip shift: frontal view only; small asymmetries are below the noise floor.
- Elbow flare in pressing: view-dependent.
- Heel lift: needs foot landmarks (BlazePose has them, Vision 2D does not).

Not credibly detectable from pose skeletons at all:

- Lumbar flexion ("back rounding") and "butt wink". No option above has spine landmarks beyond neck / root / a single spine point, and the fault is a few degrees of segmental motion, well inside the error band. [Likely]
- Scapular position, wrist deviation under the bar, bracing, grip.
- Any internal quantity (joint load, muscle force) to a clinically meaningful accuracy.

Two views or a biomechanical model improve 3D angles toward the 4-6 deg range but do not remove the spine limitation. [Likely]

A three-camera MediaPipe study's own caution applies generally: an overall error of 6.4 deg "warrants caution for outcomes that depend on changes of only a few degrees". Source: https://www.mdpi.com/1424-8220/26/21/6773

---

## 3. Multi-view capture

### 3.1 What OpenCap does

- Two or more iOS devices on tripods, a printed checkerboard, and a separate device running the web app. Phones are paired to a web session. [Certain]
- Extrinsic calibration from a single checkerboard image visible to all cameras; a printed board performed close to a precision-manufactured one. [Certain]
- Pipeline after calibration, in the cloud: 2D pose detection (OpenPose or HRNet), synchronisation, triangulation, LSTM "marker augmentation" to predict anatomical markers, then OpenSim scaling and inverse kinematics; kinetics from muscle-driven simulation. [Certain]
- It is post-hoc cloud processing, not real-time on-device feedback. [Likely - follows from the pipeline description]
- OpenCap Monocular (released 2026, University of Utah) does the same from one phone using WHAM plus optimisation; code is open source. Preprint only. [Likely]
- Licence terms for commercial reuse of OpenCap code or service: **not found.**

Sources: https://pmc.ncbi.nlm.nih.gov/articles/PMC10586693 , https://mobl.mech.utah.edu/wp-content/uploads/2023/12/opencap.pdf , https://arxiv.org/abs/2603.24733 , https://mobl.mech.utah.edu/opencap-monocular-released/

### 3.2 Two-iPhone synchronised capture: feasibility

Calibration

- Checkerboard extrinsic calibration is proven (OpenCap). [Certain]
- Alternatives (calibrating from the person's own skeleton, or from ARKit world maps): **not researched / not found.**

Time synchronisation

- Each iPhone timestamps frames against its own capture-session clock (`synchronizationClock`, replacing the deprecated `masterClock`); these clocks are per-device, so cross-device alignment needs an explicit offset estimate. [Likely] Sources: https://developer.apple.com/documentation/avfoundation/avcapturesession/masterclock , https://twocentstudios.com/2025/02/06/avcapturemoviefileoutput-recordedduration-is-inaccurate/
- `AVCaptureVideoDataOutput` is recommended over movie-file output for accurate per-frame timestamps; video stabilisation adds buffering latency and should be disabled. [Likely] Source: https://developer.apple.com/forums/thread/742022
- Known sync approaches: an audio event (clap) at the start; a visible LED / light event with frame interpolation; software clock sync over Wi-Fi (a published Android-only library, libsoftwaresync, reports under 250 microseconds). No equivalent iOS library was found. Even hardware-synced rigs report occasional deviations of up to two frames at 60 fps. [Likely] Sources: https://arxiv.org/pdf/2506.13040 , https://arxiv.org/pdf/1812.09366.pdf
- How OpenCap itself synchronises (search summary says "synchronization" is a pipeline step after pose detection, implying post-hoc alignment from the pose signals): mechanism detail **not found.**
- Accuracy of MultipeerConnectivity for clock-offset estimation: **not found.**

Transport / pairing

- MultipeerConnectivity suitability for live frame or keypoint streaming: **not found** in this research. It is the conventional Apple peer-to-peer API, but latency and reliability in a crowded gym RF environment are unverified. [Guessing]
- Continuity Camera: an iPhone can act as an external camera for Mac, Apple TV, and iPad (external cameras supported from iPadOS 17). Using a second **iPhone as a Continuity Camera for another iPhone**: **not found**, and I would not plan on it. [Likely]
- `AVCaptureMultiCamSession` is for multiple cameras on the same device (front + rear, or rear lenses), not for two phones. It does not give two useful viewpoints of the lifter. [Likely] Source: https://developer.apple.com/documentation/avfoundation/avcapturemulticamsession.md

Processing cost

- Running pose on two streams and triangulating in real time on-device: feasibility and frame rate **not found.** A practical pattern is each phone runs its own pose model and sends only keypoints. [Guessing]

### 3.3 Sequential single-phone angles (re-positioning one phone)

- No published validation of "fuse separate sets filmed from different angles" was found. It cannot produce true 3D for a given rep, because the reps are different. [Likely]
- What it can do: assign each fault check to the view where it is observable (depth, bar path, torso lean from the side; knee tracking and symmetry from the front), then merge the findings at the report level. This matches how competitor apps prescribe a specific angle per lift (section 7). [Likely]

### 3.4 Assessment

- Two-phone true 3D is feasible in principle and proven as an offline research workflow, but it adds a second device, a calibration step, a sync mechanism, and a setup burden that conflicts with a gym floor. [Likely]
- For an MVP, single phone with per-exercise prescribed angle is the lower-risk path; two-phone capture is a later, opt-in "assessment" mode. [Likely - design judgement]

---

## 4. "Muscle tension": what video can and cannot support

### 4.1 Derivable honestly from video

| Quantity | How | Honesty level |
|---|---|---|
| Time under tension (per rep, per set, per session) | Timing of rep phases from joint-angle or bar trajectory | Direct measurement of **duration under load**, not of tension magnitude |
| Tempo (eccentric / pause / concentric durations) | Same | Direct |
| Range of motion | Joint angle excursions | Measurement with the error bands in section 2 |
| Bar / segment velocity, velocity loss across a set | Plate or joint tracking | Measurement; validity depends on method (section 5) |
| External joint moment (approximate) | Inverse dynamics from segment positions, user-entered load and body mass | **Model estimate.** See caveat below |
| "Muscles targeted" for an exercise | Lookup from exercise identity, from literature | Reference information, not a measurement of this user |

Evidence and caveats:

- Time under tension is a duration. Its link to hypertrophy is weak as a per-set target: a 2015 meta-analysis (8 studies, 239 participants) found repetition durations from 0.5 to 8 seconds produced similar hypertrophy when sets were taken to failure, with very slow (about 10 s) reps inferior. So the app should report TUT, not present more TUT as better. [Certain that the meta-analysis reports this] Source: https://pubmed.ncbi.nlm.nih.gov/25601394/
- Velocity loss is a reasonable **fatigue proxy**: reviews report near-linear increases in fatigue markers as within-set velocity loss increases, and very strong correlations with mechanical, metabolic and perceptual fatigue markers. The evidence is correlational. [Certain that the reviews report this] Sources: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9807551/ , https://link.springer.com/doi/10.1186/s40798-021-00404-9
- Inverse dynamics from video has a structural problem for squats and deadlifts: with both feet on the ground, video alone does not give the split of ground reaction force between the feet, so classic inverse dynamics is "infeasible" without assumptions or a model. OpenCap works around this with muscle-driven simulation; newer work uses machine-learned ground reaction forces. [Certain that the preprint states this] Source: https://www.biorxiv.org/content/10.64898/2025.12.19.695562.full.pdf
- In a lifting comparison, OpenCap lumbar moments showed the largest errors (amplified by trunk inertia) while still correlating up to 0.9 with the reference. Knee-moment error for loaded squats: **not found.** [Likely - thesis] Source: https://thesis.unipd.it/handle/20.500.12608/94137
- A different (multi-camera commercial) markerless system matched marker-based knee and ankle moments with RMSD up to 2.66 % height x weight. Not a phone, not single camera. [Certain that the study reports this] Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC11275905
- Any on-device joint-moment figure from one phone inherits joint-centre errors, assumed segment masses, and the assumed load. Its absolute accuracy for our stack is unknown. [Likely]

### 4.2 Requires EMG (or is not measurable from video)

- Muscle activation level, percent of maximum voluntary contraction, which muscle is "firing", motor-unit recruitment, and actual muscle-tendon force. [Likely]
- Even EMG is not the same thing as muscle force or normalised activation: "surface EMG signals are correlated with muscle activation but are not directly equivalent". [Certain that the paper states this] Source: https://arxiv.org/html/2605.14772

### 4.3 Research and products claiming muscle activity from video

- Research exists: "Muscles in Action" (Columbia, ICCV 2023) trains video-to-EMG on 12.5 hours of synchronised video and surface EMG from **10 subjects**; it infers muscle activity from motion priors, not from anything visible in the muscle. Later work (BioHuman, 2026) reports a correlation with EMG of 0.66 versus 0.39 for a two-stage baseline, on its own benchmark, after temporal alignment. Authors note "the substantial gap between externally observable pose and internal muscle activation limits the accuracy and generalization of current approaches" and a lack of large synchronised datasets. [Certain that the papers state this] Sources: https://openaccess.thecvf.com/content/ICCV2023/papers/Chiquier_Muscles_in_Action_ICCV_2023_paper.pdf , https://arxiv.org/html/2605.14772 , https://arxiv.org/pdf/2609.18336
- Products: one press item describes "BioCoach", a **prototype** said to analyse muscle activation patterns from ordinary video. No accuracy figures or EMG validation found. [Guessing as to its real capability] Source: https://www.webpronews.com/biocoach-ai-reads-your-muscles-from-video-to-stop-beginner-injuries-before-they-start/
- Shipping apps found use muscle maps for **volume distribution or fatigue / recovery over time** (e.g. FormLens "muscle distribution", MuscleMap Fitness "muscle fatigue and recovery" map), not live per-muscle activation from the camera. [Likely] Sources: https://apps.apple.com/app/id6756815264 , https://apps.apple.com/app/id6782176731
- A shipping consumer app that shows real-time per-muscle activation from a phone camera, and how it caveats it: **not found.**

### 4.4 Honest naming

- Do not label anything "muscle activation" or "muscle tension" as if measured. Safer labels: "time under tension", "estimated joint load (model)", "muscles targeted by this exercise", "effort / fatigue trend (from bar speed)". [Likely - design and regulatory judgement; see section 6]

---

## 5. Rep counting, bar path, and velocity

### 5.1 Rep counting

- Rule-based: track a joint angle (or bar height), count when it crosses the midpoint of the range of motion, or count rising edges of a "distance from start pose" signal; range-of-motion parameters set per exercise. [Likely] Sources: https://www.rs-online.com/designspark/personal-ai-trainer-body-pose-estimation-and-repetition-counting-part-iii , https://amslaurea.unibo.it/39099/1/cridlig_nicolasivan_thesis.pdf
- Learned: pose-based transformer counters. A 2024 study combining BlazePose landmarks with five joint angles reported MAE about 0.211 and off-by-one accuracy about 0.599 on the RepCount benchmark; adding joint angles helped. This is a general-video benchmark, not gym footage, and viewpoint sensitivity is noted. [Certain that the paper reports this] Source: https://arxiv.org/abs/2308.08632
- Published accuracy of threshold state machines with hysteresis on gym video: **not found.** Specific hysteresis values: **not found.**
- Inference: for a known exercise selected by the user, a per-exercise state machine with two thresholds (hysteresis), a minimum phase duration, and a confidence gate is the conventional and most debuggable approach; the benchmark figures above suggest generic learned counters are not obviously better. [Likely]

### 5.2 Bar path and velocity

- Method: detect and track the plate (a large circle of known diameter) in a side view; use the known plate diameter as the pixel-to-metre scale; differentiate position for velocity. A weightlifting study used KLT tracking with plate-diameter calibration and concluded 2D tracking gives barbell position "with sufficient accuracy". [Certain that the study reports this] Source: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8797250/
- A single-smartphone, tripod, Smith-machine back-squat system produced "practically identical" range, velocity, force and power to the criterion with low bias. [Certain that the study reports this] Source: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7866505/
- Standard Olympic plate diameter (450 mm) as the calibration constant: not verified in this research; non-standard plates (smaller change plates, hex plates) break the assumption. [Guessing]

### 5.3 Validity of phone-camera velocity versus transducers

- 2024 PLOS ONE study (powerlifters; squat, bench, deadlift; reference Vicon; comparator RepOne linear transducer): "smartphone applications can be as valid as a linear transducer when assessing mean concentric barbell velocity", but app-dependent. Qwik VBT was consistently valid; Metric VBT and MyLift were not comparable to the transducer, except Metric in the bench press (RMSE 0.04 m/s). Metric and MyLift failed to detect 52 and 175 repetitions respectively. [Certain] Source: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11575817/
- Metric VBT versus Vicon across five devices (PeerJ): results not retrieved. Source: https://peerj.com/articles/17789
- My Jump Lab (on-device object recognition, iPhone 12 Pro) versus GymAware, bench press: r = 0.90 at 50% 1RM and 0.92 at 75% 1RM. [Certain that the study reports this] Source: https://shura.shu.ac.uk/32150/3/Thompson-TheValiditySmartphone%28AM%29.pdf
- A systematic review of commercial smartphone VBT apps: performance varied by app, exercise and load, and was lower than gold-standard devices; the review's bar for research-grade performance was ICC at least 0.997 and CV at most 3.5%. [Likely] Source: https://openrepository.aut.ac.nz/bitstreams/c29c52ac-01ca-46cf-a7b5-df6e6661f9f6/download
- A direct Metric-versus-GymAware bench-press study (Li, Tang and Feng, 2024) is referenced but its results were **not found.**
- Reading: mean concentric velocity from a side-on phone is achievable at "useful for training" quality and can approach a transducer, but missed reps and app-to-app variance are the real-world failure modes. Peak velocity and slow, grinding reps are harder. [Likely]

---

## 6. Regulatory and legal

Not legal advice. Every item here needs counsel review.

### 6.1 FDA: general wellness versus medical device

- FDA issued a **revised final** "General Wellness: Policy for Low Risk Devices" guidance on 6 January 2026, superseding the 2019 version, with a town hall on 11 February 2026. [Certain] Sources: https://www.fda.gov/medical-devices/medical-devices-news-and-events/town-hall-general-wellness-policy-low-risk-devices-final-guidance-02112026 , https://www.cov.com/en/news-and-insights/insights/2026/01/fda-issues-revised-guidance-on-general-wellness-products
- The two-factor test is unchanged: (i) intended only for general wellness use, and (ii) low risk to users. Two kinds of acceptable claim: pure wellness (weight management, fitness, sleep) and disease-referenced claims tied to healthy lifestyle. [Certain] Source: https://www.kslaw.com/insights/articles/fda-updates-general-wellness-and-clinical-decision-support-guidance-documents
- Low-risk examples include "devices that provide coaching, trends, or general guidance without analysis that could be considered diagnostic"; software programs and exercise equipment are named as example product types. [Likely - secondary summaries] Sources: https://www.kslaw.com/insights/articles/fda-updates-general-wellness-and-clinical-decision-support-guidance-documents , https://www.regdesk.co/blog/fda-guidance-summary-general-wellness-policy-for-low-risk-devices/
- The guidance looks at labelling, advertising, **user interface and functionality**, not only the store description, when deciding whether a product crosses the line. [Likely] Source: https://www.cov.com/en/news-and-insights/insights/2026/01/fda-issues-revised-guidance-on-general-wellness-products
- Whether the guidance text contains an example about injury prevention, exercise form, or musculoskeletal claims: **not found.** I could not read the guidance PDF (https://www.fda.gov/media/90652/download).
- Regulatory status of competitors' camera motion tracking (Hinge Health TrueMotion, Sword, Kaia): **not found.** The only clearance surfaced is Hinge's Enso, a nerve-stimulation wearable (Class II), which is unrelated to pose tracking. [Likely] Source: https://www.hingehealth.com/resources/articles/truemotion-turning-a-phone-camera-into-a-3d-motion-lab/

Inference for our claims [Likely]: a strength-training technique coach that makes fitness claims sits in general wellness. The risk comes from claims or features that diagnose, treat, mitigate or prevent a disease or condition, which plausibly includes "prevents injury", "detects injury risk", "rehab", "corrects [named condition]", or any pain-related guidance. A numeric "injury risk score" is a functionality-level risk even if the marketing is clean.

### 6.2 FTC

- Health Products Compliance Guidance (December 2022) applies to all health-related products including apps; health benefit and safety claims need "competent and reliable scientific evidence", generally randomised controlled human trials, and a disclaimer does not cure an unsubstantiated claim. [Certain] Sources: https://ftc.gov/system/files/ftc_gov/pdf/Health-Products-Compliance-Guidance.pdf , https://www.cooley.com/news/insight/2023/2023-03-02-ftc-revises-health-products-compliance-guidance
- Health Breach Notification Rule, amended April 2024, effective 29 July 2024, covers most health apps not covered by HIPAA, including fitness and wellness apps that track consumer information. Breach here includes unauthorised disclosure, not only hacking. [Certain] Sources: https://www.federalregister.gov/documents/2024/05/30/2024-10855/health-breach-notification-rule , https://www.ftc.gov/healthbreachnotificationrule
- Implication [Likely]: "reduces injury risk" and "improves safety" are health / safety claims that would need trial evidence we do not have. Accuracy claims ("accurate to X degrees") need our own validation data.

### 6.3 Apple App Store Review Guidelines

Current guidelines PDF surfaced is dated November 2025; later revisions not checked. [Likely]

- 1.4.1: medical apps that could provide inaccurate data get greater scrutiny; apps "must clearly disclose data and methodology to support accuracy claims relating to health measurements", and if accuracy or methodology cannot be validated the app is rejected; apps should remind users to check with a doctor. Developers report wellness and AI apps being flagged under 1.4.1 despite positioning as wellness-only. [Likely] Sources: https://developer.apple.com/app-store/review/guidelines/ , https://developer.apple.com/forums/thread/807508 , https://developer.apple.com/forums/thread/772732
- 1.1.6: "false information and features, including inaccurate device data" is grounds for rejection, and "for entertainment purposes" does not cure it. This is directly relevant to a "muscle activation" display that is not measured. [Likely] Source: https://developer.apple.com/app-store/review/guidelines/
- 5.1.3(i): apps may not use or disclose to third parties data gathered in the health, fitness and medical research context (including HealthKit, Motion and Fitness) for advertising, marketing or use-based data mining. 5.1.3(ii): apps may not store personal health information in iCloud; whether this covers a developer's own CloudKit container is an open developer question with no official answer found. [Likely] Sources: https://developer.apple.com/forums/thread/838022 , https://developer.apple.com/forums/thread/844150 , https://ptkd.com/journal/app-store-health-medical-data-rules-5-1-3
- HealthKit: apps must comply with 5.1.3; the exact clause on not writing false or inaccurate data into HealthKit was **not confirmed** in this research. [unverified] Source: https://developer.apple.com/healthkit
- Camera purpose strings, App Privacy "nutrition label" requirements, and age-rating / Kids Category rules: **not researched in detail.**

### 6.4 Biometric and health privacy law

**Illinois BIPA**

- "Biometric identifier" is an enumerated list: retina or iris scan, fingerprint, voiceprint, or scan of hand or face geometry. Body skeleton / gait is not on that list. [Likely - list as quoted in case summaries]
- At least one federal court has held that to qualify, the data must be capable of identifying an individual. Another has held BIPA extends to information derived from photographs where it falls within the definition (face templates). [Certain that these rulings exist] Sources: https://www.insideprivacy.com/privacy-and-data-security/illinois-federal-court-dismisses-bipa-suit-against-x-holding-biometric-identifiers-must-identify-individuals/ , https://natlawreview.com/article/breaking-federal-judge-illinois-affirms-bipa-extends-to-information-derived
- A BIPA ruling on body-pose or skeletal tracking: **not found.**
- Exposure [Likely]: body keypoints alone are probably outside BIPA; the exposure is **face and hand geometry**. Vision's body request can return hand joints, MediaPipe returns face landmarks, RTMW returns 68 face and 42 hand points. If we extract, store or transmit face or hand landmarks, or build any per-person template to re-identify a user, BIPA becomes a live risk with statutory damages.

**Washington My Health My Data Act (RCW 19.373)**

- "Consumer health data" is personal information linked or reasonably linkable to a consumer that identifies their past, present or future physical or mental health status; listed examples include bodily functions, vital signs, measurements, and **biometric data**. Commentators say fitness trackers and wellness apps clearly process it. [Certain] Sources: https://hklaw.com/en/insights/publications/2023/05/washington-state-imposes-far-reaching-privacy-obligations , https://iapp.org/resources/article/washington-my-health-my-data-act-overview
- Biometric data covers data generated from measuring or technologically processing physiological, biological or behavioural characteristics, including imagery and "gait patterns or rhythms that contain identifying information". Unlike Washington's older biometric law, it does not exclude video. [Likely - law-firm summaries; verbatim statute not read] Sources: https://www.bclplaw.com/en-US/events-insights-news/washington-my-health-data-act-faqs-processing-biometric-data.html , https://www.goodwinlaw.com/en/insights/blogs/2023/05/washingtons-biometric-data-regime-advances-privacy-regulation
- Private right of action through the state Consumer Protection Act; first lawsuit filed 10 February 2025 (against Amazon). No revenue or user-count threshold was found in the summaries, i.e. it can reach small companies. [Likely] Sources: https://www.orrick.com/fr-FR/Insights/2025/02/First-Lawsuit-Filed-Under-Washingtons-My-Health-My-Data-Act , https://www.dwt.com/gcp/state-privacy-laws-tracker/broad-state-privacy-law-tracker/washington
- Implication [Likely]: assume workout video, pose data and derived metrics are consumer health data. That means a separate consumer-health-data privacy policy, opt-in consent for collection beyond what is necessary, separate consent for sharing, a signed authorisation for sale, and deletion rights. Specific obligations were not verified against the statute here.

**GDPR / UK GDPR**

- Biometric data is special-category under Article 9 only when processed "for the purpose of uniquely identifying a natural person"; images are biometric data only when processed by specific technical means allowing unique identification. [Certain] Sources: https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/lawful-basis/special-category-data/what-is-special-category-data , https://www.thomashelbing.com/en/wissen/dsgvo-hub/begriffe-und-definitionen/1.2.14-biometrische-daten
- "Data concerning health" is a separate Article 9 category and applies regardless of source, including a fitness app. [Likely] Source: https://www.thomashelbing.com/en/wissen/dsgvo-hub/begriffe-und-definitionen/1.2.15-gesundheitsdaten
- EDPB or national-authority guidance specific to pose or exercise video: **not found.**
- Implication [Likely]: pose tracking for feedback is probably not Article 9 biometric processing, but injury notes, pain reports, body measurements, and possibly movement-quality scores could be health data, which needs explicit consent or another Article 9(2) condition. Video of an identifiable person is personal data in any case.

**California CCPA / CPRA**

- Updated regulations took effect 1 January 2026. Sensitive personal information includes biometric information used to identify a person and health information; personal information of consumers under 16 is treated as sensitive where the business has actual knowledge; risk assessments are required before processing sensitive personal information. [Likely] Sources: https://www.lw.com/en/insights/2025/10/navigating-new-obligations-under-the-ccpa-updated-regulations , https://cppa.ca.gov/pdf/things_to_know_before_2026_updates.pdf , https://www.foley.com/insights/publications/2026/03/2026-privacy-landscape-what-to-watch-for-and-how-to-build-a-resilient-data-privacy-compliance-program/
- Applicability thresholds: 100,000 consumers or 50% of revenue from selling / sharing data were confirmed; the current revenue threshold figure was **not found.** A pre-revenue startup may be below thresholds, but should not design on that assumption. [Likely]

**Minors**

- Amended COPPA Rule: published 22 April 2025, effective 23 June 2025, compliance deadline 22 April 2026 (already passed). Personal information now expressly includes biometric identifiers, with **gait patterns** and faceprints listed. [Likely - secondary sources; rule text at 90 FR 16970 not read] Sources: https://www.finnegan.com/en/insights/articles/the-ftcs-updated-coppa-rule-redefining-childrens-digital-privacy-protection.html , https://privacylawmap.com/blog/coppa-rule-amendments-april-2026-compliance-checklist
- Implication [Likely]: video of under-13s exercising would squarely trigger verifiable parental consent. Under-16 data is sensitive in California. Strength training with under-18s also raises a safety-claims question.

**Bystanders** [Guessing - not researched]: a tripod camera in a commercial gym captures other members. Gym rules and two-party recording norms vary. On-device processing with no stored video is the main mitigation.

### 6.5 Claims wording

| Safer | Risky |
|---|---|
| "Technique feedback", "form cues", "coaching tips" | "Prevents injury", "reduces injury risk", "injury-proof your lifting" |
| "Tracks reps, tempo, range of motion and bar speed" | "Diagnoses", "detects imbalances / dysfunction", "screens for" |
| "Time under tension" | "Muscle activation", "muscle tension" shown as a measurement |
| "Estimated joint load (model-based, approximate)" | "Measures the force on your spine / knees" |
| "Muscles this exercise targets" | "Shows which muscles are firing" |
| "Fatigue trend based on bar speed" | "Tells you when you are about to get hurt" |
| "Consistent with common coaching guidelines" | "Safe form", "clinically accurate", "physio-grade", "medical-grade" |
| "For general fitness. Not medical advice." | "Rehab", "recovery from [condition]", "pain relief", "corrects posture problems" |
| Accuracy stated with method and limits, from our own validation | Any accuracy number without disclosed methodology |

Confidence: [Likely] - this table is my synthesis of sections 6.1 to 6.3, not quoted from any regulator.

The founder brief says "best form and **safety**" and "shows **tension**". Both words map onto the risky column as literal product claims. The product can still serve those goals; the wording and the on-screen labels need to change.

---

## 7. Ergonomics and human factors of the setup

### 7.1 Camera placement: what competitors tell users

| App | Guidance | Source |
|---|---|---|
| RepScope | "Side on, 2-3 m away, hip height" | https://repscope.app/en/ |
| Motion Coach | Mid-torso or hip height, about 1.0-1.2 m off the floor; 2.0-2.5 m away; 90-degree side profile or 45-degree front three-quarter for squat and deadlift | https://motion-coach.com/guides/camera-setup-ai-tracking-guide |
| SportsReflector | Lateral view at hip height, 8-10 ft to the side for squats; lateral at hip height for deadlifts | https://sportsreflector.com/blog/self-coached-gym-training-ai-form-checker |
| CueForm | Hip level, about 8-12 ft; 45-degree rear oblique for squat, 45-degree front oblique for deadlift; front or rear view for knee tracking | https://cueform.ai/posts/how-to-record-your-lifts-for-better-form-analysis |
| FormLens | Per-lift angle shown in app: squat and overhead press from the front, bench from the foot of the bench, deadlift (and running) from the side | https://formlensapp.com/ |
| HyperBody | Hip height, roughly perpendicular to the movement for squat, deadlift and presses | https://hyperbody.fit/blog/how-ai-form-check-works |

Confidence: [Likely] - vendor guidance, not validated. Guidance for Tempo, Onyx, Kemtai and Metric VBT: **not found.**

Consensus: camera at hip height (about 1.0-1.2 m), about 2-3.5 m away, side-on by default. Disagreement: side versus 45-degree oblique versus front for squats. The research in section 2 favours a true sagittal (90-degree) view for angle accuracy and warns that oblique views distort 2D angles.

Research-based placement recommendations per exercise type: **not found** as a published standard. Proposed starting points for our own testing [Guessing]:

- Squat, deadlift, hip hinge, row, overhead press: side-on, hip height, whole body and full bar travel in frame.
- Knee-tracking and symmetry checks: separate front-on set.
- Bench press: unresolved. Side view at bench height is blocked by plates and rack uprights; foot-of-bench view shows bar path width but not depth. Expect the worst tracking of the main lifts.
- Floor exercises: low camera at the height of the body, side-on. Unvalidated.

### 7.2 Space and environment constraints

- 2-3.5 m of clear lateral space beside a rack is often unavailable in a commercial gym; other people will walk through frame. Evidence: **not found**; this is an operational observation. [Guessing]
- Only one tracked person is supported by Vision 3D; multi-person 2D models may lock onto a bystander. A "lock onto the user" step is needed. [Likely]

### 7.3 Hands-free interaction

Evidence found:

- Field study (22 participants, phone app plus smart speaker): hands-free voice complemented the app for data capture especially when hands were occupied (push-ups); but when visuals were available, participants rarely asked the voice assistant about their data. [Certain that the study reports this] Source: https://dl.acm.org/doi/fullHtml/10.1145/3313831.3376616
- A thesis on smartphone-sensor exercise feedback found the visual modality was preferred over auditory and haptic, with no effect of feedback type on performance. [Likely] Source: https://www.ai.rug.nl/~mwiering/Thesis_nino_van_hooff.pdf
- A voice-first prototype (N=20) used voice input by default with automatic fallback to touch when no confident speech was detected within a timeout. [Certain that the paper describes this] Source: https://arxiv.org/pdf/2604.20302

Evidence **not found**: speech-recognition performance in gym noise; touchscreen failure with sweaty or chalked hands; comparison of real-time feedback modalities for barbell training specifically.

Design inferences [Guessing unless marked]:

- With the screen 2-3 m away and the lifter often side-on to the camera, the screen is frequently out of view during the rep. Under load, looking at a screen changes head and neck position. In-set feedback should therefore be audio-first and sparse; detailed visual feedback belongs between sets.
- Many gym users wear headphones; audio cues should route to them and duck music rather than rely on the phone speaker.
- Speaking commands while braced under a bar is impractical; use automatic set start / stop from movement detection, with a body gesture or voice as a secondary trigger, and large touch targets for use between sets.
- ARKit body tracking and the better rear camera both mean the screen faces away from the lifter, which further favours audio.

### 7.4 Glanceability at distance

- Visual angle (small-angle approximation): degrees = 57.3 x size / distance. [Certain] Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC3428264
- Legibility guidance: character height subtending 20-22 arcminutes assures legibility; 16-18 may be acceptable depending on contrast. FAA rule of thumb: character height of 1/200 of viewing distance. [Likely - handbook source] Source: https://www.taylorfrancis.com/books/e/9781315098128/chapters/10.1201/b22361-52
- ISO 9241 figure: **not found.**
- Calculation (mine, from the above): at 3 m, 20 arcminutes is about 17.5 mm character height; 1/200 rule gives 15 mm. At 2 m, about 11.6 mm and 10 mm. On a phone screen roughly 70 mm wide, that allows about two or three large digits and no sentences. [Likely - arithmetic on cited guidance]
- Implication: at working distance the phone can show one number (rep count) and one colour state. Nothing else is readable.

---

## 8. Design implications

### 8.1 Recommended pose stack (MVP)

1. **Primary: Apple Vision 2D body pose**, on-device, real time. Reasons: no licence cost or ambiguity, works with front or rear camera and on recorded video, lowest reported latency, lowest integration effort. Weaknesses to design around: no published accuracy, no foot landmarks, 2D only. [Likely]
2. **Plate / bar tracking as a separate signal** in side view for bar path and velocity, scaled by plate diameter. This is the best-validated quantitative output a phone can give (section 5). [Likely]
3. **Evaluate, do not assume: MediaPipe Pose Landmarker (Full / Heavy)** as an alternative or second opinion, because it has 33 landmarks including feet and published model cards. Gate on (a) written confirmation of model licence terms and (b) thermal behaviour over a 60-minute session. [Likely]
4. **Abstraction layer**: keep the pose provider behind a common keypoint interface so the model can be swapped after our own benchmark. [Likely - engineering judgement]
5. **Do not use for MVP**: ARKit body tracking as the core (rear camera only, repeated OS-update regressions, range of motion under-tracked); Ultralytics YOLO-pose (AGPL / paid licence); Vision 3D as a source of truth (single person, scale unreliable without depth, no validation found). Vision 3D and ARKit can be explored later as optional depth cues. [Likely]
6. **Later option**: RTMPose / RTMW via Core ML (Apache 2.0) if our benchmark shows the first-party models are inadequate. [Guessing]

### 8.2 Hard constraints

1. **Single camera cannot deliver trustworthy absolute joint angles to a few degrees.** Fault rules must be built on large-amplitude, in-plane, relative or timing-based measures. [Likely]
2. **No spine-rounding / butt-wink detection claim.** The skeletons do not carry the information. [Likely]
3. **Knee valgus and asymmetry need a front view and should be surfaced only when gross, with stated uncertainty.** [Likely]
4. **Each fault check is bound to a required camera view.** The app must know (or detect) the view and suppress checks the view cannot support. [Likely]
5. **Confidence gating is mandatory.** The one study that reported ungated single-phone squat tracking saw RMSE above 25 deg. Drop low-confidence frames; say "could not see clearly" rather than guess. [Likely]
6. **"Muscle tension" cannot be a measured value.** Ship time under tension, tempo, velocity loss, and "muscles targeted"; any joint-load figure is labelled as a model estimate. A measured-looking muscle heatmap risks App Review 1.1.6 and FTC substantiation. [Likely]
7. **No injury-prevention, safety, rehab, diagnostic, or accuracy claims without evidence.** Position as fitness technique coaching under FDA general wellness. Avoid any numeric injury-risk score. [Likely]
8. **Process video on-device; do not store or upload video or keypoints by default.** Treat everything as consumer health data (Washington MHMDA has a private right of action and no small-business threshold found). [Likely]
9. **Do not extract or retain face or hand landmarks, and do not build per-user body templates for identification.** This keeps BIPA and GDPR Article 9 biometric exposure low. If "recognise the user among bystanders" is needed, do it per session, in memory, not as a stored template. [Likely]
10. **Adults only at launch** (age gate, 18+, or at minimum 16+ with counsel sign-off). COPPA now lists gait patterns as biometric identifiers. [Likely]
11. **HealthKit data, if used, never goes to advertising or analytics-for-marketing; no personal health information in iCloud until 5.1.3(ii) scope is clarified.** [Likely]
12. **At 2-3 m the screen shows one number and one colour.** In-set feedback is audio-first; rich review happens between sets and after the session. [Likely]
13. **Setup must be guided and verified** (distance, height, angle, full body and bar in frame, user locked) before a set counts. Placement is the single largest controllable accuracy factor. [Likely]
14. **Thermal and battery budget for a 60-90 minute session is unproven** and must be tested on the oldest supported device before committing to a model and frame rate. [Guessing]

### 8.3 Multi-angle strategy

- MVP: one phone, prescribed angle per exercise, with an optional second set from a second angle to unlock view-specific checks. Findings are merged at report level, not fused into 3D. [Likely]
- Post-MVP: opt-in two-phone "assessment" mode with checkerboard-style calibration and post-hoc sync, processed after the set, modelled on OpenCap. Do not promise real-time two-phone 3D. [Likely]
- Watch OpenCap Monocular: if its preprint results hold up under peer review, single-phone 3D kinematics via heavier post-set processing becomes a credible alternative to a second phone. Licence terms need checking. [Guessing]

### 8.4 Validation we must do ourselves (nothing published covers it)

1. Apple Vision 2D versus a reference (marker mocap, or at minimum OpenCap two-phone) on loaded squat, deadlift, bench, overhead press, row. Report per-joint angle error by view.
2. Effect of plates, rack uprights, loose clothing, low light, floor positions, and bystanders on keypoint confidence and error.
3. Rep-count accuracy (missed and double counts) per exercise, including grinding reps and paused reps.
4. Bar velocity versus a linear transducer, by exercise and load, including missed-rep rate.
5. Sustained frame rate, device temperature and battery over 60-90 minutes on the oldest supported iPhone.
6. Speech recognition and audio-cue intelligibility in real gym noise, with and without headphones.
7. Setup time and setup error rate with first-time users in a real gym.

### 8.5 Top risks

| Risk | Why it matters | Mitigation |
|---|---|---|
| Accuracy does not support the feedback users expect (back rounding, knee cave) | Core promise of the product | Scope feedback to what is measurable; honest "not assessed" states |
| Claims drift into medical-device or unsubstantiated-health territory | FDA, FTC, App Review rejection | Claims table in 6.5; counsel review; no injury-risk score |
| Privacy law treats pose and video as health / biometric data | Private rights of action (WA, IL) | On-device, no face / hand landmarks, explicit consent, adults only |
| Setup friction in a crowded gym | Abandonment before first value | Guided placement, fast re-setup, home-gym users as first segment |
| Dependence on an OS model Apple can change or break | ARKit body tracking has regressed twice across OS releases | Provider abstraction, regression test clips per OS beta |
| Model licence surprise | AGPL contamination or unclear model-bundle terms | Stay on first-party or Apache 2.0 with written confirmation |

---

## 9. Could not verify (re-check against primary sources)

Blocked in this session: `developer.apple.com` and `ai.google.dev` were outside the network allowlist, so no primary documentation page was read in full. These need allowing, or manual checking.

1. Whether WWDC 2025 or WWDC 2026 changed Vision body pose or ARKit body tracking at all (nothing found; absence not proven).
2. Exact Vision 2D joint list and whether any foot points exist; exact current revision behaviour for hands.
3. ARKit skeleton joint count (the commonly cited 91) and whether iOS 27 body tracking is healthy on LiDAR devices.
4. Vision 3D frame rate, and whether LiDAR depth is used automatically in a live capture session.
5. Real frame rates of every option on current iPhones. All speed figures above are from blogs.
6. MediaPipe Pose Landmarker model-bundle licence for commercial use.
7. Ultralytics Enterprise Licence pricing.
8. Any peer-reviewed validation of Apple Vision or ARKit on loaded barbell lifts.
9. Numeric results of the OpenCap loaded-squat thesis and of the Metric-versus-Vicon and Metric-versus-GymAware studies.
10. How OpenCap synchronises phones, and OpenCap / OpenCap Monocular licence terms for commercial use.
11. MultipeerConnectivity latency and clock-sync accuracy; iPhone-to-iPhone Continuity Camera (assumed unsupported).
12. Verbatim FDA 2026 general wellness guidance text, especially any injury or exercise-form example.
13. Regulatory status of Hinge / Sword / Kaia camera tracking.
14. Verbatim App Review Guidelines 1.4.1, 5.1.3 and HealthKit clauses as of December 2026 (latest PDF seen is dated November 2025).
15. Verbatim RCW 19.373.010 definitions and the Act's specific consent mechanics; verbatim amended COPPA Rule definition of biometric identifiers.
16. Current CCPA revenue threshold; Texas CUBI and other state biometric laws (not researched); bystander-recording law (not researched).
17. Any shipping consumer app presenting real-time muscle activation from a phone camera, and its caveats.
18. Evidence on gym-noise speech recognition, sweaty-hand touch failure, loose clothing, low light, plate occlusion, and floor exercises (none found).
19. ISO 9241 legibility figure.
