# Build and release

There is no Mac in this project. Everything iOS is built on GitHub's macOS
runners (DEC-012).

## What runs today
`.github/workflows/ci.yml`, on every push to `main` that touches `app/`:

| Job | Runner | Does |
|---|---|---|
| MotionCore tests | Linux | `swift test` on the framework-free engine |
| iOS app build | macOS | Generates the Xcode project with XcodeGen, builds for the simulator, unsigned |

The Xcode project is generated from `app/Plumbline/project.yml` and never committed.

## Cost
macOS minutes on a private repository count at ten times the Linux rate, so
GitHub's free allowance covers roughly 200 macOS minutes a month. A build takes
a few minutes. The workflow only runs when `app/` changes and cancels
superseded runs. Check the current allowance in GitHub billing settings.

## Not built yet: TestFlight delivery
The CI build proves the app compiles. It cannot put the app on a phone. That
needs signing, which needs the owner's Apple account:

1. Enrol in the Apple Developer Program ($99/yr) at developer.apple.com.
2. In App Store Connect, create the app record with a bundle identifier you
   own (replaces the placeholder `com.plumbline.spike`).
3. In App Store Connect, Users and Access, Integrations, create an App Store
   Connect API key with the App Manager role. Note the Key ID and Issuer ID and
   download the `.p8` file (one download only).
4. In the GitHub repository settings, Secrets and variables, Actions, add
   three secrets: the Key ID, the Issuer ID, and the contents of the `.p8` file.
   Paste them only into GitHub's secret fields, never into chat or a file.
5. Install the TestFlight app on the iPhone.

Once those exist, a second workflow archives a signed build and uploads it to
TestFlight. It is not written yet because it cannot be tested without the secrets.

## Limits of this setup
- Each change takes minutes to reach the phone. Tuning camera tracking this
  way is slow; a Mac would be faster if one becomes available.
- Nothing here can run the camera. The simulator has none. Tracking quality is
  only knowable on a real iPhone.

## Testing tracking on a filmed clip (no Apple account needed)
`app/ClipAnalyzer` runs a video file through the same `PoseKit` pose provider
and `MotionCore` rep detector as the iPhone app.

1. Put the clip in `clips/` on a branch named `clip/<anything>` and push it.
2. `.github/workflows/analyze-clip.yml` runs on a macOS runner and commits
   `results/` back to that branch: an annotated video, a JSON report, a
   hip-height trace (CSV) and a text summary.
3. Delete the branch on GitHub afterwards. The clip never touches `main`.

Verified 2026-12-16 with a generated test-pattern clip: the loop runs end to
end and Apple Vision executes on the runner without errors. **Not yet
verified:** that Vision detects a real person on the runner, since no real
footage has been analysed.

What this can and cannot show: it tests skeleton quality and rep counting on
real footage. It says nothing about speed, heat, battery or setup on a phone.

## Build minutes ran out (17 Dec 2026)

GitHub refused to start both workflows with "recent account payments have failed or your
spending limit needs to be increased". Until the owner fixes this under GitHub Settings,
Billing and plans, nothing compiles for macOS or iOS and no clip can be analysed. Linux
tests for MotionCore and BarKit still run locally in the development container.

Resolved the same day: the owner made the repository public, which gives free build minutes.
Both workflows ran and passed afterwards. Consequences: all history is public, and video
files pushed to a `clip/` branch are published, so only footage that may be redistributed
(the owner's own, or openly licensed with attribution) may be pushed.
