# Functional flowcharts

How each product type works. Sources: `../raw/01`, `../raw/02`, `../raw/03`.

## 1. Four technical pipelines in the market

```mermaid
flowchart TD
    CAM["Phone camera"]

    CAM --> B1["Bar tracker<br/>Metric, WL Analysis"]
    B1 --> B2["Detect plate, scale by plate diameter"]
    B2 --> B3["Bar path + velocity"]
    B3 --> B4["Strength: validated numbers<br/>Gap: no body awareness"]

    CAM --> P1["Live pose app<br/>Flex AI, Form Coach, Ray"]
    P1 --> P2["On-device skeleton, 17-33 points"]
    P2 --> P3["Rep count + form cue or grade"]
    P3 --> P4["Strength: real time, private<br/>Gap: no validation, few lifts"]

    CAM --> C1["Upload and score<br/>Gymscore, CueForm"]
    C1 --> C2["Clip sent to cloud model"]
    C2 --> C3["Score or checklist + text"]
    C3 --> C4["Strength: any old video<br/>Gap: slow, inconsistent, outages"]

    CAM --> M1["Multi-phone 3D<br/>Uplift, OpenCap"]
    M1 --> M2["Two synced phones, calibration"]
    M2 --> M3["Cloud 3D reconstruction"]
    M3 --> M4["Strength: ~5 degree joint angles<br/>Gap: not real time, coach-operated"]
```

## 2. User flows of the top ten

### CMP-01 Metric Lift
```mermaid
flowchart LR
    A["Open app"] --> B["Stand phone side-on to bar"] --> C["Calibrate on plate"] --> D["Lift"]
    D --> E["Spoken velocity per rep (Pro)"] --> F["Review bar path on video"] --> G["1RM estimate updates"] --> H["Velocity target next session"]
```

### CMP-02 Flex AI
```mermaid
flowchart LR
    A["Onboard: goals, equipment"] --> B["AI plan"] --> C["Log sets"] --> D["Open form tool on a supported lift"]
    D --> E["Real-time correction"] --> F["Rep-by-rep review"] --> G["Streak + plan progression"]
```

### CMP-03 Apple Health movement assessments
```mermaid
flowchart LR
    A["Open Health"] --> B["Pick an assessment"] --> C["Framing prompt until centred"] --> D["Perform with spoken guidance"]
    D --> E["Score + flagged issue"] --> F["Retake any time"] --> G["Health Age / Longevity trend"]
```

### CMP-04 Tempo
```mermaid
flowchart LR
    A["Buy kit + subscribe"] --> B["Dock iPhone (fixed position)"] --> C["Body scan"] --> D["Class or plan"]
    D --> E["Recognises its own weights"] --> F["Live reps, form, weight suggestion"] --> G["Progressive plan"]
```

### CMP-05 CueForm
```mermaid
flowchart LR
    A["First check free"] --> B["Record or upload squat / bench / deadlift"] --> C["Cue checklist:<br/>pass / issue / observation / unclear"]
    C --> D["Scrub frames, ask AI coach"] --> E["Share review"] --> F["Buy next check"]
```

### CMP-06 Uplift Capture
```mermaid
flowchart LR
    A["Org account"] --> B["Two tripods, pair iPhones"] --> C["Capture"] --> D["Upload"] --> E["Cloud 3D"] --> F["Web report + PDF"] --> G["Periodic re-assessment"]
```

### CMP-07 Peloton IQ
```mermaid
flowchart LR
    A["Start strength class on device"] --> B["Swivel screen, enable camera"] --> C["Live reps, form, suggested weight"] --> D["Summary feeds plan"]
```

### CMP-08 Ray
```mermaid
flowchart LR
    A["Assessment: goals, limits"] --> B["Adaptive plan"] --> C["Voice coach leads the set"] --> D["Optional camera counts reps"] --> E["Rest timing, plan adapts"]
```

### CMP-09 Gymscore
```mermaid
flowchart LR
    A["Questionnaire"] --> B["Paywall / trial"] --> C["Record or upload"] --> D["Wait for cloud"] --> E["Score + 5 sub-scores"] --> F["Re-upload later to compare"]
```

### CMP-10 Form Coach
```mermaid
flowchart LR
    A["Open, no account"] --> B["Prop phone"] --> C["Live rep count + per-rep grade"] --> D{"Lost tracking?"}
    D -->|"yes"| E["Says why; falls back to Apple Watch count"]
    D -->|"no"| F["Set summary"]
```

## 3. Where every flow loses users

```mermaid
flowchart LR
    S1["Setup"] -->|"no placement guidance,<br/>bad angle = bad data"| L1["Miscounts"]
    L1 --> L2["User stops trusting numbers"]
    S2["Paywall before value"] --> L3["Refund / 1-star review"]
    S3["Cloud wait or outage"] --> L4["Abandoned session"]
    S4["One opaque score"] -->|"same clip, different score"| L2
    S5["Rigid form model"] -->|"flags safe individual variation"| L2
    L2 --> CH["Churn"]
    L3 --> CH
    L4 --> CH
```

Peer-reviewed support for the setup point: squat detection ranged from 0%
(side view at 90 cm) to 95.5% (45-degree view at 200 cm) depending only on
where the phone stood (Oliosi et al., JMIR mHealth 2026). **[Certain]** that
the study reports this.
