# User flows

## First run
```mermaid
flowchart TD
    A["Open app"] --> B["18+ confirmation + 'not medical advice'"]
    B --> C["Camera permission, with plain reason"]
    C --> D["Pick a lift"]
    D --> E["30-second placement coach"]
    E --> F["First tracked set"]
    F --> G["Set card"]
    G --> H["Offer: save history (no account required)"]
    H --> I["Paywall appears only when a Pro feature is opened"]
```

## Guided placement (REQ-F-001, REQ-F-002)
```mermaid
flowchart TD
    A["Show target: side-on, hip height, 2.5-3.5 m"] --> B["User places tripod and steps in"]
    B --> C{"Whole body + bar path in frame?"}
    C -->|"no"| C1["Voice: 'move the phone back one step'"] --> B
    C -->|"yes"| D{"View angle within tolerance?"}
    D -->|"no"| D1["Voice: 'turn the phone toward your left'"] --> B
    D -->|"yes"| E{"Keypoint confidence OK?"}
    E -->|"no"| E1["Voice: 'more light' or 'plates are hiding your hips'"] --> B
    E -->|"yes"| F["Chime + green frame: ready"]
    F --> G["Remember this placement for this lift and place"]
```

## In-set state machine (REQ-F-005..013)
```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Ready: user in start position
    Ready --> Descending: movement begins
    Descending --> Bottom: velocity near zero
    Bottom --> Ascending: direction reverses
    Ascending --> Ready: lockout reached (rep counted)
    Ready --> Ended: bar racked or user leaves frame
    Descending --> Lost: confidence below gate
    Ascending --> Lost: confidence below gate
    Lost --> Ready: tracking recovers
    Lost --> Ended: timeout
    Ended --> [*]
```
A rep that passes through `Lost` is counted only if both endpoints were seen;
its checks are reported "not assessed".

## Set card (between sets, phone in hand)
1. Reps, load, time under tension.
2. Per-rep bars: tempo split and bar speed, velocity loss highlighted.
3. Checks: pass / issue / not assessed, each with one sentence and a video timestamp.
4. One suggested focus for the next set. Never more than one.
