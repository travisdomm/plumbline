# Business-model flowcharts

Who pays whom, for what, and how it ended. Sources: `../raw/01`, `../raw/02`.
Prices are **[Likely]** (see `../README.md`).

## 1. The eight archetypes at a glance

```mermaid
flowchart TD
    U["Lifter / consumer"]
    T["Team, school or gym"]
    D["App developer"]
    E["Employer or health plan"]

    U -->|"one-time $500-$4,000 + $39-$60/mo"| A1["A. Hardware + mandatory membership<br/>Tempo, Tonal, Peloton, Mirror"]
    U -->|"one-time device"| A2["B. Hardware, no subscription<br/>Speediance, OVR Velocity"]
    U -->|"annual membership"| A3["C. Wearable membership<br/>WHOOP"]
    U -->|"$0 to ~$120/yr via App Store"| A4["D. Freemium phone app<br/>Metric, Flex AI, Ray, Gymscore"]
    U -->|"~$10 per analysis"| A5["E. Pay per check<br/>CueForm"]
    T -->|"annual per rack or site"| A6["F. Institutional VBT<br/>Perch, GymAware, Uplift"]
    D -->|"per active user or flat fee"| A7["G. Pose SDK licence<br/>Sency, QuickPose, Kemtai"]
    E -->|"per engaged member"| A8["H. Payer-funded physio<br/>Hinge, Sword, Kaia"]

    A1 --> O1["Write-downs, down rounds, one shutdown"]
    A2 --> O2["Wins on price, no recurring revenue"]
    A3 --> O3["Durable; now buying rep-counting tech"]
    A4 --> O4["Price ceiling ~$100-$130/yr; no category winner"]
    A5 --> O5["Unsettled; pricing changed three times"]
    A6 --> O6["Small, stable, modest exits"]
    A7 --> O7["Sub-scale vendors; acquisition or silence"]
    A8 --> O8["Only segment at public-company scale"]
```

## 2. Freemium phone app (the archetype we are entering)

```mermaid
flowchart LR
    U["Lifter"] -->|"downloads free"| F["Free tier"]
    F -->|"hits a gate"| P{"Paywall"}
    P -->|"7-day trial then auto-renew"| S["Subscriber"]
    P -->|"declines"| F
    S -->|"pays $60-$120/yr"| AP["Apple App Store"]
    AP -->|"70-85% of price"| DEV["Developer"]
    S -->|"data history, trends"| R["Retention loop"]
    R -->|"renews"| S
    R -->|"stops seeing value"| C["Churn"]
```

Where the gate sits differs, and it decides trust:

| Product | Free | Paid |
|---|---|---|
| Metric Lift (CMP-01) | Unlimited sets, video, bar path, planner | Audio feedback, workout builder, exports |
| Flex AI (CMP-02) | Logging, some form feedback | Full AI trainer, plans; family tier |
| Gymscore (CMP-09) | One analysis | Unlimited analyses; many overlapping SKUs |
| Ray (CMP-08) | 7-day trial only | Everything |

Recurring complaint: charged at trial start, weekly subscriptions, basics
moved behind the paywall after launch.

## 3. Hardware + membership (the cautionary tale)

```mermaid
flowchart LR
    U["Consumer"] -->|"$495-$4,000+ device"| B["Brand"]
    U -->|"$39-$60/mo required"| B
    B -->|"inventory, delivery, install, service"| COST["Capital tied up"]
    B -->|"studio content"| CONTENT["Content library"]
    U -->|"stops paying"| INERT["Device loses its features"]
    INERT --> CHURN["Resentment and churn"]
    COST --> RESULT["Mirror: $442.7M write-down<br/>Peloton Guide: discontinued 2025<br/>Tonal: ~$1.6B to ~$0.6B valuation"]
    CONTENT --> RESULT
```

Direction of travel: Tempo Move, Tonal Smart View, Speediance Votus and Hinge
TrueMotion all now use **the customer's own phone camera**. That validates a
phone-only product and also means equipment makers will bundle it for free.

## 4. Payer-funded physio (the scale model we are not copying at launch)

```mermaid
flowchart LR
    EMP["Employer / health plan"] -->|"per engaged member, often via claims"| PRO["Provider: Hinge, Sword, Kaia"]
    PRO -->|"free to the member"| M["Member with pain"]
    M -->|"camera-tracked exercise therapy"| PRO
    PRO -->|"outcomes and savings report"| EMP
    PRO -.->|"regulated: clinical claims, HIPAA"| REG["FDA / clinical oversight"]
```

Exer received an FDA warning letter in February 2025 for diagnostic claims.
This market needs clinical evidence and regulatory staff. It is a later
expansion path, not a starting point.

## 5. Institutional and coach tier (a realistic second revenue line)

```mermaid
flowchart LR
    COACH["Coach / team / gym"] -->|"annual seat or site licence"| V["Vendor"]
    V -->|"athlete app + dashboard"| ATH["Athletes"]
    ATH -->|"sets, velocity, video"| DASH["Coach dashboard"]
    DASH -->|"programming decisions"| ATH
```

## 6. Proposed model for Plumbline (hypothesis, DEC-003)

```mermaid
flowchart LR
    U["Lifter"] -->|"free forever"| FREE["Free: guided setup, rep count, tempo,<br/>skeleton overlay, last 7 days of history"]
    FREE -->|"wants depth"| PRO["Pro ~$60-$80/yr: form checks, bar path + velocity,<br/>fatigue trend, full history, video review"]
    PRO -->|"trains others"| COACHT["Coach tier (v2): share sets, client roster"]
    PRO -->|"renewal"| PRO
    FREE -.->|"no trial charge, one SKU per period"| TRUST["Trust is the product"]
```

Rationale: the free tier must beat the free lookalikes and Apple's assessments
on day one; the paid tier is the fused bar + body analysis nobody else ships;
the price sits inside the $60-120 band where complaints stay low. **[Guessing]**
until tested with real users.
