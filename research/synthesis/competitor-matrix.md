# Competitor matrix and top-ten selection

Source detail and links: `../raw/`. Scores per the rubric in `../README.md`
(O = overlap, P = proof, L = lesson value). Prices are **[Likely]**, see limits.

## All scored products

| ID | Product | Segment | Status | How it works | Model and price | O | P | L | Total |
|---|---|---|---|---|---|---|---|---|---|
| CMP-01 | Metric Lift | Bar tracker | Active | On-device plate tracking, side view, live audio velocity | Freemium, ~$10.99/mo, ~$62.99/yr | 4 | 4 | 5 | **13** |
| CMP-02 | Flex AI | Logger + pose | Active | Real-time pose feedback on 4 barbell lifts inside a workout logger | Freemium, ~$13-15/mo, ~$84-120/yr | 5 | 3 | 4 | **12** |
| CMP-03 | Apple Health movement assessments | OS feature | Active (iOS 27.3) | On-device camera screens, no video stored | Free with iOS | 3 | 5 | 4 | **12** |
| CMP-04 | Tempo | Hardware + phone | Active, repositioned | iPhone depth camera in a fixed dock, 3D, reads its own weights | Hardware + ~$39-59/mo | 3 | 3 | 5 | **11** |
| CMP-05 | CueForm | Upload and check | Active | Post-set pose checklist with pass / issue / unclear, bar path | First check free, ~$10 per check or ~$20/mo | 4 | 2 | 5 | **11** |
| CMP-06 | Uplift Capture | Multi-phone 3D (B2B) | Active | Two synced iPhones on tripods, cloud 3D reconstruction | B2B, price on request | 4 | 3 | 4 | **11** |
| CMP-07 | Peloton IQ | Hardware camera | Active | Fixed camera on equipment: reps, form, suggested weight | ~$49.99/mo + $2,695+ hardware | 3 | 4 | 4 | **11** |
| CMP-08 | Ray | Voice coach + camera | Active | Voice-led workout, opt-in on-device rep counting | ~$19.99/mo, ~$119.99/yr | 3 | 2 | 4 | **9** |
| CMP-09 | Gymscore | Upload and score | Active | Cloud scoring of an uploaded clip, five sub-scores | Weekly from ~$1.99, yearly ~$45-100 | 4 | 1 | 4 | **9** |
| CMP-10 | Form Coach | On-device pose | Active, tiny | Apple Vision live rep count and per-rep grade, says why tracking was lost | Free | 4 | 1 | 3 | **8** |

Below the cut (scored, not selected):

| ID | Product | Status | Why it is not in the ten | Total |
|---|---|---|---|---|
| CMP-11 | OpenCap / OpenCap Monocular | Active research tool | Not a product; used as our **accuracy reference** (about 5 degrees joint-angle error) | ref |
| CMP-12 | Hinge Health TrueMotion | Active, public co. | Rehab, payer-funded; used as our **business-model reference** | ref |
| CMP-13 | WL Analysis | Active | Bar path only, one-time $8.99; covered by CMP-01 | 8 |
| CMP-14 | WHOOP (acquired Motra) | Active | Wrist sensor, no form; **threat** to stand-alone rep counting | 7 |
| CMP-15 | Tonal (Smart View) | Active | Cable machine; phone used only as a side camera | 7 |
| CMP-16 | Kemtai | Pivoted to B2B physio | Consumer camera trainer did not sustain the company | 7 |
| CMP-17 | Perch (Catapult) | Acquired 2025 | Rack-mounted depth camera for teams | 7 |
| CMP-18 | Speediance Votus | Active | Phone camera bundled with its own hardware | 6 |
| CMP-19 | Sency / QuickPose SDKs | Active / stale | Vendors of the layer we should own | 6 |
| CMP-20 | SportsReflector | Active, tiny | Multi-sport, coach tier, conflicting prices | 6 |
| CMP-21 | FormCheck AI / PureStrength | Tiny | Lists pose + bar path + pause time, no traction | 6 |
| CMP-22 | Zing Coach | Active | Camera used only for an assessment | 5 |
| CMP-23 | Onyx | Acquired 2021, delisted | Bodyweight; calibration and miscount complaints | 5 |
| CMP-24 | Agit, Zenia, BarSense, Iron Path | Tiny or dormant | Historical | 3 |
| CMP-25 | Peloton Guide, Lululemon Mirror | Discontinued | Hardware failures (Mirror: $442.7M write-down) | 3 |
| CMP-26 | Fitbod, Freeletics | Active | No camera; **price anchor** (~$96/yr for a planner) | ref |

## What the scan says, in five lines
1. **No one owns this category.** Seven years of attempts, no consumer camera-coach with a large verified user base. **[Likely]**
2. **The market is split in two halves that do not meet**: bar trackers with credible numbers and no body awareness, and "AI form" apps with body commentary and no validated numbers. **Nobody fuses bar and skeleton.** **[Likely]**
3. **Trust is the unsolved problem**: same clip scored twice differently, miscounted reps, rigid form models, billing surprises. **[Certain]** that these complaints exist; **[Likely]** that they are the main churn driver.
4. **Apple now gives away the bodyweight movement screen** and hardware makers bundle phone-camera tracking with their equipment. Rep counting alone is not a business. **[Likely]**
5. **Consumers pay about $60-120 a year.** The only segment at real scale is payer-funded physio, which is a regulated medical market we should not enter at launch. **[Likely]**

## The uncomfortable part
The base technology is free (Apple Vision, MediaPipe) and the idea is widely
seen as obvious: more than 30 near-identical "AI form check" apps appeared in
2025-2026. A wireframe overlay and a rep counter are not a moat. Defensibility
has to come from (a) measurably better trust, (b) the fused bar + body metric
set, (c) setup ergonomics, and (d) published validation that none of the
lookalikes have.
