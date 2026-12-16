# 01 — Consumer phone-camera exercise apps: competitive scan (raw notes)

- **Research date:** 2026-12-16
- **Segment:** consumer apps that use a smartphone camera + computer vision for exercise form feedback, rep counting, bar path or velocity. A few non-camera or hardware-bound products are included as benchmarks because the brief named them.
- **Status of this file:** raw notes. Not synthesised. Feeds `research/synthesis/` and `research/flows/`.

## How to read this file (method and limits)

1. **All facts were gathered through web search on 2026-12-16.** Direct page fetches were not possible in this session: `apps.apple.com` and `itunes.apple.com` are outside the session's allowed network domains. Every App Store number below therefore comes from a search-engine summary of the listing or from a third-party tracker, not from me opening the listing. **Before any number here is used in a deck or a pricing decision, re-check it on the live App Store listing.**
2. **Tags.**
   - **VERIFIED** = the claim was surfaced on 2026-12-16 from a primary or current source (vendor site, App Store listing, official newsroom, peer-reviewed paper, named trade press). "Verified" here means "a current primary source said it", not "I opened the page" (see point 1) and not "independently tested".
   - **UNVERIFIED** = from my own background knowledge, from a stale source (2020-2022 press), from a single low-quality aggregator, or inferred. Treat as a lead to check.
   - **CONFLICT** = current sources disagree; all values are listed.
3. **"not found"** means I searched and did not find it. It does not mean it does not exist.
4. **Reddit.** No Reddit thread could be retrieved (search returned only store listings and SEO blogs for every Reddit-targeted query). All "user complaint" material below is from App Store review snippets, review aggregators, or named press reviews. This is a real gap; see the last section.
5. **User flows** are reconstructed from listing copy and reviews so a flowchart can be drawn. Steps marked *(inferred)* were not explicitly described by a source.
6. Vendor accuracy claims are reported as vendor claims. Nothing here was tested hands-on.

## Product index

| # | Product | Camera CV? | Status (2026-12-16) | Closeness to our concept |
|---|---------|-----------|---------------------|--------------------------|
| 1 | Metric Lift (formerly Metric VBT) | Yes, bar tracking | Active | High (velocity, bar path, tripod, barbell) |
| 2 | WL Analysis | Yes, bar tracking | Active | High (bar path, velocity) |
| 3 | Iron Path | Yes, bar tracing | Legacy, availability unclear | Medium |
| 4 | BarSense | Yes, bar tracking | Dead | Historical |
| 5 | Flex AI | Yes, pose | Active | High (real-time barbell form feedback) |
| 6 | Gymscore | Yes, video upload | Active | High (form scoring) |
| 7 | CueForm | Yes, video upload | Active | High (SBD form checks + bar path) |
| 8 | FormCheck AI / PureStrength | Yes, video upload | Active, tiny | Medium |
| 9 | 2025-2026 newcomer cluster (Form Coach, RepSquad, Form Fix, FormLens, Masiso, SportsReflector, others) | Yes | Active, mostly tiny | High as a group |
| 10 | Ray | Yes, rep counting | Active | Medium (voice coach first, camera second) |
| 11 | Kemtai | Yes, pose | Pivoted to B2B physio/MSK | Medium (tech), low (market) |
| 12 | Onyx | Yes, pose | Acquired 2021, original app delisted | Historical |
| 13 | Agit | Yes, pose | Active, tiny | Low-medium (bodyweight HIIT) |
| 14 | Zenia | Yes, pose (yoga) | Appears dormant | Low |
| 15 | Zing Coach | Yes, partial | Active | Low-medium |
| 16 | Tempo | Yes, depth camera + hardware | Active, repositioned to virtual personal training | Medium |
| 17 | Peloton IQ | Yes, but on Peloton hardware only | Active | Medium (feature set), low (phone) |
| 18 | Apple (Health movement assessments, Workout Buddy, Fitness+) | Yes, as of iOS 27.3 | Active, launched this week | **Strategic threat** |
| 19 | Uplift Capture | Yes, multi-iPhone 3D | Active, B2B | High (multi-camera tech), low (market) |
| 20 | OpenCap / OpenCap Monocular | Yes, 3D biomechanics | Active, free research tool | High (tech reference) |
| 21 | Motra (formerly Train Fitness) | No, Apple Watch IMU | Acquired by WHOOP, app retiring 2027-03-31 | Benchmark (auto rep logging) |
| 22 | Freeletics | No | Active | Benchmark only |
| 23 | Fitbod | No | Active | Benchmark only (programming, pricing) |
| 24 | LiftingCast | No | Out of scope | None |

---

## 1. Metric Lift (formerly Metric VBT)

**Data tag: VERIFIED** for features, pricing and validation studies (vendor site, App Store listing snippet, peer-reviewed studies). Rating count UNVERIFIED (not found).

### What it is
- Phone-camera velocity-based-training (VBT) app: tracks the barbell with the camera to give bar speed, bar path, and technique metrics with no sensor. Renamed from "Metric VBT" to "Metric Lift"; some storefronts list it as "Metric - Barbell Tracker" or "Metric - Strength Training". [metric.coach/lift](https://metric.coach/lift), [App Store](https://apps.apple.com/us/app/metric-vbt-gym-workout-tracker/id1595510857)
- Target user: barbell lifters, powerlifters, strength coaches who want VBT without a GymAware-class tether.
- Platforms: iOS confirmed. Android: not found.
- Launch year: not found (App Store ID range suggests late 2021; UNVERIFIED inference).
- Status: active. Latest release notes extend audio feedback to power metrics.
- Company size / funding: not found.

### How it works technically
- On-device processing. Vendor describes plate-recognition calibration and 1080p capture at 60 fps, "all of it processed on-device". [metric.coach/lift](https://metric.coach/lift)
- Tracks the **plate/bar**, not the skeleton (2D object tracking in the image plane, scaled by known plate diameter).
- Single camera, side-on. The listing tells users to position the phone to capture the lift from the side.
- Both real-time (audio during the set) and post-set (video playback with bar path).
- Exercises: barbell lifts. Exact list not found.
- Tripod / placement: "stand the phone up and point it at the bar". Depth of placement guidance not found.

### Features
| Feature | Present? | Notes |
|---|---|---|
| Rep counting | Yes | Independent study: detected >95% of reps; an earlier version missed 52 of 500+ reps, mostly deadlifts, and logged "ghost" reps |
| Form scoring | No (metrics, not a score) | |
| Real-time cues | Yes, audio | Spoken velocity readout, chime/buzzer when a rep hits or misses a velocity target. Pro feature |
| Bar path | Yes | In free tier per third-party guide |
| Velocity | Yes | Core feature |
| Tempo / time under tension | not found | |
| Programs | Workout planner / builder | Builder is Pro |
| Coach review | not found | |
| Social | not found | |
| Other | 1RM / e1RM estimation, exports | |

### Business model
- Freemium B2C subscription.
- App Store listing (US): **Pro Monthly $10.99; Pro Annual $62.99**; legacy monthly SKU $12.99. [App Store](https://apps.apple.com/us/app/metric-vbt-gym-workout-tracker/id1595510857)
- CONFLICT: a third-party guide says annual is $64.99; another guide says "~$15/mo". [vbtcoach.com](https://vbtcoach.com/metric-app), [fitbudd.com](https://www.fitbudd.com/post/barbell-velocity-tracker-101-tools-tech-best-apps)
- Free tier (per third-party guide whose author discloses a link to Metric): unlimited sets, video playback, bar path, planner, 1RM estimation. Paid adds workout builder, e1RM, audio feedback, exports.
- Trial terms: not found.

### User flow
1. Download, create account *(inferred)*.
2. Stand the phone up side-on to the bar; app calibrates on the plate.
3. Record the set.
4. During the set (Pro): spoken velocity per rep, chime/buzzer vs target.
5. After the set: velocity per rep, bar path overlay on video, technique analysis.
6. Log to workout; 1RM estimate updates.
7. Retention loop: velocity trend and e1RM over time; velocity targets for the next session.

### Strengths
- Closest thing to an evidence base in this segment: appears in peer-reviewed validity studies. A 2024 head-to-head against a GymAware tether found Metric the most accurate of three apps (r = 0.937). [metric.coach summary of Li, Tang & Feng](https://metric.coach/articles/concurrent-validity-of-novel-smartphone-based-apps-monitoring-barbell-velocity-in-powerlifting-exercises)
- A 2026 systematic review found Metric one of only two apps (with My Jump Lab) showing both acceptable validity and acceptable reliability. [Puppyn & Brughelli 2026](https://journals.sagepub.com/doi/10.1177/17479541261447622)
- On-device, no hardware, generous free tier.

### Weaknesses and complaints
- Independent Vicon comparison: >95% rep detection but "poor to moderate agreement" for mean velocity, with limits of agreement the authors judged too wide for practical use. [PMC11283170](https://pmc.ncbi.nlm.nih.gov/articles/PMC11283170/)
- App Store review themes (paraphrased from listing snippet): analysis is inconsistent and data cannot be fully trusted; app "couldn't recognize reps" so the reviewer did not buy Pro; bar path sometimes fails to detect the bar. The listing's own review summary describes quality as mixed.
- Vendor's 2026 internal test (CCC 0.982 vs GymAware over 95 reps; "100% rep detection across every camera angle and lighting condition tested") is self-reported. [metric.coach/validation-reliability](https://www.metric.coach/validation-reliability)
- No body pose, so no joint-level form or safety feedback.

### Rating
- App Store rating and count: not found.

---

## 2. WL Analysis

**Data tag: VERIFIED** for existence, pricing and review themes (store listing snippets, paywall library, 2026 buyer's guide). Rating count CONFLICT.

### What it is
- Bar path tracker and video analysis tool for Olympic weightlifting and barbell lifts, by solo developer Karol Smolak. iOS, Android, Mac, Amazon Appstore. [App Store](https://apps.apple.com/kw/app/wl-analysis-bar-path-tracker/id1560578588), [Amazon](https://www.amazon.com/WL-Analysis-Pro-barbell-tracker/dp/B08VCTZS8X)
- Target user: weightlifters and coaches.
- Launch year: not found (App Store IDs suggest 2020-2021; UNVERIFIED inference).
- Status: active.
- Company: appears to be a single developer. Funding: not found.

### How it works technically
- Tracks the barbell/plate in recorded video; outputs bar path and velocity metrics. On-device vs cloud: not found (UNVERIFIED: believed on-device).
- 2D, single camera, post-set analysis of recorded or imported video.
- Placement guidance: not found.

### Features
| Feature | Present? |
|---|---|
| Rep counting | not found |
| Form scoring | No |
| Real-time cues | No (post-set) |
| Bar path | Yes |
| Velocity | Yes |
| Tempo / TUT | not found |
| Programs / coach review / social | not found |

### Business model
- Free with limits, then a **one-time $8.99 "Extra features" unlock** (not a subscription). [Adapty paywall library](https://adapty.io/paywall-library/wl-analysis/), [vbtcoach.com buyer's guide](https://vbtcoach.com/blog/velocity-based-training-devices-buyers-guide)
- Mac version listed separately at $7.99.

### User flow
1. Record or import a lift video.
2. Mark/confirm the plate *(inferred)*.
3. App draws bar path and computes velocity.
4. Review, export or share the annotated video.
5. Retention loop: weak. It is a utility; there is no program or history-driven loop that I could find.

### Strengths
- One-time price. Users praise precise bar path tracking and velocity metrics. Included among apps with "acceptable validity" in the 2026 systematic review (not among those with acceptable reliability). [Puppyn & Brughelli 2026](https://journals.sagepub.com/doi/10.1177/17479541261447622)

### Weaknesses and complaints
- Reception described as polarised; common complaint is video playback and processing failures after recent updates. A Google Play review reports videos getting lost and a black video screen with no export. [marlvel.ai](https://marlvel.ai/apps/wl-analysis)
- No pose, no feedback, no coaching layer.

### Rating
- CONFLICT: 4.2 from 46 reviews ([Adapty](https://adapty.io/paywall-library/wl-analysis/)) vs 4.3 from 1.2K reviews ([marlvel.ai](https://marlvel.ai/apps/wl-analysis)). Likely different stores or dates.

---

## 3. Iron Path

**Data tag: UNVERIFIED** overall (legacy app; sources are old or aggregators).

### What it is
- Early iOS barbell video-tracing app by William Bishop. Draws the bar path over video. [All Things Gym](https://www.allthingsgym.com/iron-path-bar-path-tracking-app-for-iphone-ipad/), [theironpath.com](http://www.theironpath.com/)
- Launch year: not found (UNVERIFIED: roughly 2015 from App Store ID range).
- Status: legacy. A 2026 guide advises checking the store for availability. Do not confuse with "IronPath" (App Store id6794654040), an unrelated workout logger.
- Company / funding: single developer; funding not found.

### How it works technically
- Post-set, 2D, single camera, bar tracing on recorded video. On-device vs cloud: not found.

### Features
- Bar path: yes. Analysis charts: in-app purchase. Rep counting, velocity, form scoring, real-time cues, programs, coach review, social: not found.

### Business model
- Free with in-app purchases: Iron Path Pro, Analysis Charts, Unlimited Videos. A separate "Iron Path Pro" is listed at $3.99 by a 2026 aggregator. [appfelstrudel](https://appfelstrudel.com/a/982108354/alternative-to-iron-path-pro.html)

### User flow
1. Record or import video. 2. Tap the plate to seed tracking *(inferred)*. 3. View bar path overlay. 4. Share/export. Retention loop: none found.

### Strengths / weaknesses
- Proved demand for bar path a decade ago. Now legacy; no evidence of active development. Complaints: not found.

### Rating
- not found.

---

## 4. BarSense

**Data tag: VERIFIED (dead)**.

- Bar path / velocity tracking app (Android-first "BarSense Weight Lifting Log").
- **Status: discontinued.** Last update 2018-08-14; removed from Google Play 2024-02-27. [AppBrain](https://www.appbrain.com/app/barsense-weight-lifting-log/com.barsense.main). Tracxn lists the company as no longer active. [Tracxn](https://tracxn.com/d/companies/barsense/__kGXlXAR37TTam7feh8O0b_zPYBtO0VfUU1Wf7S0Odpk)
- Why it died: not found. UNVERIFIED reading: abandoned side project that was never updated for newer OS versions; the niche moved to Metric and WL Analysis.
- Note: the Y Combinator company called "BarSense" is an unrelated kids' smartphone startup.
- All other fields (pricing, rating, flow): not found.

---

## 5. Flex AI (Flex AI Workout Trainer & Log)

**Data tag: VERIFIED** for feature claims (vendor site, App Store snippet). Pricing and rating: **CONFLICT**.

### What it is
- Workout logger and AI trainer ("Lex") with camera-based real-time form feedback on barbell lifts, added in "Flex 3.0". [App Store](https://apps.apple.com/us/app/-/id1446354547), [flexfitnessapp.com/feedback](https://flexfitnessapp.com/feedback/)
- Target user: general gym-goers who already log workouts.
- Platforms: iOS confirmed. Android: not found.
- Launch year: logger app predates the camera feature (App Store ID suggests about 2018-2019; UNVERIFIED). Camera feature date: not found.
- Status: active.
- Company: vendor blog claims "nearly 1 million users worldwide". Funding: not found. [flexfitnessapp.com blog](https://flexfitnessapp.com/blog/the-journey-behind-the-innovation/)

### How it works technically
- Analyses movement in real time through the device camera, compares to reference form, gives corrections. Vendor site says **"patent pending"**; the App Store listing says "patented". No issued patent was found.
- On-device vs cloud: not found. 2D vs 3D: not found. Single camera.
- Exercises with form feedback: squat, bench, deadlift, rows.
- Third-party review notes accuracy depends on camera angle and lighting.

### Features
| Feature | Present? |
|---|---|
| Rep counting | "Automated rep detection" / rep-by-rep analysis claimed; not clearly confirmed |
| Form scoring | Feedback yes; numeric score not found |
| Real-time cues | Yes (claimed) |
| Bar path / velocity / tempo | not found |
| Programs | Yes (AI trainer, plans, logging) |
| Coach review | No (AI only) |
| Social | not found |

### Business model
- Freemium B2C subscription. US prices: **CONFLICT**.
  - $12.99/month, $83.99/year, plus Premium Plus $19.99/month (family) per one review. [healthynexercise.com](https://healthynexercise.com/ai-workouts/flex-ai-personal-trainer-review/)
  - $14.99/month or $119.99/year per another.
  - "$120 commitment or $20 a month" per a user-review aggregator. [justuseapp](https://justuseapp.com/en/app/1446354547/flex-fitness-trainer)
  - Premium Plus $19.99/month and $299.99/year on a non-US storefront listing.
- Competitor Ray states Flex offers form feedback "from its free tier" (competitor claim; UNVERIFIED).
- Trial terms: not found.

### User flow
1. Onboard: goals, equipment *(inferred)*.
2. AI trainer builds plan; user logs sets.
3. For a supported lift, open the form feedback tool and prop the phone.
4. Real-time corrections during the set.
5. Rep-by-rep review after the set.
6. Retention loop: logging streak, AI trainer chat, plan progression.

### Strengths
- Only established logger found that bolts real-time barbell form feedback onto an existing user base. Reviewers praise the form checker ("the AI feedback is very accurate").

### Weaknesses and complaints
- Price is the top complaint: "$100+ a year is expensive for a college student like myself"; "pretty pricey". Others: "good app before they changed it"; free version too limited. [justuseapp](https://justuseapp.com/en/app/1446354547/flex-fitness-trainer)
- Only four lift families have form feedback.

### Rating
- CONFLICT: 4.3 from 50 ratings (Australian storefront); 4.9 from 9 (another storefront); vendor site embeds 4.6 from 2,419 for "Flex Fitness: Gym Workouts", possibly a different listing. US figure: not found.

---

## 6. Gymscore (Gymscore - AI Fitness Coach / Gym plan & AI Coach)

**Data tag: VERIFIED** for features, review themes and non-US prices (App Store listing snippets). US price list: **CONFLICT / partly UNVERIFIED**.

### What it is
- Record or upload a lift video; AI scores the movement across five areas: bracing, posture, foot placement, range of motion, overall efficiency. Developer: HYPENSPACE. [App Store](https://apps.apple.com/us/app/gymscore-ai-fitness-coach/id6744373919), [gymscore.ai](https://www.gymscore.ai/best-fitness-apps-2026)
- Target user: self-coached gym-goers wanting a quick form grade.
- Platforms: iOS confirmed. Android: not found.
- Launch year: 2025 (UNVERIFIED inference from App Store ID range).
- Status: active; listing has been renamed toward "Gym plan & AI Coach", suggesting a broadening from form scoring to planning.
- Company size / funding: not found.

### How it works technically
- **Post-set, cloud.** The developer attributed a new-user outage to a cloud provider outage, which implies cloud analysis.
- Model type (pose estimation vs multimodal LLM video analysis): not found. Inconsistent scores for the same video (see complaints) are consistent with a generative model in the loop; UNVERIFIED inference.
- Single camera, any angle the user chooses. Placement guidance: not found.
- Exercise list: not found.

### Features
| Feature | Present? |
|---|---|
| Rep counting | not found |
| Form scoring | Yes, five sub-scores |
| Real-time cues | No |
| Bar path / velocity / tempo | not found |
| Programs | Gym plan (per current listing name) |
| Coach review | No (AI) |
| Social | not found |
| History | Yes; users compare uploads from different dates |

### Business model
- Freemium B2C subscription, one free analysis then PRO for unlimited.
- Euro storefront: PRO weekly EUR 1.99, monthly EUR 6.99, yearly EUR 44.99, plus several overlapping yearly SKUs.
- US: a comparison article summarises "$1.99/week to $99.99/yr" across overlapping SKUs; one aggregator lists yearly $59.99 with a 3-day trial; a reviewer mentions a 7-day trial. Exact current US price list: **not found**. [JEFIT comparison](https://www.jefit.com/blog/10-best-workout-tracker-apps-in-2026-complete-comparison-guide)
- An aggregator says the app contains advertisements (UNVERIFIED).

### User flow
1. Onboarding questionnaire (a reviewer reports the app failing to open "after the initial set of questions").
2. Paywall / trial offer *(inferred from billing complaints)*.
3. Record in-app or upload from camera roll.
4. Wait for cloud analysis.
5. Receive overall score plus five sub-scores and written feedback.
6. Retention loop: re-upload later and compare scores over time.

### Strengths
- Simple "one number" hook; camera-roll upload lets users score old footage and see improvement.
- Vendor openly states that AI feedback can be wrong.

### Weaknesses and complaints
- **Score inconsistency:** "the AI rated the same video with 2 different scores".
- **Hallucinated observations:** analysis picked up things that were not part of the lift.
- **Billing:** "billed immediately after starting their 7 day free trial".
- **Reliability:** "analysis just continues to fail"; app would not open after onboarding during a cloud outage (developer offered a free subscription by email).
- Many overlapping PRO SKUs called out as a drawback by a competitor's comparison.
- Vendor marketing claims 4.8/5; App Store shows about 4.0-4.1.

### Rating
- App Store: 4.1 from 23 ratings (one snapshot), 4.0 from 21 (another). Trustpilot: no reviews.

---

## 7. CueForm

**Data tag: VERIFIED** for features (vendor site, App Store snippet). Pricing: **CONFLICT** (vendor's own pages disagree by date).

### What it is
- Upload or record squat, bench or deadlift; AI runs a cue-based checklist and a conversational coach answers follow-ups. [cueform.ai](https://cueform.ai/posts/how-ai-analyzes-squat-bench-and-deadlift-form/), [App Store](https://apps.apple.com/us/app/cueform-exercise-form-checker/id6450485479)
- Target user: powerlifting-style lifters (squat/bench/deadlift).
- Platforms: iOS 16+ (English, Spanish). Web/Android: not found.
- Launch year: 2023 (UNVERIFIED inference from App Store ID range).
- Status: active (blog posts within the last two months).
- Company size / funding: not found.

### How it works technically
- Post-set video analysis using body landmarks and joint movement frame by frame. On-device vs cloud: not found (UNVERIFIED: cloud).
- 2D, single camera. Frame-by-frame scrubber for manual review.
- Exercises: squat, bench press, deadlift only.

### Features
| Feature | Present? |
|---|---|
| Rep counting | not found |
| Form scoring | Checklist: each check marked issue / pass / observation / **unclear** |
| Real-time cues | No |
| Bar path | Yes, linked to per-lift checkpoints (bench: chest contact, press-path inconsistency) |
| Velocity / tempo | not found |
| Programs | not found |
| Coach review | AI chat coach; can share reviews with others |
| Squat checks | lumbar rounding, butt wink, bar path, knee tracking, depth |

### Business model
- **Pay-per-check with optional plan** (unusual in this segment). Vendor pages conflict by date:
  - Most recent posts: first check free; then $10 per check, or 12 checks/month for $20/month or $180/year.
  - Deadlift post: first check free; $15 per form report or $49 for a four-report "form block"; "no subscription".
  - Older post: free limited plan; Starter $10/month for 100 reviews.
- App Store listing shows the app as free.

### User flow
1. Download; first check free.
2. Record or upload an SBD video.
3. AI returns checklist of cues with status per check.
4. Scrub frame by frame; ask the AI coach follow-up questions.
5. Share the review.
6. Retention loop: buy further checks or a block on the same lift to track a fix.

### Strengths
- The "unclear" status is an honest-uncertainty pattern worth copying: the app says when it cannot see something rather than guessing.
- Checklist maps to real coaching cues rather than an opaque score.

### Weaknesses and complaints
- Only three lifts. No real-time feedback. Pricing has changed at least three times, which suggests the model is not settled.
- No independent reviews found. User complaints: not found.

### Rating
- not found.

---

## 8. FormCheck AI (PureStrength)

**Data tag: UNVERIFIED** overall (tiny app; listings inconsistent across storefronts).

### What it is
- Upload squat/bench/deadlift video; get bar path analysis (velocity, range of motion, side shift, pause time) plus form feedback (squat depth, deadlift spinal curvature). Same App Store ID has been titled "PureStrength", "FormCheck AI: Stay Fit" and others. [App Store](https://apps.apple.com/gb/app/purestrength/id1621267448), [Product Hunt](https://www.producthunt.com/posts/purestrength)
- A separate, unrelated app "formcheck ai" (id6741048432) and "FormCheck" (id1563633996) also exist. The name space is badly collided.
- Platforms: iOS. Launch: about 2022 (UNVERIFIED inference from ID). Status: listed. Company / funding: not found.

### How it works technically
- Post-set video analysis; bar tracking plus some pose-derived checks. On-device vs cloud, 2D vs 3D: not found. Single camera.

### Features
- Bar path: yes. Velocity: yes. Pause time (a tempo-like metric): yes. Form checks: depth, spinal curvature. Rep counting, real-time cues, programs, coach review, social: not found.

### Business model
- CONFLICT: one listing shows monthly $19.99 and yearly $49.99; another shows $0.99 paid download; a version note says "We've made the PureStrength app free." Current price: not found.

### User flow
1. Upload video. 2. Receive bar path metrics and form notes. 3. Retention loop: not found.

### Strengths / weaknesses
- Interesting metric set (side shift, pause time). No traction signal. Complaints: not found.

### Rating
- 5.0 from 5 ratings (UK storefront).

---

## 9. 2025-2026 newcomer cluster

**Data tag: UNVERIFIED** unless stated. These are developer claims from store listings surfaced by search; most have few or no ratings. Recorded because the *volume* is itself a finding.

App Store searches on 2026-12-16 for "AI form check" return dozens of near-identically named apps released in 2025-2026: Form Fix, FormLens, Form Coach, FormCoach (two different apps), FormFix, Formfix, FormIQ, FormSight, GymForm, RepForm, FitForm, Form AI, Form Analyzer, GymSpotter, VeraLift, Corect, RepVision, RepSquad, REPS, Replo, VisionFit, BeBetter, Daily Strong, Skeletal PT, Ark Form, Deadlift AI, Powerlifting AI, Larry AI, Firefly, CoachAI, Squat Scope, plus Android-side REP AI and RepWise.

### 9a. Form Coach: Camera Rep Counter
- Live rep counting and per-rep form grade with live cues, fully on-device using **Apple's Vision framework**. If the camera loses the user, the coach says why and can fall back to counting on Apple Watch. [App Store](https://apps.apple.com/us/app/form-coach-camera-rep-counter/id6770110788), [Google Play](https://play.google.com/store/apps/details?id=com.allthingsai.formcoach&hl=en)
- Pricing: listing says completely free, no subscription, no ads, no account.
- Exercise count CONFLICT: 38 exercises (one storefront) vs "500+" (third-party comparison).
- Android listing updated 2026-11-04. Rating: not found. Developer identity: not found.
- Business model: none visible. Sustainability unknown.

### 9b. RepSquad - Workout Tracker (also listed as "AI Rep Counter On-Device" / WorkoutSentinel)
- Auto rep counting with A/B/C form grade, on-device. Rep counting and live feedback free without sign-in; cloud sync and Premium need an account/subscription. [App Store](https://apps.apple.com/app/id6756504196)
- Rating: 3.67 from 3 ratings (aggregator, 2026-07-24).

### 9c. Form Fix: AI Form Check Coach
- Record or upload squat, deadlift or bench; AI assesses joint angles, stability, range of motion; returns a form score; tracker shows score over time. v1.0.0 released 2025-05-05. [AppAdvice](https://appadvice.com/app/form-fix-ai-form-check-coach/6745452870)
- Pricing: weekly and monthly "Full App Access" (QAR 19.99/week, QAR 49.99/month on Qatar storefront). US price: not found. Rating: none at capture.
- Pattern: **weekly subscription** on an upload-and-score app.

### 9d. Masiso (AI Barbell Lifting)
- Barbell squat/deadlift focus; automatic rep counting, rep-by-rep breakdown; free with in-app purchases. Listing claims feedback gets more accurate as the user progresses. [App Store](https://apps.apple.com/app/id1590255838). Pricing, rating: not found.

### 9e. SportsReflector
- Multi-sport AI form analysis (claims 20+ sports and 100+ gym exercises), AR training, drills; has a Coach tier. [sportsreflector.com](https://sportsreflector.com/ai-data), [Capterra](https://www.capterra.com/p/10040191/SportsReflector/)
- Pricing CONFLICT: Pro $19.99/month and Coach $49.99/month on the website; Pro $24.99 and Coach $99.99 on another listing; one source says App Store prices are $59.99-$99.99/month. Free tier exists (one analysis, or basic drills, depending on source).
- Much of the web content about it is self-published comparison pages.

### 9f. FitWoW, FormLens, GymSpotter, VeraLift, Skeletal PT, others
- FitWoW: post-set AI form feedback, on-device camera tracking plus cloud AI, paid passes. FormLens / VeraLift: upload-based. Skeletal PT: rep counter with Pro tier. Details: not found.

### Cluster-level observations
- Two technical archetypes: (a) **on-device live pose** (Apple Vision / MediaPipe) giving rep counts and a letter grade; (b) **upload a clip, cloud AI returns a score and paragraph**, which reads like a multimodal-LLM wrapper (UNVERIFIED inference; no vendor confirmed its model).
- Two pricing archetypes: (a) free / no account (hobby projects); (b) weekly or monthly subscription behind a hard paywall.
- None showed a meaningful review count. The category has many entrants and no consumer winner.
- A newsletter-published startup idea ("Repright.ai": phone-camera lifting form, bar path and reps) shows the concept is widely regarded as obvious. [Half Baked](https://read.gethalfbaked.com/p/business-ideas-246-weight-lifting)
- No 2026 TechCrunch-covered funding round for a phone-camera lifting-form startup was found.

---

## 10. Ray (rayfit.com)

**Data tag: VERIFIED** for features and base pricing (vendor FAQ, Tom's Guide review). Annual price **CONFLICT**. Company facts not found.

### What it is
- Voice-guided AI personal trainer. Adaptive plans, realistic voice coach, optional camera rep counting. [rayfit.com/faq](https://www.rayfit.com/faq/), [Tom's Guide](https://www.tomsguide.com/ai/im-a-former-personal-trainer-and-this-ai-fitness-app-is-surprisingly-legit)
- Target user: people who want a trainer-like voice experience at app prices; vendor content targets longevity / over-40 and compares itself to Future ($199/month human coaching).
- Platforms: iOS only, with Apple Watch and Apple Health integration.
- Launch year: not found. Status: active (steady vendor blog output through 2026).
- Company: possibly "Ray Fitness Systems" (one review; UNVERIFIED). Funding, founders: not found.

### How it works technically
- Camera is **opt-in**; video is processed on the phone and never uploaded.
- Camera does rep counting for supported exercises only. Whether it gives form feedback is disputed: the Tom's Guide reviewer says the camera "watches your form and counts reps"; most other sources and the vendor describe rep counting only.
- Vendor cautions that accuracy varies with exercise, lighting, camera angle and body position.
- 2D vs 3D, placement guidance: not found.

### Features
| Feature | Present? |
|---|---|
| Rep counting | Yes (supported exercises) |
| Form scoring | Not confirmed |
| Real-time cues | Yes, voice (coaching, rest timing, pacing) |
| Bar path / velocity / tempo | not found |
| Programs | Yes, adaptive |
| Coach review | No (AI) |
| Social | not found |

### Business model
- B2C subscription. **$19.99/month after a 7-day free trial.** Vendor site also lists $39.99 per three months and $119.99/year; one vendor blog post states $239.88/year (CONFLICT; likely 12 x $19.99).

### User flow
1. Assessment: goals, equipment, time, physical limitations.
2. AI builds plan.
3. Start workout; voice coach talks through each set.
4. Optionally prop the phone; camera counts reps.
5. Ray times rest and adapts the session.
6. Retention loop: adaptive plan, conversational coach, Apple Watch/Health sync. Vendor claims "91% workout completion" (internal data).

### Strengths
- Voice quality: reviewer preferred it to ChatGPT Voice or Gemini Live. Rep counting "remarkably accurate" in a month-long test. Privacy posture (on-device, opt-in).

### Weaknesses and complaints
- Repetitive coaching language (Tom's Guide). iOS only. Small review base. Camera does little beyond counting. Third-party reviewers state that no consumer AI app reliably detects and corrects form faults the way an in-person trainer does. [fast.io](https://fast.io/resources/best-ai-fitness-apps-2026/)

### Rating
- not found.

---

## 11. Kemtai

**Data tag: VERIFIED** for current positioning and funding (vendor site, PitchBook, Tracxn, Startup Nation Central). Consumer-era details UNVERIFIED (2020-2021 press).

### What it is
- Israeli computer-vision exercise platform. Launched to consumers in 2020 as a browser-based "AI personal trainer" using a laptop or phone camera. [techielobang 2020](https://techielobang.com/blog/2020/06/22/kemtai-ai-fitness-is-here/), [Tom's Guide review](https://www.tomsguide.com/reviews/kemtai-app)
- **Status: pivoted.** Now sells to physiotherapy, MSK and corporate-wellness providers; 2026 content is about US remote therapeutic monitoring (RTM) billing. Offers APIs and embeddable components; states GDPR and HIPAA compliance. Partnered with XRHealth. [kemtai.com](https://kemtai.com/blog/2026-rtm-changes-what-you-need-to-know/), [LinkedIn](https://il.linkedin.com/company/kemtai), [MobiHealthNews](https://www.mobihealthnews.com/news/xrhealth-partners-motion-analysis-platform-kemtai)
- Whether the consumer product is still sold: not found.
- Company: about 15 employees (May 2026). Funding about **$5.5M-$5.8M** total: $1.5M pre-seed (May 2020), $4M seed (Oct 2021). [PitchBook](https://pitchbook.com/profiles/company/458120-35), [Startup Nation Central](https://finder.startupnationcentral.org/company_page/kemtai?section=financials)

### How it works technically
- Real-time pose tracking via any camera, no sensors; follows movement, gives corrective guidance, counts reps, reports performance.
- UNVERIFIED (from background knowledge): tracks about 44 body points, runs in the browser on the client device.
- Single camera, front-facing, real time.

### Features
- Rep counting: yes. Real-time corrective cues: yes. Per-exercise scoring: yes (UNVERIFIED detail). Programs: yes. Clinician reporting / RTM: yes (B2B). Bar path, velocity, tempo: no.

### Business model
- Now B2B: "pricing on request", no public plans. [itechguides aggregator](https://www.itechguides.com/products/kemtai/)
- Historical consumer price: free to start then **$19/month** after trial (2021). [Connect The Watts](https://connectthewatts.com/2021/05/12/kemtai-a-new-web-based-fitness-app-and-tempo-competitor/)

### User flow (consumer era, UNVERIFIED)
1. Open web app, grant camera access.
2. Stand back until full body is in frame.
3. Follow instructor video beside own skeleton overlay.
4. Real-time corrections and rep count; per-exercise score.
5. Workout summary. Retention loop: scores and program progression.

### Strengths
- Reviewers called it the next best thing to a PT in the living room. Hardware-agnostic.

### Weaknesses and lessons
- **The consumer camera-trainer business did not carry the company; it moved to healthcare B2B where there is a reimbursement code.** That is the most important signal from Kemtai.
- Bodyweight / physio movements only; nothing for loaded barbell work.

### Rating
- not found.

---

## 12. Onyx (Onyx: Home Workout)

**Data tag: VERIFIED** for acquisition (Forbes) and 2020 press facts. Delisting is from a single tracker (UNVERIFIED as to cause).

### What it is
- iPhone app that used the camera and "3D motion capture" to count reps and correct form in bodyweight workouts; leaderboards and shareable highlight reels. iOS only. [Entrepreneur](https://www.entrepreneur.com/living/innovative-workout-app-onyx-corrects-your-form-and-counts/351459), [GamesBeat](https://venturebeat.com/games/this-fitness-app-can-count-your-reps-and-even-critique-your-form/)
- Launch year: about 2019 (UNVERIFIED; App Store ID dates from late 2018).
- **Status: dead as a standalone product.** Acquired by Indian fitness company **Curefit (cult.fit)** in January 2021 with roughly 300,000 signed-up users; Curefit said it would keep the app and merge the rep-counting tech into its own classes. [Forbes](https://www.forbes.com/sites/igorbosilkovski/2021/01/29/meet-the-under-30-entrepreneurs-who-just-sold-their-app-to-indian-fitness-company-curefit/). A tracker lists the original listing (id1440639203) as deprecated as of 2022-11-29. [storespy](https://storespy.net/app-profile/ios/us/health-fitness/onyx-home-workout/1440639203)
- A current "Onyx: Fitness & Nutrition" (id6758569382, developer Matthew Miller) is an unrelated app.
- Funding and acquisition price: not found.

### How it works technically
- Used the iPhone **TrueDepth** camera for 3D tracking; on-device, real time; single phone; bodyweight moves (push-ups, squats, sit-ups). Required a calibration step.

### Features
- Rep counting: yes. Form correction: yes (voice). Leaderboards / social sharing: yes. Programs: yes. Bar path, velocity, tempo: no.

### Business model (2020)
- Freemium. $14.99/month or $59.99/year after a 7-day trial; lifetime deal promoted at $79.99 (list $300) through deal sites. [The Gadgeteer](https://the-gadgeteer.com/2020/08/17/onyx-helps-you-workout-without-going-to-a-gym-or-expensive-equipment/)

### User flow (2020, from press)
1. Sign up, pick program. 2. Prop phone, calibrate. 3. Voice-coached workout with automatic rep count. 4. Summary, leaderboard position, highlight reel to share. 5. Retention loop: leaderboards, social sharing, programs.

### Strengths
- Proved real-time on-device counting on iPhone years early. Social loop (leaderboards, shareable reels) was distinctive.

### Weaknesses and complaints
- "The worst calibration of ANY home workout app"; "only about 1/3 of your reps will be counted"; "the same workout over and over again"; battery drain; later, feedback during workouts stopped showing. [justuseapp](https://justuseapp.com/en/app/1440639203/onyx-home-workout/reviews)
- Heavy lifetime-deal discounting suggests subscription conversion was weak (UNVERIFIED inference).

### Rating
- AlternativeTo shows 4.87 (undated). App Store: delisted.

---

## 13. Agit

**Data tag: UNVERIFIED** (store snippets only; iOS and Android trackers disagree).

### What it is
- Bodyweight HIIT app with camera-based AI rep counting and real-time feedback for push-ups, burpees, jumping jacks, squats. Tagline: "NO CHEATING, as it is our AI ruling the rep counting!" Developer: Agit Tech Lda (Portugal). [App Store](https://apps.apple.com/us/app/id1530901642)
- Platforms: iOS and Android. Released 2020-12-16.
- Status: active but tiny. Android v5.0.1 released 2026-04-27 with about 24K total downloads and no ratings. [AppBrain](https://www.appbrain.com/app/agit-hiit-guided-workouts/com.agit.agitapp)
- Funding: not found.

### How it works technically
- Real-time, single front camera, bodyweight moves. On-device vs cloud, 2D vs 3D: not found.

### Features
- Rep counting: yes (four moves). Real-time feedback: yes. Guided HIIT workouts: yes. Bar path, velocity, tempo, coach review: no / not found.

### Business model
- Free with in-app purchases. Prices: not found.

### User flow
1. Choose a HIIT workout. 2. Prop phone. 3. AI counts only valid reps. 4. Result. Retention loop: challenge / anti-cheat framing *(inferred)*.

### Strengths / weaknesses
- Clear "anti-cheat" positioning. Six years in market with negligible traction: bodyweight rep counting alone does not build a business. Complaints: not found.

### Rating
- iOS: 2 ratings (2024 snapshot). Android: none.

---

## 14. Zenia (yoga)

**Data tag: UNVERIFIED** (2019-2020 press; current status from trackers).

### What it is
- "First AI-powered yoga assistant": front camera tracks 16 major joints and gives real-time voice feedback on asanas. [VentureBeat](https://venturebeat.com/ai/zenia-is-using-computer-vision-to-build-an-ai-driven-fitness-trainer), [Beebom](https://beebom.com/zenia-worlds-first-ai-powered-virtual-yoga-assistant)
- Launch: 2019 (UNVERIFIED). Platforms: iOS, later Android.
- **Status: appears dormant.** Android listing removed from Google Play 2023-01-13; iOS listing last updated 2022-01-14 per trackers. No shutdown announcement found. [AppBrain](https://www.appbrain.com/app/zenia-interactive-fitness-app/app.zenia), [AppAdvice](https://appadvice.com/app/yoga-for-beginners-zenia-app/1483602673)
- Funding: not found.

### How it works technically
- Real-time 2D pose (16 joints), on-device (UNVERIFIED), single front camera, static/slow yoga poses.

### Features
- Pose correctness feedback by voice: yes. Rep counting: n/a. Programs: yes (classes). Everything else: no.

### Business model
- Freemium with premium subscription (aggregator). Prices: not found.

### User flow
1. Pick class. 2. Prop phone, full body in frame. 3. Hold poses; voice corrects alignment. 4. Summary. Retention loop: class library.

### Strengths / weaknesses
- A physical therapist's review exists ([MyHealthyApple](https://www.myhealthyapple.com/a-physical-therapists-review-of-zenias-yoga-app/)); content not retrieved. Outcome: no updates since 2022. Another early pose-feedback consumer app that did not last.

### Rating
- not found.

---

## 15. Zing Coach (Zing AI)

**Data tag: UNVERIFIED** (store snippet plus low-quality review sites).

### What it is
- AI personal-trainer app (home and gym). Uses the iPhone camera with computer vision during a **fitness test**; third-party reviews say it counts reps and flags form deviations on bodyweight moves (squats, push-ups, planks). Also sells a body scan report. [App Store](https://apps.apple.com/app/id1552207792)
- Platforms: iOS (Android: not found). Launch: about 2021 (inferred). Status: active. Funding: not found.

### How it works technically
- Camera used for assessment and some rep counting; on-device vs cloud not found.

### Features
- Rep counting: yes (some bodyweight). Form flags: yes (accuracy "varies"). Programs: yes (core product). Body scan: paid add-on. Bar path, velocity, tempo: no.

### Business model
- Subscription. Yearly Premium $59.99 on one listing; review sites cite about $19/month billed monthly; 1-week trial with auto-renewal warnings. Body Scan Report sold separately. US prices: not confirmed.

### User flow
1. Onboarding quiz. 2. Camera fitness test. 3. Personalised plan. 4. Workouts with optional camera counting. 5. Retention loop: adaptive plan, body scan progress.

### Strengths / weaknesses
- Uses camera for **assessment** rather than continuous coaching, which is cheaper to get right. Complaints: auto-renewal after trial (review-site warning). Rating: not found.

---

## 16. Tempo

**Data tag: VERIFIED** for current site pricing as reported by a reviewer who checked tempo.fit on 2026-10-19. History and funding UNVERIFIED. Several details **CONFLICT**.

### What it is
- Smart home gym company. Tempo Studio (2020, cabinet with 3D sensor and screen), then Tempo Move (iPhone-docked, uses the iPhone's depth camera) and Tempo Core. Now marketed as **virtual personal training** with an optional home gym add-on. [tempo.fit](https://tempo.fit/tempo-training-experience), [shop.tempo.fit](https://shop.tempo.fit/)
- Target user: home strength trainees wanting guided programs with weights.
- Platforms: iPhone only (XR/XS or newer) for Move; "Tempo Home Fitness" iOS app.
- Status: active. Studio line reported discontinued by reviewers but still listed on Tempo's shop at $2,495 (CONFLICT). One low-quality source claims Tempo went app-only in 2023; other sources contradict this.
- Funding: about $300M total (single aggregator; UNVERIFIED). [netfigo](https://www.netfigo.com/startup/tempo/)

### How it works technically
- **3D** tracking using iPhone **TrueDepth** (structured light) for Move; Studio used a time-of-flight sensor scanning 30 times per second. [TechCrunch 2020](https://techcrunch.com/2020/02/26/tempo-weight-lifting-screen/)
- Real time; single device at a fixed dock position, which solves placement by design.
- Recognises Tempo's own colour-coded weights to auto-log load.
- 3D tracking requires an active subscription.
- Also offers 3D body scans in-app.

### Features
| Feature | Present? |
|---|---|
| Rep counting | Yes |
| Form feedback | Yes, real time |
| Weight recommendations | Yes |
| Bar path / velocity | not found |
| Tempo / pace | Rep pace tracking (UNVERIFIED) |
| Programs | Yes, classes and personalised plans |
| Coach review | "Virtual personal training" (human involvement level not found) |
| Body scan | Yes, unlimited with training plan |

### Business model
- Hardware plus subscription, B2C.
- Site (checked by reviewer 2026-10-19): **virtual personal training from $39/month; home gym add-on from +$20/month.** [fitnesstoolsreviewed](https://fitnesstoolsreviewed.com/equipment-reviews/tempo-review-7-things-nobody-tells-you/)
- CONFLICT: $59/month for the first year then $39; flat $59/month; 12-month commitment after activation.
- Hardware CONFLICT: Move starter $495 (Plus $665, Pro $985) vs "from about $995" vs $395 offer; Studio $2,495 or $52/month.

### User flow
1. Buy kit / subscribe. 2. Dock iPhone, connect to TV. 3. Optional body scan to seed programming. 4. Pick class or plan; system recognises weights. 5. Real-time rep count, form cues, weight recommendations. 6. Summary. 7. Retention loop: progressive plan, body scan deltas, subscription lock-in.

### Strengths
- True depth-sensor 3D; fixed placement removes the "where do I put the phone" problem; load auto-detection.

### Weaknesses and complaints
- Without the subscription the Studio is "a basic weight set with an inert display screen". A reviewer's membership showed only in-app workouts rather than the full library. Opaque, shifting pricing. Tied to proprietary weights and home use; useless in a commercial gym.

### Rating
- not found.

---

## 17. Peloton IQ

**Data tag: VERIFIED** (Peloton investor release, Peloton product pages, 2026 reviews).

### What it is
- AI layer launched 2025-10-01 with the Cross Training Series. Movement-tracking camera gives real-time form feedback, rep counting and suggested weights. [Peloton investor release](https://investor.onepeloton.com/news-releases/news-release-details/peloton-enters-new-era-ai-powered-peloton-iq-and-new-product)
- **Camera features run only on Peloton hardware** (Cross Training Bike+, Tread+, Row+). On the phone app, Peloton IQ is a planner and recommender, not a form checker. [fruitpunch.ai review](https://fruitpunch.ai/review/peloton-app), [gimmie.ai](https://www.gimmie.ai/blog/peloton-iq-review-2026-is-the-ai-spotter-worth-195)
- Status: active. Public company.

### How it works technically
- Fixed camera on the equipment's swivel screen; real time; camera is optional/opt-in. On-device vs cloud, 2D vs 3D: not found.
- Best on standing strength moves (lunges, squats, presses). Weak on floor work.

### Features
- Rep counting: yes. Form feedback: yes. Suggested weights: yes. Personalised plans: yes. Wearable integrations (Garmin, Fitbit, Apple Health): yes. Bar path, velocity: not found.

### Business model
- Hardware plus membership. All-Access $49.99/month (raised from $44). Bike+ $2,695; Tread+ $6,695. App One $15.99/month or $159/year; App+ $28.99/month or $289/year (no camera features). A reviewer cites a $195 standalone IQ camera kit that needs a compatible bike (UNVERIFIED).

### User flow
1. Start a strength class or plan on the device. 2. Swivel screen, enable camera. 3. Real-time rep count, form correction, weight suggestion. 4. Summary feeds plan. 5. Retention loop: Peloton ecosystem, instructor content, plans.

### Strengths
- Reviewers say it removes much of the guesswork of solo training; integrated with content and instructor brand.

### Weaknesses and complaints
- Miscounts: one reviewer logged 12 reps when she did 10; miscounts "even with clear camera visibility".
- **Rigid form model**: may flag a safe but unusual stance (wider stance due to hip anatomy) as incorrect.
- Floor exercises (oblique crunches, neutral-grip chest presses) not always detected. Misses smaller positioning adjustments. [The Clip Out](https://theclipout.com/peloton-iq-womens-health-fast-company-review/)
- Not available on the phone at all.

### Rating
- n/a (hardware feature).

---

## 18. Apple: Health app movement assessments, Workout Buddy, Fitness+

**Data tag: VERIFIED** (Apple Newsroom Sept 2026, Apple Support, 9to5Mac, AppleInsider, Tom's Guide, dated 2026-11 to 2026-12-15).

### What it is
- **New this week.** iOS 27.3 (public release reported 2026-12-14/15) ships a redesigned Health app with guided at-home physical assessments measuring flexibility, strength, balance, movement mechanics and VO2 max using the **iPhone camera** plus Apple Watch or AirPods Pro 3. [Apple Newsroom](https://www.apple.com/newsroom/2026/09/apple-advances-health-and-fitness-capabilities-using-apple-intelligence/), [9to5Mac](https://9to5mac.com/2026/12/15/ios-27-3-adds-all-new-apple-health-app-details-here/), [AppleInsider hands-on](https://appleinsider.com/articles/26/12/14/hands-on-with-ios-273-siri-recaps-face-unlock-health-app-more)
- Count: 12 guided assessments per release coverage (another source says 5 movement evaluations; CONFLICT).
- Strength tests named by a reviewer: push-up, **overhead squat**, repeated sit-to-stand. [Tom's Guide](https://www.tomsguide.com/wellness/smartwatches/i-tried-apples-new-at-home-wellness-assessment-in-ios-27-and-gained-valuable-insights-into-my-flexibility-and-balance)
- Also: "Health Age" metric, Longevity tab, and a new Fitness+ "Gym Strength" programme (included in the subscription; Apple Watch tracking needs latest watchOS). [mactoreality](https://mactoreality.com/ios-27-3-out-redesigned-health-app-health-age-fitness-gym-strength)
- **Workout Buddy** (launched iOS 26 / watchOS 26; expanded in iOS 27): spoken motivational feedback from activity history. It is not form analysis.
- **Fitness+** itself: no camera-based form feedback found.

### How it works technically
- On-device vision-based AI, developed with clinical experts. Real-time audio and visual feedback. **No video is recorded, stored or shared.** [Apple Support](https://support.apple.com/guide/iphone/get-an-overview-of-your-long-term-health-y43kpxqw5teq/ios)
- Single iPhone camera. Setup: follow on-screen instructions until well framed in the centre of the screen. No distance or tripod spec found.
- Requires an Apple Intelligence-capable iPhone (iPhone 15 Pro or newer per one source); Apple Watch or AirPods Pro 3 for some tests. Exact model list: not found.
- These are **periodic assessments**, not in-workout tracking. No rep counting for training, no loaded-barbell analysis, no bar path or velocity found.

### Business model
- Assessments: free with the OS. Fitness+: $9.99/month or $79.99/year, one month free for new subscribers; also in Apple One Premier ($39.95 or $37.95/month; CONFLICT). [apple.com/apple-fitness-plus](https://apple.com/apple-fitness-plus), [TechRadar](https://www.techradar.com/health-fitness/apple-fitness-is-kicking-off-2026-with-new-workout-programs-and-theres-a-lot-to-like)

### User flow
1. Update to iOS 27.3; open Health. 2. Choose an assessment. 3. Follow camera setup until framed. 4. Perform movement with spoken guidance. 5. Score with flagged issues (reviewer had knee movement flagged on overhead squat, retook, scored well). 6. Retention loop: Health Age, Longevity tab, periodic re-test, Fitness+ programmes.

### Strengths
- Free, on-device, private, clinically framed, on hundreds of millions of devices. Sets the user expectation that "my iPhone can watch me move" and that no video leaves the phone.
- Reviewer: it "doesn't get too nitpicky" and any test can be retaken.

### Weaknesses / what it leaves open
- Assessment only; not a training companion. No barbell or gym-floor use case. Needs recent Pro-class hardware and a Watch/AirPods for parts.
- No critical reviews found yet (feature is days old).

### Strategic note
- This is the single most important change in the landscape since the brief was written. Apple has taken the "bodyweight movement screen" use case and made it free. It also proves an on-device model on current iPhones is good enough for Apple to ship. **Anything we build has to be clearly beyond a movement screen: loaded lifts, in-set coaching, velocity/tempo, multi-angle, training history.** Also watch for Apple exposing the underlying capability to developers (not found; check WWDC 2026 session notes).

---

## 19. Uplift Capture (Uplift Labs)

**Data tag: VERIFIED** for workflow (vendor docs, help centre, Fast Company). Pricing, rating, funding not found.

### What it is
- Markerless 3D motion capture using **one or two iPhones/iPads on tripods**. Sold to pro and youth sports organisations and physical therapy. Heavy MLB adoption. [uplift.ai/products/capture](https://www.uplift.ai/products/capture), [docs.uplift.ai](https://docs.uplift.ai/guides/prerequisites/how-uplift-capture-works)
- Scale: 12,000 athletes analysed in 2024, almost 20,000 by end of 2025; named to Fast Company's most innovative sports companies 2026. [Fast Company](https://www.fastcompany.com/91497304/sports-most-innovative-companies-2026)
- Platforms: iOS (also visionOS listing). Status: active. Funding: seed round around 2022 (amount not found).

### How it works technically
- Capture high-speed video on 1 or 2 iOS devices; **upload to Uplift cloud**; cloud CV reconstructs movement in 3D and derives kinematics and velocities. Results in a web platform.
- Two devices on tripods is the normal setup; single-device capture is now possible for some movements.
- Pairing: one device initiates and becomes primary; the app keeps the devices time-synced so videos line up in cloud processing. Needs reliable internet. [help.uplift.ai](https://help.uplift.ai/en/articles/6999941-pairing-syncing-and-internet-connectivity-in-uplift-capture)
- Post-capture, not real time. Movements include squats and jumps plus sport-specific assessments (pitching, hitting, etc.).

### Features
- 3D visualisation, high-speed video, raw joint data, PDF movement reports, metrics and recommendations. Rep counting, real-time cues, bar path, programs, consumer social: no.

### Business model
- B2B. App is a free download; analytics service priced on enquiry. Marketing claim: replaces $50,000 mocap labs at 90% lower cost. Public price list: not found.

### User flow
1. Organisation account. 2. Set up two tripods; pair devices. 3. Select assessment; capture. 4. Upload. 5. Cloud processing. 6. Review 3D report on web; export PDF. 7. Retention loop: periodic athlete re-assessment, team dashboards.

### Strengths
- The proof that **multi-iPhone synced capture works commercially** and that tripods plus two phones is an acceptable setup for motivated users.

### Weaknesses
- Cloud-only, not real time, needs internet, two devices, coach-operated. Not a consumer workout product and not priced like one.

### Rating
- not found.

---

## 20. OpenCap and OpenCap Monocular

**Data tag: VERIFIED** (arXiv 2603.24733, opencap.ai, University of Utah lab page).

### What it is
- Open-source research software estimating 3D human kinematics and musculoskeletal dynamics from smartphone video. Original OpenCap (Stanford origin; UNVERIFIED from background knowledge) uses two or more iPhones. **OpenCap Monocular** (University of Utah; Gilon, Miller, Uhlrich; beta March 2026) does it from a **single static smartphone video**. [arXiv](https://arxiv.org/abs/2603.24733), [project page](https://utahmobl.github.io/OpenCap-monocular-project-page/), [opencap.ai](https://www.opencap.ai/)
- Target user: researchers, clinicians. Status: active.

### How it works technically
- Record on one iPhone/iPad; processing in the cloud via web app (UNVERIFIED for monocular; code is open, so self-hosting is possible). Outputs full 3D skeletal kinematics and kinetics via musculoskeletal modelling.
- Reported accuracy: mean absolute error 4.8 degrees rotational and 3.4 cm translational; within about 1 degree of two-camera OpenCap.
- Post-capture, not real time.

### Features
- 3D joint angles, joint moments/forces estimates. No rep counting, coaching, programs.

### Business model
- Free to use through the OpenCap iOS app and web app; code under Apache 2.0.

### User flow
1. Create session in web app. 2. Pair iPhone. 3. Record trial. 4. Wait for processing. 5. View 3D skeleton and download data.

### Strengths
- Published error bars. Permissive licence. Shows single-phone 3D is now within about 1 degree of two-phone for the tested tasks.

### Weaknesses
- Research UX, slow, no feedback loop. Validated tasks may not include heavy barbell lifts with plate occlusion (not checked).

### Relevance
- A benchmark for what accuracy to claim and a possible reference implementation. The single-vs-dual result matters directly for our "multiple angles" concept: the marginal accuracy from a second phone may be small for kinematics, so the case for multi-angle must rest on occlusion handling and frontal-plane faults (knee valgus, asymmetry), not on headline joint-angle error.

---

## 21. Motra (formerly Train Fitness)

**Data tag: VERIFIED** (App Store snippet; Athletech News, Fitt Insider, Endurance Sportswire on the acquisition). **Not a camera app.**

### What it is
- Toronto startup. Apple Watch app that auto-detects exercises and counts reps from wrist motion ("Neural Kinetic Profiling"), 470+ exercise types. [App Store](https://apps.apple.com/us/app/motra-ai-workout-fitness-coach/id1548577496), [motra.com](https://motra.com/)
- Funding: about $2.5M (seed rounds 2022 and 2023, $60K grant 2021). [PitchBook](https://pitchbook.com/profiles/company/482149-63)
- **Status: acquired by WHOOP** (announced about 2026-12-01; terms undisclosed; team joined WHOOP). Powers "WHOOP MotionTrace", auto-detecting 200+ strength exercises, due February 2027. The standalone app is to be **removed from the App Store on 2027-03-31**. [Athletech News](https://athletechnews.com/whoop-acquires-motra-startup-that-uses-ai-to-automatically-track-strength-training/), [Fitt Insider](https://insider.fitt.co/whoop-automates-strength-training-acquires-motra/)

### How it works technically
- Wrist IMU, on-watch/phone ML. No camera. No form analysis in any primary source.

### Features
- Auto exercise recognition, rep counting, logging. No form, bar path, velocity.

### Business model
- Freemium subscription; one US-facing listing shows $14.99/month with a 7-day trial; SKUs range $5.99-$99.99 across storefronts.

### User flow
1. Start workout on Watch. 2. Lift; app detects exercise and counts reps. 3. Confirm/correct weight. 4. Log. Retention loop: effortless logging history.

### Complaints
- 2022: basic exercises moved behind a paywall, "almost impossible to use without paying". Developer says detection accuracy is still being worked on.

### Rating
- 4.7 from about 3,100 ratings.

### Relevance
- Wearable makers are buying automatic strength logging. WHOOP cites 62.5% of members logging strength workouts in 2026. A camera product could complement a wearable (camera sees form and bar; wrist sees effort) or be squeezed by it for simple rep counting. Existing Motra subscribers are about to lose their app.

---

## 22. Freeletics

**Data tag: VERIFIED** that it has no camera form tracking (multiple 2026 reviews agree). Pricing **CONFLICT**.

- AI-adaptive bodyweight/HIIT coach. Adaptation is from **self-reported** post-workout ratings. No camera or motion analysis; "form correction: No". The 2026 Coach update added 4K demo videos shot from three camera angles with slow motion (instructional, not analysis). [ai-health-apps review](https://ai-health-apps.com/reviews/freeletics-review/), [corahealth](https://www.corahealth.app/compare/freeletics)
- UNVERIFIED (background knowledge): Freeletics previously sold "STAEDIUM", a camera-tracked hardware product; current status not found.
- Pricing CONFLICT across low-quality sources: $34.99 per 3 months; $99.99/year; $74.99/year or $11.99/month; up to $79.99 for 12 months. Check the App Store.
- Relevance: shows a large app can run "AI coach" positioning with zero CV. The three-angle demo video idea is a cheap teaching aid worth noting.
- Rating: not found.

---

## 23. Fitbod (non-CV benchmark)

**Data tag: VERIFIED** for pricing (Fitbod help centre). Rating count from an aggregator.

- Algorithmic strength programming and logging. No camera features.
- Pricing: **$15.99/month or $95.99/year**, 7-day free trial for new users (older copy mentions three free workouts). Legacy prices $12.99/month and $79.99/year still appear as SKUs. [Fitbod help centre](https://help.fitbod.me/hc/en-us/articles/360004904714)
- Rating: about 4.8 with roughly 265K ratings (aggregator, March 2026; not checked on the store). [Bitrise](https://bitrise.io/resources/tools/app-navigator/apps/ios/com.fitbod)
- Relevance: the price ceiling a mainstream lifter already accepts for a planner without any vision. A form/velocity app priced above about $96/year has to justify itself against "Fitbod plus a free camera".

---

## 24. LiftingCast (out of scope)

- No search result described it. UNVERIFIED (background knowledge): LiftingCast is powerlifting **meet management and live-scoring software**, not a camera or training app. Dropped from the comparison.

---

## Also noted, not profiled

| Product | Note | Tag |
|---|---|---|
| Spleeft | VBT app measuring bar velocity and jump height with iPhone or Apple Watch; PRO from about $1.99-$2.99/month and $17.99-$22.99/year; coach tiers to $99.99/year (listings conflict) | UNVERIFIED |
| Qwik VBT | Plate-detection velocity and bar path from imported video; CSV/JSON export; free with IAP | UNVERIFIED |
| My Jump Lab, iLoad | Named in the 2026 VBT systematic review as having acceptable validity | VERIFIED (review abstract) |
| Future | Human-coached app, $199/month after a $50 first month; price anchor for coaching | UNVERIFIED (competitor's page) |
| Exer, Asensei, VAY, Sency, Perch, Tonal | Adjacent B2B / hardware CV players; not researched this pass | not researched |

---

## Cross-cutting observations

### A. What the landscape looks like
1. **Nobody owns "phone-camera form coach for lifters".** After at least seven years of attempts (Onyx 2019, Zenia 2019, Kemtai 2020, Tempo 2020, Agit 2020), there is no consumer camera-coaching app with a large verified rating base. The highest-traction products in or near the segment either are not camera-based (Fitbod about 265K ratings, Motra about 3.1K) or are bound to hardware (Peloton, Tempo).
2. **Three exits from consumer camera coaching recur:** acquired for tech (Onyx to Curefit; Motra to WHOOP, although that is IMU), pivot to B2B healthcare (Kemtai to physio/RTM), or quiet abandonment (Zenia, BarSense, Iron Path). Any plan should say which of these it is avoiding and why.
3. **The market has split into two thin halves that do not talk to each other:**
   - *Bar trackers* (Metric, WL Analysis, Spleeft, Qwik): credible numbers, peer-reviewed validation, low prices, **no body awareness**.
   - *Pose/"AI form" apps* (Flex, Gymscore, CueForm, the 2025-2026 cluster): body awareness or LLM commentary, **no validated numbers**, opaque scores.
   No product found fuses bar kinematics with skeletal pose in one analysis. This is the clearest product gap.
4. **A flood of 2025-2026 lookalikes** (30+ near-identical names) has made the App Store category noisy and has probably lowered user trust. Naming and positioning need to escape "AI Form Check Coach".
5. **Apple entered this week** (iOS 27.3 Health assessments: on-device, camera, free, no video stored). It covers the movement-screen use case and resets privacy expectations, but does not touch in-set coaching, loaded lifts, velocity, or multi-angle.

### B. What users complain about (evidence from reviews)
1. **Untrustworthy output.** Same video, two different scores (Gymscore). Observations about things that were not in the lift (Gymscore). Inconsistent velocity data, missed bar detection (Metric). One third of reps counted (Onyx). 12 counted for 10 done (Peloton IQ). Trust is the core unsolved problem.
2. **Rigid "one right way" form models** that flag safe individual variation such as a wider stance from hip anatomy (Peloton IQ).
3. **Setup and calibration pain.** "Worst calibration of ANY home workout app" (Onyx). Accuracy depends on angle and lighting (Flex, Ray, vendor admissions). Peer-reviewed support: squat detection ranged from **0% (side view at 90 cm) to 95.5% (45-degree diagonal at 200 cm)**; authors recommend 180-200 cm with diagonal or frontal views. [Oliosi et al., JMIR mHealth 2026](https://mhealth.jmir.org/2026/1/e82412)
4. **Pricing and billing.** Charged immediately despite a "free trial" (Gymscore); "$100+ a year is expensive" (Flex); basics moved behind a paywall (Motra/Train 2022); weekly subscriptions on upload-and-score apps; many overlapping SKUs; prices that differ between website and App Store (SportsReflector); auto-renew warnings (Zing).
5. **Reliability.** Cloud analysis that fails or hangs, outages blocking onboarding (Gymscore); video processing broken after updates, lost videos (WL Analysis); battery drain (Onyx).
6. **Thin content / repetition.** "Same workout over and over" (Onyx); repetitive coach language (Ray).
7. **Limited exercise coverage.** Three or four lifts (CueForm, Flex, Form Fix); floor work not detected (Peloton IQ).

### C. What nobody does well (gaps)
| Gap | Evidence | Who comes closest |
|---|---|---|
| Fused bar path + velocity + skeletal pose in one view | No product found | PureStrength lists both but has no traction |
| Tempo / time under tension as a first-class metric | "not found" for nearly every product; only PureStrength lists pause time | None |
| True multi-camera capture for consumers | Only Uplift (B2B, cloud, post-hoc) and OpenCap (research) | Uplift |
| Guided camera placement with live quality check | Placement decides accuracy (JMIR 2026) yet no consumer app's placement guidance was documented beyond "side-on" or "get in frame" | Tempo (fixed dock), Apple (framing prompt) |
| Honest uncertainty ("I could not see that") | Scores are presented as fact | CueForm's "unclear" status; Form Coach explaining why tracking was lost |
| Repeatable, explainable scoring | Same-video score variance complaints | Bar trackers (deterministic), not the AI scorers |
| Individualised form standards | Rigid models flag anatomical variation | None |
| Real-time cues during loaded barbell sets | Flex (4 lifts), Metric (velocity audio only) | Flex, Metric |
| Published validation for form feedback (not just velocity) | Validation exists only for VBT apps and OpenCap | Metric (velocity only) |
| Gym-floor practicality (crowded gym, short distance, occlusion by plates/rack) | Not addressed by any source | None |
| Safety-specific feedback (as opposed to a generic "form score") | No app documents injury-risk logic; third-party reviewers say apps catch depth, tempo and gross asymmetry but miss knee valgus, foot weight shift, subtle spinal rotation | None |
| Coach-in-the-loop on top of CV | Mostly AI-only | SportsReflector Coach tier; CueForm share |
| A retention loop beyond "upload another clip" | Upload-and-score apps have weak loops | Flex, Ray (logging + plan) |

### D. Technical patterns worth knowing
- **On-device real time is table stakes for privacy and latency** (Apple, Ray, Metric, Form Coach, RepSquad all on-device; Apple and Ray explicitly promise no video leaves the phone). Cloud upload apps draw the reliability and consistency complaints.
- **Depth sensors have been used and abandoned as a dependency:** Onyx and Tempo Move used TrueDepth (front camera, short range). Front-facing depth forces the user to face the screen at close range, which conflicts with the 180-200 cm diagonal placement the JMIR study recommends.
- **Single-phone 3D is closing the gap with dual-phone** (OpenCap Monocular within about 1 degree of two-camera OpenCap). The value of a second angle is likely occlusion and frontal-plane visibility, not raw sagittal joint-angle error. This should be tested, not assumed.
- **Phone VBT is "good enough for recreational, not research"** per the 2026 systematic review: lower validity and reliability than dedicated devices, with performance varying by app, exercise and load. Claims should be scoped accordingly.

### E. Pricing reference points (current, see caveats above)
| Product | Model | Price |
|---|---|---|
| WL Analysis | One-time | $8.99 |
| Metric Lift | Freemium sub | $10.99/mo, $62.99/yr |
| Fitbod (no CV) | Sub, 7-day trial | $15.99/mo, $95.99/yr |
| Ray | Sub, 7-day trial | $19.99/mo, $119.99/yr |
| Flex AI | Freemium sub | about $12.99-$14.99/mo, $83.99-$119.99/yr (conflict) |
| Gymscore | Freemium sub | weekly from about $1.99; yearly about $45-$100 (conflict) |
| CueForm | Pay per check / plan | $10 per check, or $20/mo for 12 checks, $180/yr (conflict) |
| SportsReflector | Freemium sub + coach tier | Pro $19.99-$24.99/mo; Coach $49.99-$99.99/mo (conflict) |
| Apple Health assessments | Free with iOS 27.3 | $0 |
| Apple Fitness+ | Sub | $9.99/mo, $79.99/yr |
| Peloton | Hardware + membership | $49.99/mo plus $2,695+ hardware |
| Tempo | Hardware + membership | from $39/mo (+$20/mo home gym add-on); conflict |
| Form Coach, OpenCap | Free | $0 |

Consumer willingness-to-pay appears to cluster at **$60-$120/year**; above that, complaints about price appear quickly (Flex).

### F. Open questions and things I could not verify
1. **Every App Store rating, rating count and US in-app price** needs a direct check on the live listing (the App Store was unreachable from this session).
2. **No Reddit evidence** was retrievable. The r/weightroom, r/fitness, r/powerlifting view of these apps is missing and should be gathered manually.
3. Launch years for Metric, WL Analysis, Gymscore, CueForm, Flex's camera feature, Ray: not found (some inferred from App Store ID ranges).
4. Funding and team size for Metric, Flex, Gymscore, CueForm, Ray, Agit, Zenia, Uplift (amount): not found.
5. Whether Gymscore, Form Fix and similar upload apps use pose estimation or a multimodal LLM: not confirmed by any vendor.
6. Tempo's true current state (Studio discontinued or not; app-only tier or not; $39 vs $59): sources conflict.
7. Whether Kemtai still sells to consumers; why Zenia and BarSense stopped: not found.
8. Flex AI's patent status ("patented" vs "patent pending"): no issued patent found.
9. Exact iPhone models supported by Apple's camera assessments, the 12-vs-5 assessment count, and whether Apple exposes the capability to third-party developers: not found.
10. Whether Peloton sells a $195 standalone IQ camera kit: single source.
11. Ray: whether the camera gives any form feedback or only counts reps: sources disagree.
12. App-specific results inside the 2026 VBT systematic review (only the abstract-level summary was retrieved).
