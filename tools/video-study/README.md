# Video study tool

Lets the development agent look at YouTube the way a viewer would, without saving videos.
Run with Node and the pre-installed Playwright browser.

| Mode | What it does | Works from the cloud session? |
|---|---|---|
| `search "<words>"` | Lists matching videos: id, length, title, channel | Yes |
| `stills <id> <dir>` | Fetches the three public still pictures YouTube publishes per video (480x360) | Yes |
| `look <id> <dir>` | Opens the video page: facts, captions, hover-preview frames | **No.** YouTube answers "Sign in to confirm you're not a bot" |
| `play <id> <dir>` | Plays the video in the browser and photographs the player | **No.** Same refusal, and the stream hosts (`*.googlevideo.com`) are not allowed |

Tested 17 Dec 2026. The refusal is YouTube's deliberate barrier against automated viewers
from data-centre addresses. This project does not try to get round it: no sign-in with a
personal account, no disguising the browser, no third-party download sites.

What the working modes are good for: finding which videos show a lift from the right camera
angle, and checking single frames (for example, whether the plate detector finds a plate).
They cannot show movement, so they cannot test rep counting or teach coaching cues.

YouTube's terms forbid automated access without permission. Use this sparingly, and never
commit pictures fetched with it.
