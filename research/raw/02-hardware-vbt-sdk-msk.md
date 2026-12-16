# 02 — Adjacent segments: connected hardware, VBT tools, pose SDKs, digital MSK

- Research date: 2026-12-16
- Scope: segments adjacent to a phone-only, tripod-mounted, pose-tracking lifting app. Pure consumer phone-camera apps are covered in a separate file.
- Entries: 28 (A: 9, B: 6, C: 6, D: 7), weighted to those closest to the concept.

## Method and reliability notes (read first)

- All facts below come from web searches run on 2026-12-16. Direct page fetches of vendor sites were blocked in this research session (tempo.fit, quickpose.ai, metric.coach, developer.apple.com all failed to resolve), so **every claim rests on search-result extracts of the cited pages, not on a full read of the page**. Vendor pricing pages in particular should be re-opened by a human before any figure is used in a plan or a deck.
- Tag meaning:
  - **VERIFIED** = status and core facts confirmed by a primary source (company page, press release, regulator, peer-reviewed paper) or by two or more independent outlets.
  - **UNVERIFIED** = current status, pricing or funding rests on a single secondary source, on aggregators, or could not be confirmed for 2026. The specific unconfirmed items are listed in each entry.
- "not found" means searched for and not found; it does not mean the thing does not exist.
- Prices are US list prices unless stated. Promotional prices were ignored where a list price was available.
- Funding totals from aggregators (CB Insights, Tracxn, Caplight, ZoomInfo) frequently disagree; where they do, all figures are shown and none is endorsed.

---

# Segment A — Connected hardware with camera or sensor form tracking

## Tempo (Studio / Move / Core)

**Tag: UNVERIFIED** (current 2026 operating status and current prices could not be confirmed from a primary source; tempo.fit was unreachable)

### What it is, customer, launch, status
- Home strength system with AI form feedback and rep counting. Studio = free-standing cabinet with 42-inch touchscreen and built-in 3D sensor; Move = compact weight cabinet that uses the iPhone camera instead of a dedicated sensor. Consumer, home users.
- Company founded 2015, San Francisco. Move bundle launched 2022.
- Status: appears active. No shutdown, acquisition or layoff report found for 2025-2026; multiple 2026-dated reviews still treat it as on sale; support FAQ still live. One tracker lists 218 employees as of 2026-09-30. Not confirmed by any 2026 company statement.
- Funding: reported $220M Series C; totals differ by source ($298M per Crunchbase News, $398M per Tracxn). Revenue: not found.

### How it works technically
- Studio: built-in 3D depth sensor. Move: iPhone camera (phone docked, cast to TV). On-device vs cloud split: not found. Accuracy claims and independent validation: not found.

### Business model and pricing
- Hardware (one-time or leased) + mandatory monthly membership.
- Membership: $39/month per Tempo support FAQ; a $59/month all-access tier bundling a leased Move plus 1:1 coaching was announced in 2022. Prepaid plans reported at $35/month (12 months) and $30/month (24 months) by a promo aggregator.
- Hardware: Studio reported at $2,495 / $3,245 / $3,995 by tier (older review); Move reported at $495 at launch, and anywhere from about $500 to about $995 in 2026 reviews. Sources conflict; treat as unconfirmed.
- Flow: consumer -> Tempo (hardware, one-time or lease) and consumer -> Tempo (membership, recurring monthly). Without membership, form tracking and classes stop.

### Key features, strengths, weaknesses
- Strengths: weight recognition plus rep counting plus form cues in one flow; the Move proved a phone can replace a dedicated depth sensor.
- Weaknesses: membership-gated hardware ("inert screen" without subscription); 2022 pivot away from Studio toward a cheaper bundle suggests the large-hardware model was hard to sustain.

### Lessons for a phone-only startup
- The incumbent itself moved from a dedicated sensor to the iPhone camera. That is direct evidence the sensor is no longer the moat.
- Membership-gated hardware creates resentment; a phone app with no hardware avoids it.

### Sources
- https://www.businesswire.com/news/home/20220802005456/en
- https://support.tempo.fit/support/solutions/articles/151000204613-membership-faqs
- https://www.garagegymreviews.com/tempo-move-review
- https://www.garagegymreviews.com/tempo-studio-review
- https://steadyathlete.com/tempo-move-review/
- https://news.crunchbase.com/health-wellness-biotech/fitness-startup-funding-falls/
- https://tracxn.com/d/companies/tempo/__MprfUYMasaeKMrJrA3D7B_IcBGSl1q5FDwEEDAO6SVc
- https://insider.fitt.co/?p=3925
- https://www.brostrick.com/promo/tempo/

## Tonal (Tonal 1 / Tonal 2, Smart View)

**Tag: VERIFIED** (pricing from tonal.com; funding from multiple outlets). Revenue not found.

### What it is, customer, launch, status
- Wall-mounted digital-resistance cable machine. Consumer, premium home. Active; Tonal 2 on sale, rental programme launched under a new CEO.
- Funding history: valuation about $1.6B-$1.9B in 2021; April 2023 raised $130M from existing investors at a reported $550M-$600M valuation in a cram-down round; founder CEO replaced by Krystal Zell (2023), later by Darren MacDonald. Revenue: not found.

### How it works technically
- Primary sensing is in the cable motors (symmetry, balance, smoothness, pace). Smart View adds camera vision: phone front camera for a side view (Tonal 1 and 2) and, on Tonal 2, a built-in front-facing camera with machine-learning "Coaching Cues". Tonal states 20% higher accuracy and sensitivity for Tonal 2 (company claim). Tonal built its models using a Vicon lab. Independent validation: not found.

### Business model and pricing
- Tonal 2: $4,295 one-time. Accessories bundle $495. Delivery and install from $295. Membership $59.95/month with a mandatory 12-month commitment ($719.40 first year), then month-to-month. Rental option via partner (Whim).
- Flow: consumer -> Tonal (hardware, one-time or financed) + (membership, recurring). Most features need an active membership.

### Key features, strengths, weaknesses
- Strengths: load is measured directly at the motor, so reps, tempo, power and range are exact; camera only has to add posture.
- Weaknesses: over $5,000 all-in first year; fixed installation; valuation collapse shows capital intensity.

### Lessons for a phone-only startup
- Tonal uses a **two-view setup (front camera on device + phone at the side)**. That is the same multi-angle idea as our concept and is worth studying for setup UX.
- Without a load sensor, a phone app must get load from user entry or plate recognition; that is our main data gap versus Tonal.

### Sources
- https://tonal.com/products/tonal-2
- https://tonal.com/blogs/all/tonal-smart-view
- https://knowledge.tonal.com/s/article/Tonal-Smart-View
- https://vicon.com/resources/case-studies/tonals-vicon-system-underpins-the-smart-gym-revolution
- https://www.businesswire.com/news/home/20230410005314/en/Tonal-Raises-%24130M-in-New-Funding-and-Appoints-Krystal-Zell-as-New-CEO-As-it-Accelerates-its-Member-Focused-Strategy-for-Growth-and-Profitability
- https://frontofficesports.com/tonal-raises-130m-after-big-value-drop
- https://fortune.com/2023/02/12/tonal-seeks-fundraising-valuing-it-lower-after-failed-peloton-talks-as-home-fitness-industry-struggles/
- https://retaildive.com/news/tonal-names-new-ceo-darren-macdonald/726812
- https://athletechnews.com/tonal-launches-rental-program-first-major-move-under-new-ceo/

## Peloton Guide and Peloton IQ

**Tag: VERIFIED**

### What it is, customer, launch, status
- Guide: a TV-connected camera for strength classes with rep tracking and form feedback. Announced at $495, launched April 2022 at $295, cut to $195 within about a year. **Sales ended 30 July 2025**; existing owners keep functionality. Peloton wrote down $9.1M of Guide inventory in 2024.
- Peloton IQ: launched 1 October 2025 with the Cross Training Series. The Guide's camera function was folded into the "plus" machines (Bike+, Tread+, Row+), with a swivel screen for floor work. Active.

### How it works technically
- Built-in movement-tracking camera on Bike+, Tread+, Row+ (and Tread Vision): rep tracking, form feedback, suggested weights, self-paced strength, strength benchmarking. On-device vs cloud processing and privacy handling: not found. Accuracy claims and independent validation: not found.

### Business model and pricing
- Hardware: Cross Training Bike $1,695; Bike+ $2,695; Tread $3,295; Tread+ $6,695; Row+ $3,495.
- Membership (raised 1 Oct 2025): All-Access $49.99/month (was $44); App+ $28.99 (was $24); App One $15.99 (was $12.99).
- Flow: consumer -> Peloton (hardware one-time) + (All-Access recurring). Camera features are only on the most expensive tier of machine.

### Key features, strengths, weaknesses, reasons for failure (Guide)
- Guide failed as a standalone product: weak pre-launch interest (low email capture), repeated price cuts, inventory write-down, described as niche. No official reason given by Peloton; this is inference from pricing and commentary.
- IQ strength: bundles camera coaching into hardware people already buy for cardio.

### Lessons for a phone-only startup
- A camera-only strength accessory did not sell as a **paid add-on box** even at $195 with a large installed base. Peloton's answer was to embed it. A phone app has no box to sell, so the value must be obvious in the first session.
- Form feedback is now a marketing headline for the largest connected-fitness brand, which validates demand and raises the bar.

### Sources
- https://www.onepeloton.com/peloton-iq
- https://www.onepeloton.com/blog/what-is-peloton-iq
- https://www.onepeloton.com/en-AU/blog/peloton-iq-strength-training-features
- https://www.cbsnews.com/news/peloton-ai-product-line-revamp/
- https://www.axios.com/2025/10/01/peloton-cross-training-ai-bike
- https://www.engadget.com/general/peloton-cross-training-bike-tread-row-plus-machines-form-checking-cameras-rotating-screens-ai-price-launch-date-110042677.html
- https://www.techradar.com/health-fitness/exercise-equipment/peloton-revamps-loads-of-its-fitness-equipment-introduces-an-ai-powered-coaching-features-and-of-course-hikes-prices
- https://theclipout.com/peloton-guide-discontinued/
- https://www.pelobuddy.com/guide-sale-ending/
- https://techcrunch.com/2022/04/05/the-peloton-guide-is-now-available-for-295

## Lululemon Mirror / Lululemon Studio

**Tag: VERIFIED** (shut down)

### What it is, customer, launch, status
- Wall mirror with embedded display streaming classes. Lululemon bought Mirror for $500M in June 2020. **Hardware discontinued end of 2023**; Lululemon signed a five-year content partnership with Peloton (September 2023) and moved subscribers to Peloton content.

### How it works technically
- Display plus front camera used mainly for live trainer interaction. It was a content device; skeletal form tracking was not its core function. Accuracy claims: not applicable.

### Business model and pricing
- Hardware one-time + $39/month subscription. Rebranded Lululemon Studio in 2022 as a lower-cost membership adding partner-studio content.
- Flow: consumer -> Lululemon (hardware) + (subscription recurring).

### Reasons for failure
- $442.7M write-down reported in March 2023. CFO: holiday hardware sales "came in below expectations". Post-pandemic cooling of home fitness; user experience judged weaker than Peloton and Tonal; attempted sale found no buyer; CEO said it "didn't meet our expectations".

### Lessons for a phone-only startup
- Content on an expensive screen is not defensible. Mirror had no measurement layer, so nothing it did could not be done by a TV.
- A measurement-first product (pose, reps, tempo) is the opposite bet and is not exposed to the same substitution.

### Sources
- https://www.cbc.ca/lite/story/1.6980800
- https://connectthewatts.com/2023/10/03/lululemon-cancels-fitness-mirror/
- https://www.aol.com/finance/lululemons-ill-timed-mirror-acquisition-124822822.html
- https://www.fool.com/investing/2023/04/28/lululemon-athletica-debates-selling-mirror-fitness
- https://www.tipranks.com/news/lululemon-struggling-to-dispose-of-fitness-gadget-mirror

## FORME (Interactive Strength Inc., Nasdaq: TRNR)

**Tag: VERIFIED** (pivoted; parent has going-concern warning). Current consumer pricing not found.

### What it is, customer, launch, status
- Premium mirror (FORME Studio) and cable system (FORME Lift), launched about 2020-2021. Parent Interactive Strength now a roll-up of Wattbike, CLMBR, FORME and Ergatta, with FORME repositioned toward commercial, hospitality, golf and college settings.
- FY2025: revenue $11.5M (up 114%, mostly Wattbike, about 71% of revenue); net loss $24.0M; accumulated deficit $227.5M; about $4.4M cash against about $18.0M debt; **substantial doubt about going concern** stated in the 10-K.

### How it works technically
- Mirror display with cameras; marketed with AI and live trainers. Details of pose tracking, accuracy and validation: not found.

### Business model and pricing
- 2020 launch pricing: Studio at $110/month over 39 months; $39/month membership. Current pricing: not found. Now also B2B sales to commercial sites.
- Flow: consumer or facility -> FORME (hardware) + (membership recurring).

### Strengths, weaknesses
- Strong industrial design; weak unit economics; survival by acquisition rather than organic growth.

### Lessons for a phone-only startup
- A premium connected-strength brand ended up with a $227.5M accumulated deficit and a going-concern note. Hardware inventory and installation are the cost centres to avoid.

### Sources
- https://www.accessnewswire.com/newsroom/en/healthcare-and-pharmaceutical/trnr-reports-record-full-year-2025-results-driven-by-114-revenue-grow-1153594
- https://www.stocktitan.net/sec-filings/TRNR/10-k-interactive-strength-inc-files-annual-report-3c0b456f0ca7.html
- https://quartr.com/events/interactive-strength-inc-trnr-q4-2025_F1VkBk6n
- https://formelife.com/pages/commercial
- https://www.bloombergquint.com/pursuits/forme-fitness-mirror-uses-ai-live-trainers-for-at-home-workouts

## Speediance (Gym Monster 2, Votus phone-camera model)

**Tag: UNVERIFIED** (pricing varies by retailer and date; Votus details from one company update and one design blog)

### What it is, customer, launch, status
- Foldable digital-resistance home gym from a China-based maker, sold direct and through Best Buy, Walmart, Decathlon. Active and expanding into AI models (Votus, AEVIS agent) in 2026. Funding and revenue: not found.

### How it works technically
- Machine: motor-based resistance with velocity-based rep tracking.
- **Votus (2026): uses the user's phone camera, single view, for real-time movement recognition during Free Training, described as building a 3D read of motion and tracking rep speed and form.** Accuracy claims and independent validation: not found.

### Business model and pricing
- Hardware one-time; reviewers report **no mandatory subscription**. Gym Monster 2 prices seen: $2,771 (sale, US store, Nov 2026), $2,499 promo against $3,849 list, about $3,600 in older reviews.
- Flow: consumer -> Speediance (hardware one-time). Recurring revenue: not found.

### Strengths, weaknesses
- Strength: undercuts Tonal on price and drops the subscription; now adding phone-camera vision on top.
- Weakness: no recurring revenue line found; AI features are new and unproven.

### Lessons for a phone-only startup
- A hardware maker is adding the exact capability we plan (single phone camera, form plus rep speed) as a free feature. Expect phone-camera form tracking to become a commodity add-on for equipment brands; the standalone app must win on free-weight coverage and accuracy.

### Sources
- https://ca.speediance.com/blogs/news/whats-new-at-speediance-july-2026
- https://www.yankodesign.com/2026/09/23/speediance-built-the-home-gym-that-learns-your-body-like-a-coach-would/
- https://www.active.com/fitness/articles/speediance-ai-models-aevis-launch
- https://dupple.com/blog/speediance-gym-monster-2-review-2026
- https://www.garagegymreviews.com/speediance-vs-tonal
- https://www.t3.com/active/speediance-gym-monster-2-review

## Amp

**Tag: UNVERIFIED** (support pages conflict on subscription terms; funding and tech details not found)

### What it is, customer, launch, status
- Slim wall-mounted single-arm digital-resistance trainer, consumer. Active. Launch year, funding, revenue: not found.

### How it works technically
- Motor-based resistance with app-driven programming. Camera or pose tracking: not found.

### Business model and pricing
- Device $1,995 excluding tax (an earlier review cited $1,795). App subscription $23/month billed monthly with a 12-month commitment; one support page instead describes a complimentary first year. Conflict unresolved.
- Flow: consumer -> Amp (hardware one-time) + (app recurring).

### Strengths, weaknesses
- Cheaper and smaller than Tonal. Limited evidence on retention or measurement quality.

### Lessons for a phone-only startup
- The price floor for motorised strength hardware is still about $2,000; a phone app competes at a different order of magnitude.

### Sources
- https://ampfit.com/products/amp-device
- https://support.ampfit.com/en/articles/9977174-is-there-a-membership-fee-to-the-amp-app
- https://support.ampfit.com/en/articles/10383901-understanding-the-amp-device-price
- https://athletechnews.com/amps-ai-driven-at-home-fitness-gym-is-sleek-and-streamlined/

## Vitruvian (Trainer+)

**Tag: UNVERIFIED** (pricing from vendor pages via search; funding and 2026 status not confirmed)

### What it is, customer, launch, status
- Australian floor-platform digital-resistance trainer. Reviewed from 2023; still sold in 2026 per vendor pages. Funding, revenue: not found.

### How it works technically
- Motorised cables in a floor platform; load and rep sensing at the motor. Camera or pose tracking: not found.

### Business model and pricing
- Trainer+ $2,990 with 3 months All Access included. Membership $39/month, or $374 for one year, or **$1,190 lifetime**.
- Flow: consumer -> Vitruvian (hardware one-time) + (membership recurring or one-time lifetime).

### Strengths, weaknesses
- Portable, no installation. No visual form feedback found.

### Lessons for a phone-only startup
- A lifetime membership tier is an interesting pricing device for users with subscription fatigue.

### Sources
- https://vitruvianform.com/acnjum
- https://knowledge.vitruvianform.com/support/all-access-membership
- https://www.vitruvianform.com/collections/all
- https://techcrunch.com/2023/01/16/vitruvian-trainer-plus-review/

## WHOOP Strength Trainer and Apple Watch strength tracking

**Tag: UNVERIFIED** (WHOOP-Motra deal and MotionTrace reported by several outlets in December 2026 but one outlet says it was not officially announced; WHOOP prices from a third-party summary; native Apple Watch rep counting not confirmed)

### What it is, customer, launch, status
- WHOOP Strength Trainer launched April 2023: quantifies "muscular load" of lifting. Active.
- December 2026 reports: WHOOP acquired Motra (an Apple Watch app that identifies exercises and counts reps from wrist motion) and announced **MotionTrace**, automatic set and rep counting, due February 2027, WHOOP-only. One report says 62.5% of WHOOP members logged strength training in 2026.
- Apple Watch: records strength workouts; one 2026 review states it does not natively count reps or estimate lifting load. Native rep counting in current watchOS: not found.

### How it works technically
- Wrist accelerometer and gyroscope estimate rep speed and intensity, combined with logged exercises and weights. No camera. Cannot see posture or bar path. Independent accuracy testing: not found.

### Business model and pricing
- WHOOP: device included in a recurring membership. Third-party summary lists One $199/year, Peak $239/year, Life $359/year (not confirmed on whoop.com).
- Flow: consumer -> WHOOP (membership recurring, hardware bundled).

### Strengths, weaknesses
- Strength: passive, always worn, no setup. Weakness: a wrist sensor cannot assess form or safety, and struggles with lower-body lifts where the wrist does not move.

### Lessons for a phone-only startup
- Wearables are moving to automatic rep counting. Rep counting alone will not differentiate; **form and joint-angle feedback is what a camera can do and a wrist cannot**.
- Integration target: write sets and reps to Apple Health so we complement rather than compete with the watch.

### Sources
- https://www.whoop.com/je/en/thelocker/how-whoop-measures-muscular-load
- https://9to5mac.com/2023/04/25/whoop-fitness-tracker-muscular-load-tracking/
- https://athletechnews.com/whoop-acquires-motra-startup-that-uses-ai-to-automatically-track-strength-training/
- https://insider.fitt.co/whoop-automates-strength-training-acquires-motra/
- https://www.unite.ai/whoop-unveils-motiontrace-after-acquiring-ai-startup-motra/
- https://the5krunner.com/2026/10/29/whoop-motra-apple-watch/
- https://gainframe.app/blog/whoop-vs-apple-watch/

---

# Segment B — Velocity-based training (VBT) tools

## Perch (now Catapult)

**Tag: VERIFIED** (acquired). Per-rack price not public.

### What it is, customer, launch, status
- Rack-mounted 3D camera that tracks barbell velocity, power and bar path with no wearable. MIT spinout founded 2017. Customers: pro and college weight rooms.
- **Acquired by Catapult (ASX: CAT), announced 5 June 2025.** Reported US$18M base (US$3M cash, remainder shares in four tranches) and up to US$28M with earn-out; one outlet reports US$15M. Prior funding: $4M round in 2022, $6M total.
- Perch P2 announced February 2026: portable, works beyond the rack and in bright sunlight.

### How it works technically
- Small 3D (depth) camera strapped to the rack, tablet display, cloud dashboard. Independent validation: Weakley et al. 2023 (J Strength Cond Res), 16 subjects, back squat and bench press against 3D motion capture: mean velocity bias -0.01 to 0.01 m/s; peak velocity underestimated by 0.08-0.12 m/s in squat. Judged valid and reliable.

### Business model and pricing
- "Hardware-as-a-Service": hardware, software, service, upgrades and replacements in one annual fee. Tiers named Plan / Evaluate / Train with Standard / Professional / Championship levels. Dollar figures: not found (quote only).
- Flow: team or school -> Catapult (annual contract, recurring, per rack or per site).

### Strengths, weaknesses
- Strengths: zero athlete friction, peer-reviewed validity, institutional sales. Weaknesses: fixed to a rack, institution-only price point, no consumer product.

### Lessons for a phone-only startup
- Camera-based VBT with **depth** has published validity; phone RGB-only VBT does not yet match it (see Metric). Velocity claims need a validation study before marketing.
- The exit was modest (US$18M-$28M) after eight years: the team market is small. Consumer or prosumer scale is where a phone app must aim.

### Sources
- https://www.catapult.com/blog/perch-is-acquired-by-catapult
- https://insider.fitt.co/catapult-sports-acquires-weight-room-analytics-platform-perch/
- https://www.capitalbrief.com/briefing/catapult-buys-mit-spinout-perch-for-28m-c8620913-8fb3-40cd-a443-b61ef6e31dd0/
- https://businessnewsaustralia.com/articles/catapult-group-lends-weight-to-growth-strategy-with--43m-deal-for-us-sports-tech-perch.html
- https://www.fool.com.au/2025/06/05/this-asx-tech-stock-is-hitting-a-record-high-on-acquisition-news
- https://www.prnewswire.com/news-releases/catapult-launches-perch-p2-next-generation-athlete-performance-solution-302676622.html
- https://www.catapult.com/blog/the-perch-pricing-model
- https://pubmed.ncbi.nlm.nih.gov/35947514/
- https://www.athleticbusiness.com/industry-press-room/press-release/15301427/perch-raises-4-million-funding-round

## Metric VBT (Metric Lift)

**Tag: UNVERIFIED** (current prices: metric.coach unreachable; App Store figures undated). Validation studies VERIFIED.

### What it is, customer, launch, status
- iPhone app that measures barbell velocity from the phone camera alone. The closest VBT analogue to our concept. Active; now a family of apps (Lift, Sprint, Jump) plus Teams. Funding, revenue: not found.

### How it works technically
- Phone camera, 2D barbell/plate tracking, on-device. Independent validation is mixed:
  - PeerJ 2024 (24 participants, vs Vicon): detected over 95% of reps, but mean-velocity agreement poor to moderate, wide limits of agreement, "significant accuracy concerns for practical use".
  - PLOS ONE 2024 (powerlifting lifts vs linear transducer): not comparable to the transducer except in the bench press.
  - A systematic review of smartphone VBT apps rated Metric as acceptable on validity and reliability under its criteria.
  - Company claims it matches or exceeds traditional devices under normal conditions (not independent).

### Business model and pricing
- Freemium. Basic free with unlimited sets. Pro covers one app; Ultra bundles all three. App Store shows $109.99 and $129.99 annual tiers (undated). Legacy figures of about $9.99-$12.99/month and about $95/year reported by an aggregator. Teams plan exists; price not found.
- Flow: lifter -> Apple -> Metric (subscription recurring, Apple takes its commission); coach or team -> Metric (Teams plan).

### Strengths, weaknesses
- Strengths: zero hardware, generous free tier, clear niche. Weaknesses: velocity accuracy contested in peer review; tracks the bar, not the body, so no form or safety feedback.

### Lessons for a phone-only startup
- **Rep detection from a phone is reliable (over 95%); velocity from a phone is the weak point.** Lead with reps, tempo and form; present velocity with stated error bands until validated.
- Annual pricing near $100-$130 is the proven ceiling for a single-purpose phone lifting tool.

### Sources
- https://peerj.com/articles/17789
- https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11575817/
- https://apps.apple.com/us/app/metric-vbt/id1595510857
- https://www.metric.coach/pricing
- https://metric.coach/docs/subscriptions
- https://www.metric.coach/teams

## GymAware (RS / FLEX)

**Tag: UNVERIFIED** (hardware prices not found; software prices from a reseller)

### What it is, customer, launch, status
- The reference linear position transducer (RS) and a laser-based barbell unit (FLEX). Elite sport and research. Active; distributed with VALD Performance. Launch year, revenue: not found.

### How it works technically
- RS: tethered cable encoder. FLEX: optical/laser unit on the bar sleeve. Widely used as the criterion device in validation studies of other products. Specific accuracy figures: not found in this session.

### Business model and pricing
- Hardware one-time (a secondary source puts it near $2,000; not confirmed) + cloud licence recurring: Cloud Teams $545, Cloud Pro $1,095 (reseller list, range $325-$1,095). UK App Store shows a yearly cloud in-app purchase at GBP 259.99.
- Flow: team or coach -> GymAware/reseller (hardware one-time) + (cloud licence annual).

### Strengths, weaknesses
- Gold-standard trust. Expensive, tethered, one bar at a time.

### Lessons for a phone-only startup
- GymAware is the device to validate against. A published comparison with GymAware or Vicon is the credential coaches look for.

### Sources
- https://valdperformance.com/products/gymaware
- https://store.simplifaster.com/?p=34644
- https://apps.apple.com/gb/app/gymaware/id919006664
- https://rowingstronger.substack.com/p/velocity-based-strength-training

## Vitruve

**Tag: UNVERIFIED** (prices from vendor shop and a reseller; billing periods not always stated)

### What it is, customer, launch, status
- Spanish linear encoder for VBT, marketed as "powering the world's best teams since 2017". Active.

### How it works technically
- Tethered linear encoder to phone/tablet app over Bluetooth. Validation figures: not found in this session.

### Business model and pricing
- Encoder $447 one-time; vendor says no subscription is required for individual use. Teams app subscription listed at $380 (billing period not stated). Reseller annual tiers from $0 to $7,800 (Basic $590, Elite $2,900). Optional insurance $97/year.
- Flow: individual -> Vitruve (hardware one-time); team -> Vitruve (hardware + annual software tier).

### Strengths, weaknesses
- Cheaper than GymAware, clear individual/team split. Still a tether on the bar.

### Lessons for a phone-only startup
- The "free for individuals, paid for teams" split is the standard VBT pattern and maps well to a B2C app with a later coach tier.

### Sources
- https://vitruve.fit
- https://shop.vitruve.fit/products/vitruve-encoder
- https://shop.vitruve.fit/products/suscripcion-teams
- https://store.simplifaster.com/product-category/vitruve/

## OVR Velocity

**Tag: VERIFIED** (price and no-subscription claim from manufacturer page)

### What it is, customer, launch, status
- Low-cost VBT unit sold direct and via Rogue. Individuals and small gyms. Active. Launch year, funding: not found.

### How it works technically
- Small unit attached to the bar measuring displacement; app display. Sensor type detail and independent validation: not found.

### Business model and pricing
- $249 one-time (seen at $224 on promotion). **No subscription for device or app.**
- Flow: lifter -> OVR (hardware one-time). No recurring revenue.

### Strengths, weaknesses
- Cheapest credible hardware route to velocity. No form analysis, bar-only.

### Lessons for a phone-only startup
- $249 with no subscription is the consumer price anchor for velocity. A subscription app priced above about $100/year for velocity alone will be compared with this.

### Sources
- https://ovrperformance.com/products/ovr-velocity
- https://ovrperformance.com/pages/ovr-velocity
- https://www.roguefitness.com/ovr-velocity

## RepOne, and Eleiko / Enode sensor bars

**Tag: UNVERIFIED** (RepOne prices from an undated secondary source; "Eleiko Prime" as a product name was not found)

### What it is, customer, launch, status
- RepOne: tethered "3D Motion Tracker" for barbell velocity and path with RepOne Personal and Station apps. App listing shows an update dated 2026-05-31, suggesting it is maintained. Company news for 2026: not found.
- Eleiko: no product called "Eleiko Prime" was found. Eleiko's velocity offering is the **Bar Sensor Kit made with Enode (formerly Vmaxpro)**: two sensors inside the sleeves of sensor-ready bars, data to the Enode app.

### How it works technically
- RepOne: tethered encoder with angle sensing. Enode: inertial sensors in or on the bar. Validation figures: not found in this session.

### Business model and pricing
- RepOne: device reported at $399; one subscription tier reported at $99/month or $999/year (undated secondary source).
- Eleiko/Enode: Bar Sensor Kit $829 at one retailer (requires a compatible Eleiko bar). Enode app free; Enode Pro+ paid for coaches; software licences $399-$1,599 at a reseller.
- Flow: lifter or facility -> vendor (hardware one-time) + optional (coach software recurring).

### Strengths, weaknesses
- Sensor-in-bar is invisible to the athlete. Locks the buyer into a bar brand.

### Lessons for a phone-only startup
- Equipment makers are embedding sensors. A phone app should plan to **ingest** such data (Bluetooth) rather than compete with it; the camera adds the body, the sensor adds the bar.

### Sources
- https://apps.apple.com/app/id1496454046
- https://rowingstronger.substack.com/p/velocity-based-strength-training
- https://eleiko.com/en/eleiko-sensor-barbell
- https://eleiko.com/en/equipment/bars/3085286-eleiko-bar-sensor-kit
- https://store.simplifaster.com/product/enode-eleiko-bar-sensor-kit

---

# Segment C — Pose-estimation SDK and API vendors

## Apple Vision (3D body pose) and ARKit body tracking

**Tag: VERIFIED** for availability and joint count; device limits and LiDAR dependence not confirmed (developer.apple.com unreachable)

### What it is, customer, launch, status
- First-party iOS frameworks. Vision 2D body pose (iOS 14+). **Vision 3D body pose, `VNDetectHumanBodyPose3DRequest`, iOS 17 / macOS 14 / visionOS 1** (WWDC23), with a newer Swift `DetectHumanBodyPose3DRequest` / `HumanBodyPose3DObservation` API. ARKit `ARBodyTrackingConfiguration` since iOS 13, rear camera. Active.

### How it works technically
- Vision 3D: 17 joints, positions in metres relative to a root (hip) joint, estimated body height, camera-origin transform. Runs on-device. Whether depth/LiDAR is required or only improves scale, and the per-frame person limit: not confirmed.
- ARKit: 3D skeleton via rear camera with world tracking; supported-device list not confirmed (check `isSupported` at runtime).
- Accuracy: Apple publishes no joint-error figures found in this session. Independent validation: not found.

### Business model and pricing
- Free with the Apple Developer Program. No per-user fee, no MAU cap. Apple takes its usual App Store commission on subscriptions.
- Flow: developer -> Apple (annual developer fee); end user -> Apple -> developer (subscription).

### Strengths, weaknesses
- Strengths: zero licence cost, on-device privacy, tuned to Apple silicon, depth-aware on Pro phones. Weaknesses: iOS only; 17 joints (no feet/hands detail in 3D); no exercise logic, rep counting or form rules included; accuracy undocumented.

### Lessons for a phone-only startup
- For an iPhone-first product this is the default build path: free, private, and already 3D. The work we would own is the exercise layer (rep segmentation, form rules, multi-angle fusion), which is also the defensible part.

### Sources
- https://developer.apple.com/documentation/vision/vndetecthumanbodypose3drequest
- https://developer.apple.com/videos/play/wwdc2023/111241/
- https://developer.apple.com/documentation/vision/humanbodypose3dobservation
- https://developer.apple.com/documentation/arkit/arbodytrackingconfiguration

## Google MediaPipe Pose Landmarker (BlazePose), ML Kit Pose Detection, MoveNet

**Tag: VERIFIED** for model facts; model-weight licence terms and ML Kit terms not confirmed

### What it is, customer, launch, status
- Open tooling from Google. BlazePose/MediaPipe Pose (2020), MoveNet (2021), ML Kit Pose Detection (built on BlazePose). All active and documented in 2026.

### How it works technically
- MediaPipe Pose Landmarker: 33 landmarks with image and world (3D-ish) coordinates, documented iOS, Android, web and Python paths, on-device.
- MoveNet: 17 keypoints, Lightning (192 px input, latency) and Thunder (256 px, accuracy), 30+ FPS on modern phones.
- Depth from a single RGB view is inferred, not measured. Accuracy against motion capture: not gathered in this session.

### Business model and pricing
- Free. MediaPipe code samples are Apache 2.0; the licence of the BlazePose model weights and MoveNet weights should be read on the model cards before shipping (not confirmed here). ML Kit pricing/terms: not found.
- Flow: none (no money changes hands).

### Strengths, weaknesses
- Strengths: cross-platform, 33 landmarks include feet and hands, large community, underlies several commercial SDKs (QuickPose bundles MediaPipe). Weaknesses: single-view depth is weak; no exercise logic; Google has a history of reorganising these libraries.

### Lessons for a phone-only startup
- Several "proprietary" SDKs are wrappers on MediaPipe. Paying for one buys the exercise layer and support, not a better base model.
- Keep the pose backend behind an interface so Apple Vision and MediaPipe can be swapped and benchmarked.

### Sources
- https://developers.google.com/edge/mediapipe/solutions/vision/pose_landmarker
- https://github.com/google-ai-edge/mediapipe/blob/master/docs/solutions/pose.md
- https://research.google/blog/on-device-real-time-body-pose-tracking-with-mediapipe-blazepose/
- https://www.tensorflow.org/hub/tutorials/movenet
- https://blog.tensorflow.org/2021/05/next-generation-pose-detection-with-movenet-and-tensorflowjs.html

## Sency (SencyMotion SDK)

**Tag: UNVERIFIED** (funding totals conflict; no price list found; HQ conflicting)

### What it is, customer, launch, status
- Israeli B2B motion-tracking SDK for fitness and health apps, founded 2019. Appears active (live documentation site). Funding: $6.3M, $6.5M and $11.5M all reported by different aggregators; last confirmed round a March 2022 seed; a March 2024 round is mentioned by one source.

### How it works technically
- On-device SDK using the phone camera; no extra hardware. 2D vs 3D, joint count, accuracy claims and independent validation: not found.

### Business model and pricing
- **Licensed per monthly active user of the SDK** (only users who actually use the SDK in the month are billed). Unit price: not found.
- Flow: app developer -> Sency (recurring, per active user); end user -> app developer.

### Strengths, weaknesses
- Usage-aligned pricing is developer-friendly at small scale. Opaque price; small, lightly funded vendor is a dependency risk.

### Lessons for a phone-only startup
- Per-MAU SDK pricing scales with our success and compresses margin exactly when we grow. Model this cost before choosing "buy".

### Sources
- https://sency-motion-sdk.document360.io/docs
- https://www.cbinsights.com/company/sency
- https://www.caplight.com/company/sency
- https://app.dealroom.co/companies/sency_1/team

## QuickPose

**Tag: UNVERIFIED** (pricing page unreachable; last listed release appears old)

### What it is, customer, launch, status
- iOS SDK that packages pose detection with ready-made features (rep counters, range of motion). Target: indie and small-team iOS developers. Status unclear: the most recent release surfaced was v1.2.5 from October 2023. Funding: not found.

### How it works technically
- **Bundles Google MediaPipe** as its core pose module; Swift API on top. On-device. Accuracy claims: not found.

### Business model and pricing
- Free SDK key from the developer portal, "usage limits may apply"; keys are tied to an app bundle ID. Paid tiers and prices: not found.
- Flow: developer -> QuickPose (presumably recurring above the free limit; not confirmed).

### Strengths, weaknesses
- Fastest route to a demo. Adds a third-party key check and a small vendor between us and an open-source model.

### Lessons for a phone-only startup
- Useful for a prototype spike; not a foundation. The underlying model is free.

### Sources
- https://www.github.com/quickpose/quickpose-ios-sdk
- https://www.github.com/quickpose/quickpose-ios-sdk/releases
- https://www.github.com/quickpose/example-ios-range-of-motion

## VAY Sports

**Tag: VERIFIED** for the acquisition; current status of the technology UNVERIFIED

### What it is, customer, launch, status
- ETH Zurich spin-off (R&D from 2018, incorporated 2019) offering camera-based motion analysis and real-time coaching as a B2B API. **Acquired by Nautilus Inc., announced 2 September 2021; terms not disclosed.** Intended for the JRNY platform.
- Nautilus renamed itself BowFlex, filed Chapter 11 in March 2024 and sold its assets to Johnson Health Tech for $37.5M. Whether VAY's technology is still developed or offered: not found. No longer available as an independent SDK.

### How it works technically
- Computer vision plus biomechanical models on camera video; JRNY used it for motion tracking with SelectTech dumbbells. Accuracy: not found.

### Business model and pricing
- Before acquisition: B2B licensing (prices not found). After: embedded in a hardware maker's subscription app.
- Flow: (historic) fitness brand -> VAY (licence); then Nautilus -> VAY shareholders (one-time acquisition).

### Strengths, weaknesses, what happened
- Strong research pedigree. The acquirer went bankrupt within three years, and JRNY's goal of 2 million subscribers by 2026 was never reached.

### Lessons for a phone-only startup
- **Vendor risk is real**: an SDK supplier can be bought and removed from the market overnight. Any "buy" decision needs an exit plan to an open model.
- A typical outcome for pose-tech startups is an acqui-hire by an equipment brand, not a standalone business.

### Sources
- https://www.businesswire.com/news/home/20210902005218/en/Nautilus-Inc.-Announces-Acquisition-of-VAY-A-Leader-in-Motion-Technology
- https://venturekick.ch/VAY-gets-acquired-by-Nautilus-Inc
- https://startupticker.ch/en/news/nautilus-acquires-vay-to-enable-personalized-work-out-experiences
- https://www.businesswire.com/news/home/20240304359573/en/bowflex-inc.-files-for-voluntary-chapter-11-protection-and-reaches-stalking-horse-agreement-to-facilitate-sale
- https://www.axios.com/2024/03/05/bowflex-bankruptcy-nautilus-schwinn-chapter-11
- https://insider.fitt.co/bowflex-files-bankruptcy-sells-assets/

## asensei

**Tag: UNVERIFIED** (no 2025-2026 information found; may be dormant)

### What it is, customer, launch, status
- "Connected Coaching" developer platform (asensei.ai, launched 2021) with a cross-platform SDK for 3D pose from a single camera or from sensor-embedded apparel. B2B for fitness and physical-therapy brands. Latest confirmed news: $2.2M seed in June 2021 (total then $5.1M) and a SeventySix Capital investment in July 2022. Aggregator totals range $5.1M-$8.9M. Status after 2022: not found.

### How it works technically
- Monocular camera 3D pose or connected apparel; real-time technique feedback. Accuracy claims: not found.

### Business model and pricing
- B2B SDK/API licensing. Prices: not found.
- Flow: fitness brand -> asensei (licence, presumably recurring).

### Strengths, weaknesses
- Early mover on technique coaching (rowing). Small raise, no visible recent activity.

### Lessons for a phone-only startup
- The pure-play coaching SDK category has not produced a scaled company; small rounds, then silence or acquisition.

### Sources
- https://prnewswire.com/news-releases/asensei-introduces-asenseiai-a-developer-platform-to-add-connected-coaching-to-any-sport-or-fitness-product-301324779.html
- https://www.finsmes.com/2021/06/asensei-raises-2-2m-in-funding.html
- https://www.cbinsights.com/company/asensei
- https://seventysix-capital.squarespace.com/news-all/2022/7/20/seventysix-capital-invests-in-asensei

---

# Segment D — Digital musculoskeletal (MSK) and physio with camera motion tracking

## Hinge Health (TrueMotion)

**Tag: VERIFIED** (public company filings). Per-member dollar prices not found.

### What it is, customer, launch, status
- Largest digital MSK provider. Customers: self-insured employers and health plans; members use it at no personal cost. **IPO on NYSE 21 May 2025 at $32/share, raising $437M.** Active.
- Revenue: $390.4M (2024); $587.9M (2025, +51%). 2026 guidance raised at Q2 to $856M-$860M.

### How it works technically
- TrueMotion launched 2023: phone-camera computer vision giving real-time exercise feedback, on the member's own phone or tablet, with **no shipped tablet or wearable required**. Company materials describe "more than 100 anatomical landmarks" in one article and a 37-keypoint pose estimator in an engineering benchmark post (inconsistent). 3D pose estimation; engineering post (March 2026) describes on-device operation and handling of out-of-frame body parts. October 2025: Movement Analysis (joint angles, symmetry, endurance). Independent validation: not found (company benchmarks only).

### Business model and pricing
- B2B2C. Employer or health plan pays; often billed through medical claims, so the cost sits in the medical budget. Clients pay only for members who enrol and engage. Two schemes: annual per-member subscription (billed whole or by milestones), or engagement-based (annual platform fee per engaged member plus a fee per completed session). In 2024, 3.4% of eligible lives engaged. Dollar amounts: not found.
- Flow: employer/health plan -> Hinge (recurring, per engaged member, often via claims); member -> nothing.

### Strengths, weaknesses
- Strengths: payer-funded, so no consumer price resistance; scale funds a serious CV team; clinical framing. Weaknesses: long enterprise sales cycles; rehab movements, not loaded barbell lifts.

### Lessons for a phone-only startup
- **The best-funded camera-tracking business in the world does it with the user's own phone and no hardware.** This is the strongest proof that phone-only is viable at scale.
- The money is in a payer, not the user. A later B2B channel (employers, insurers, physio clinics, gyms) deserves a place on the roadmap.
- Staying on the "fitness and wellness" side of the line avoids medical-device regulation (see Exer).

### Sources
- https://www.hingehealth.com/resources/articles/truemotion-turning-a-phone-camera-into-a-3d-motion-lab/
- https://hingehealth.com/computer-vision
- https://rnd.hingehealth.com/blog/seeing-what-isnt-there-3d-pose-estimation
- https://ir.hingehealth.com/news/news-details/2025/Hinge-Health-unveils-new-AI-powered-care-tools/default.aspx
- https://www.sec.gov/Archives/edgar/data/1673743/000119312525051004/d829170ds1.htm
- https://www.fiercehealthcare.com/digital-health/hinge-health-projects-2026-revenue-hit-732m-buoyed-strong-growth-investments-ai
- https://www.businesswire.com/news/home/20260804672898/en/
- https://www.bioworld.com/articles/720269-hinge-health-rings-nyse-bell-as-ipo-raises-437m
- https://hospitalogy.com/articles/2025-03-14/hinge-health-s1-breakdown/

## Sword Health

**Tag: VERIFIED** for funding, Kaia deal and pricing structure; revenue figure and price caps from third parties

### What it is, customer, launch, status
- AI-led digital physical therapy (Thrive), pelvic health (Bloom), movement (Move) and more. Employers and health plans. Go-to-market from 2020. Active, private.
- June 2025: $40M at a $4B valuation, IPO deferred to at least 2028. **January 2026: acquired Kaia Health for up to $285M**; reported to be seeking about $500M more. 2025 revenue reported at $240M by CB Insights (not company-confirmed).

### How it works technically
- Members receive a kit: tablet, stand and motion sensors (some kits include wearable sensors); the tablet gives real-time feedback, with an AI care layer and human clinicians reviewing. Camera-only vs sensor split by programme: not confirmed. Independent validation of tracking accuracy: not found.

### Business model and pricing
- B2B2C with **"Outcome Pricing"** (announced September 2024): half the fee due after onboarding or first session, half only when a measurable member outcome is achieved. A third-party listing gives caps of $1,000 per member per year (Thrive, Bloom) and $500 (Move); not company-confirmed.
- Flow: employer/health plan -> Sword (per enrolled member, 50% on start + 50% on outcome); member -> nothing. Sword bears kit and logistics cost.

### Strengths, weaknesses
- Outcome-linked pricing is a strong sales argument. Shipping and recovering tablets is a cost and friction that Hinge publicly criticises.

### Lessons for a phone-only startup
- Pay-on-outcome is transferable in spirit: guarantees or refunds tied to measured progress are credible when the product itself measures.
- Shipped hardware is now seen as a disadvantage even in a segment that can afford it.

### Sources
- https://techcrunch.com/2025/06/17/sword-health-nabs-40m-at-4b-valuation-pushes-ipo-plans-to-at-least-2028
- https://swordhealth.com/newsroom/outcome-pricing
- https://swordhealth.com/digital-therapy
- https://swordhealth.com/newsroom/sword-acquires-kaia-health
- https://www.bloomberg.com/news/articles/2026-01-28/sword-buys-kaia-health-plans-fresh-500-million-funding-round
- https://www.cbinsights.com/company/sword-health/financials
- https://www.g2.com/products/sword-health/pricing

## Kaia Health

**Tag: VERIFIED** (acquired)

### What it is, customer, launch, status
- Munich-based digital therapy for back pain, MSK and COPD. **Acquired by Sword Health, announced 28 January 2026, cash and shares worth up to $285M.** Sword replaces Kaia's MSK product in the US; Kaia continues in Germany, where it is reimbursed as a prescription digital health application covering more than 70 million insured people.

### How it works technically
- "Motion Coach": **camera of the member's own smartphone or tablet**, tracking dozens of body keypoints for real-time correction. Independent-ish validation: a JMIR study of 24 hip/knee osteoarthritis patients found agreement between the app and physiotherapists on exercise corrections was moderate to substantial and no worse than agreement among physiotherapists themselves (funded by the state of Bavaria; Kaia staff were co-authors).

### Business model and pricing
- Germany: statutory insurers reimburse on prescription; free to the patient. Reimbursement amount: not found. US (before acquisition): employers and health plans.
- Flow: insurer/employer -> Kaia (per prescription or per member); patient -> nothing.

### Strengths, weaknesses
- First to show phone-only correction comparable to a physiotherapist in a published study. Sub-scale in the US against Hinge and Sword, hence the sale.

### Lessons for a phone-only startup
- The validation design is a template: compare app corrections with expert corrections and report inter-rater agreement. It is cheaper than a motion-capture lab study and persuasive to clinicians and coaches.
- Regulated reimbursement can be a market in itself (Germany), but requires medical-device status.

### Sources
- https://kaiahealth.com/newsroom/press-releases/kaia-health-joins-sword-health/
- https://www.fiercehealthcare.com/ai-and-machine-learning/sword-health-buys-kaia-health-285m-deal-expand-its-footprint-us-germany
- https://www.balderton.com/news/kaia-health-acquired-by-sword-health/
- https://www.mobihealthnews.com/news/digital-msk-therapy-tool-kaia-gives-equally-reliable-exercise-recommendations-physiotherapists
- https://prnewswire.com/news-releases/kaia-health-becomes-worlds-most-broadly-covered-back-pain-offering-after-gaining-approval-for-prescription-in-germany-301760920.html

## Exer (Exer AI / Exer Health / Exer Scan)

**Tag: VERIFIED** for the FDA warning letter; pricing and current funding UNVERIFIED

### What it is, customer, launch, status
- Denver company offering camera-based motion capture for clinicians (Exer Scan) and a patient app (Exer Health). Customers: clinics, PT practices, health systems; Mayo Clinic deployment reported. Active, with scaled-back claims. Funding: $11.55M over 8 rounds per CB Insights, latest $6.5M in November 2022.
- **FDA warning letter dated 10 February 2025** after an October 2024 inspection: Exer Scan was listed as a class II 510(k)-exempt "measuring exercise equipment" device but was marketed to screen, diagnose and treat MSK and neurological disorders (site headline: "Use Clinical AI to Diagnose and Treat MSK Disorders"). FDA also cited missing design controls.

### How it works technically
- Single camera of a smartphone, tablet or laptop; AI joint-motion and range-of-motion capture. Accuracy claims and independent validation: not found.

### Business model and pricing
- B2B to providers. Directories variously describe it as free to providers or freemium with paid enterprise tiers; no official price found.
- Flow: clinic/health system -> Exer (presumably recurring SaaS; not confirmed); clinics may bill payers for remote monitoring (not confirmed).

### Strengths, weaknesses
- Low-friction capture in clinic. Regulatory overreach damaged credibility.

### Lessons for a phone-only startup
- **Words like "diagnose", "treat", "screen" or "prevent injury" can turn a fitness app into an unapproved medical device.** Our copy must stay with form, technique, training and general wellness, and a regulatory review of marketing language belongs in the launch checklist.

### Sources
- https://www.fda.gov/inspections-compliance-enforcement-and-criminal-investigations/warning-letters/exer-labs-inc-699218-02102025
- https://www.bioworld.com/articles/718892-marketing-claims-trip-up-maker-of-a-510k-exempt-exercise-system
- https://insights.citeline.com/medtech-insight/medtech-insight/ai-based-screening-tool-for-musculoskeletal-issues-gets-us-fda-warning-letter-EJG5SO5GQBB7RMR43UOX7F74G4
- https://www.mobihealthnews.com/news/exclusive-exer-ai-expands-partnership-mayo-clinic-clinical-deployment
- https://www.cbinsights.com/company/exerai/financials
- https://apps.apple.com/app/id1505858367

## Kemtai (Kemtai Care, B2B platform)

**Tag: UNVERIFIED** (pricing on request; funding amounts undisclosed; validation report cited but not retrieved)

### What it is, customer, launch, status
- Israeli computer-vision exercise platform. Began with a consumer fitness web app (about $40/month in an older review), **pivoted to B2B digital physical therapy**: Kemtai Care clinician portal plus REST API, embeddable components and white-label options. Customers listed: RIIP REPS, Recovery One, Clever Health. Active per 2026 directory checks. Investors listed: AlleyCorp (round dated November 2021), Axon Fund; amounts not disclosed.

### How it works technically
- Ordinary webcam or phone camera in the browser; library of more than 2,000 exercises and variations with real-time corrective feedback. A March 2025 accuracy report at ALYN Hospital compared it with a marker-based system; results not retrieved.

### Business model and pricing
- B2B SaaS and white-label licensing; price on request, no free plan.
- Flow: clinic/digital-health company/fitness app -> Kemtai (recurring licence); end patient -> the customer, not Kemtai.

### Strengths, weaknesses
- Very large exercise library and browser delivery. Consumer product did not sustain; moved to B2B.

### Lessons for a phone-only startup
- A consumer camera-fitness app at $40/month did not hold; the company found revenue selling the engine to others. Keep our pose and exercise engine modular enough to license later.
- Breadth of exercise library is a real asset and takes years; start narrow (main barbell and dumbbell lifts) and deep.

### Sources
- https://www.itechguides.com/products/kemtai/
- https://www.cbinsights.com/company/kemtai/financials
- https://www.cbinsights.com/company/kemtai/customers
- https://www.alyn.org/Kemtai-more-info
- https://www.tomsguide.com/au/reviews/kemtai-app

## Uplift Labs (Uplift Capture)

**Tag: UNVERIFIED** (pricing not found; funding totals conflict)

### What it is, customer, launch, status
- **Two iPhones or iPads on tripods** produce markerless 3D motion capture with cloud analytics for sport technique (baseball, golf, basketball). Customers reported: GOLFTEC, the NBA, several MLB teams, 15 academies and universities. Active; a round of about $2.9M reported October 2025. Totals reported between $8.5M and $11.39M.

### How it works technically
- Two synchronised iOS devices at different angles, triangulated 3D kinematics, cloud processing, reports to coaches. Accuracy claims and independent validation: not found in this session.

### Business model and pricing
- B2B to teams, academies and coaches; capture app free to download, analysis by paid plan. Prices: not found.
- Flow: team/academy/coach -> Uplift (recurring licence); athlete -> usually nothing.

### Strengths, weaknesses
- Closest existing product to our **multi-angle phone tripod** concept, proven with elite customers. Needs two devices and calibration; sport-swing focus, not weight training; B2B price point.

### Lessons for a phone-only startup
- Two-phone 3D capture is commercially proven, but the buyer so far is an institution. For consumers, one phone must work well and a second angle should be an optional upgrade (second device, or re-shoot from another angle).
- Study their calibration and sync flow before designing ours.

### Sources
- https://apps.apple.com/us/app/id1501907981
- https://insider.fitt.co/uplift-labs-co-founder-ceo-sukemasa-kabayama/
- https://news.crunchbase.com/health-wellness-biotech/exclusive-uplift-labs-picks-up-3m-seed-to-improve-human-movement
- https://www.cbinsights.com/company/uplift-labs/financials
- https://app.fundz.net/companies/uplift-labs

## DARI Motion and OpenCap

**Tag: DARI UNVERIFIED** (listed as "Acquired" by one aggregator, acquirer not found); **OpenCap VERIFIED** for papers, licence terms not confirmed

### What it is, customer, launch, status
- DARI Motion (Scientific Analytics, Kansas): multi-camera markerless 3D motion capture for clinics, sports medicine and the military. FDA 510(k) K180880 cleared 7 March 2019, described as the first markerless motion-analytic system cleared. CB Insights lists stage "Acquired"; acquirer, date and pricing: not found.
- OpenCap (Stanford): open-source, cloud-based 3D kinematics **and dynamics** from two or more smartphones, published 2023. **OpenCap Monocular** (University of Utah, preprint March 2026): single smartphone video. Research tool, free to use.

### How it works technically
- DARI: fixed array of off-the-shelf cameras and a Linux computer; FDA submission reported no statistically significant differences in clinically relevant joint angles against a marker-based system.
- OpenCap: two iPhones on tripods, calibration board, cloud processing, musculoskeletal simulation; reported joint-angle error under about 5 degrees against marker-based capture. OpenCap Monocular: 4.8 degrees mean absolute error for rotations and 3.4 cm for pelvis translation, against 9.3 degrees and 11.0 cm for a regression-only vision baseline. Stanford has filed a related patent. Not real-time.

### Business model and pricing
- DARI: capital equipment plus software to institutions; prices not found.
- OpenCap: free research service funded by grants; commercial licence terms not confirmed (check repository licence and the Stanford patent before any commercial use).
- Flow: DARI: clinic/team -> DARI (system + licence). OpenCap: none.

### Strengths, weaknesses
- DARI: regulatory clearance and lab-grade output, but a room-scale installation. OpenCap: best published accuracy for phone capture and the only one estimating forces, but offline and research-licensed.

### Lessons for a phone-only startup
- **Published accuracy for phone-based 3D is about 5 degrees of joint angle with two phones and now roughly the same with one.** That is the realistic accuracy envelope; form rules must be designed with that tolerance (flag gross faults, not 2-degree deviations).
- OpenCap is the natural low-cost reference for our own validation study, and its two-phone calibration method is public.
- "Tension" in the product brief cannot be measured by a camera; it must be estimated from kinematics and load, as OpenCap does with musculoskeletal models. Label it as an estimate.

### Sources
- https://news.hss.edu/fda-clears-first-markerless-motion-analytic-system/
- https://fda.innolitics.com/device/K180880
- https://www.cbinsights.com/company/dari-motion
- https://pmc.ncbi.nlm.nih.gov/articles/PMC10586693
- https://news.stanford.edu/stories/2023/10/sophisticated-human-biomechanics-smartphone-video
- https://arxiv.org/abs/2603.24733
- https://mobl.mech.utah.edu/opencap-monocular-released/
- https://simtk.org/projects/opencap

---

# Cross-cutting observations

## 1. Business-model patterns (for the flowcharts)

| Pattern | Who pays whom | Recurring? | Examples | Observed outcome |
|---|---|---|---|---|
| Hardware + mandatory membership | Consumer -> brand (device) and consumer -> brand (monthly) | One-time + monthly | Tonal, Tempo, Peloton, Mirror, FORME, Vitruvian, Amp | Valuation collapses, write-downs, one shutdown, one going-concern warning |
| Hardware only, no subscription | Consumer -> brand (device) | One-time | Speediance, OVR Velocity | Wins on price; no recurring line found |
| Wearable with bundled membership | Consumer -> brand (annual) | Annual | WHOOP | Durable; moving into automatic rep counting |
| Institutional hardware-as-a-service | Team/school -> vendor (annual per rack/site) | Annual | Perch (Catapult), GymAware, Vitruve Teams, Enode | Small but stable; exits are modest |
| Freemium phone app | Lifter -> Apple -> developer | Monthly/annual | Metric | Annual price ceiling about $100-$130 |
| SDK licence | App developer -> SDK vendor (per MAU or flat) | Monthly/annual | Sency, QuickPose, Kemtai, asensei, VAY (historic) | Sub-scale vendors; acquisition or silence |
| Free platform framework | None | n/a | Apple Vision/ARKit, MediaPipe, MoveNet | Commoditises the base pose layer |
| Payer-funded (B2B2C) | Employer/health plan -> provider (per engaged member, often via claims); member pays nothing | Annual / per session / on outcome | Hinge, Sword, Kaia | The only segment with public-company scale ($587.9M revenue at Hinge in 2025) |

## 2. Why the hardware plays struggled

- **Demand was pulled forward by the pandemic and then fell.** Mirror ($500M purchase, $442.7M write-down), Tonal (about $1.6B-$1.9B to about $550M-$600M), BowFlex (Chapter 11, sold for $37.5M) and FORME's parent (going-concern note) all follow the same curve.
- **High entry price plus a mandatory subscription.** First-year cost of Tonal 2 exceeds $5,000 including install and membership; membership-gated hardware becomes "inert" without payment.
- **Content was the product, and content is not defensible.** Mirror's content now comes from Peloton.
- **A camera sold as a separate box did not sell.** Peloton Guide fell from $495 to $295 to $195, was written down and discontinued in July 2025; its function was absorbed into the main machines.
- **Capital intensity**: inventory, delivery, installation and service sit on the balance sheet. A software-only product has none of these.
- **Direction of travel is toward the phone**: Tempo Move, Tonal Smart View side angle, Speediance Votus and Hinge TrueMotion all use the customer's own phone camera. Hardware makers are converging on our starting point, which both validates the approach and means phone-camera form tracking will be bundled free with equipment.

## 3. Build-vs-buy implications for the pose layer

- **The base pose model is free and good enough.** Apple Vision (17 joints, 3D, on-device, iOS 17+) and MediaPipe (33 landmarks, cross-platform) cost nothing. At least one commercial SDK (QuickPose) is a wrapper on MediaPipe.
- **What vendors really sell is the exercise layer** (rep counting, exercise recognition, form rules, content library). That layer is also where our differentiation and defensibility lie, so buying it means renting our core.
- **Vendor risk is demonstrated**: VAY was acquired and then its acquirer went bankrupt; asensei shows no activity since 2022; QuickPose's last surfaced release is from 2023; Sency is small with conflicting funding data and no public price.
- **Per-MAU licensing scales against us.** Cost rises with active users, which is the metric we most want to grow.
- **Recommendation to carry into planning**: build on Apple Vision (and benchmark MediaPipe) behind a swappable interface; own the exercise, rep, tempo and form-rule layer; consider a commercial SDK only for a time-boxed prototype. Revisit if benchmark accuracy on loaded barbell lifts is inadequate.

## 4. Accuracy and validation: what the evidence supports

- Rep detection from a phone camera: over 95% in an independent study (Metric, PeerJ 2024).
- Bar velocity from a phone camera: contested; poor-to-moderate agreement with Vicon in the same study. Depth-camera VBT (Perch) has good published validity.
- Joint angles from phones: about 5 degrees error with two phones (OpenCap) and 4.8 degrees with one (OpenCap Monocular, 2026 preprint), both processed offline in the cloud, not real-time on device.
- Exercise-correction agreement with physiotherapists: comparable to agreement between physiotherapists (Kaia, n=24).
- Most commercial vendors publish no independent accuracy data at all. A modest validation study would be a genuine differentiator.

## 5. Regulatory and claims boundary

- Exer's FDA warning letter (February 2025) shows the line: measuring exercise is exempt; claiming to diagnose, screen or treat is not. "Injury prevention" and "safety" wording should be reviewed before launch.
- "Tension" and muscle load cannot be observed by a camera; they are model estimates and should be labelled as such.

## 6. Opportunities visible from these segments

- No product found combines **multi-angle phone capture + free-weight form feedback + tempo/time-under-tension + velocity** for consumers. Uplift does multi-angle for sport technique (B2B); Metric does velocity (bar only); Hinge does form (rehab only); hardware brands do form only on their own equipment.
- Wearables will own passive rep counting; cameras own posture. Integrate with Apple Health rather than duplicate.
- A later B2B path exists in three proven shapes: team/coach tier (VBT pattern), engine licensing (Kemtai pattern), payer or employer wellness (Hinge pattern).

## 7. Items that could not be verified in this session

- Tempo's current operating status, product line and prices (site unreachable; no 2026 company statement found).
- Exact current prices for Metric, QuickPose, Sency, Kemtai, Uplift, Perch, GymAware hardware, RepOne.
- Whether Apple's 3D body pose request requires or merely benefits from LiDAR, its person limit, and ARKit body-tracking device support.
- Licence terms for BlazePose and MoveNet model weights, ML Kit terms, and OpenCap commercial-use terms.
- Whether "Eleiko Prime" exists as a product (only the Eleiko/Enode Bar Sensor Kit was found).
- DARI Motion's acquirer; asensei's and QuickPose's current activity; what became of VAY's technology under Johnson Health Tech.
- Official confirmation of the WHOOP-Motra deal and WHOOP's current membership prices.
- Peloton IQ on-device vs cloud processing and camera privacy handling.
- Independent accuracy validation for Tempo, Tonal Smart View, Peloton IQ, Speediance Votus, Sency, Hinge TrueMotion, Sword, Exer and Uplift (none found).
- Per-member dollar pricing for Hinge; Sword's revenue and price caps (third-party figures only); Kaia's German reimbursement amount.
