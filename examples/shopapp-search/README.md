# Example: ShopApp Smart Search

A full run of the skill for a fictional product: an 8-slide leadership deck about a new in-app search.
ShopApp, Atlas and every number here are made up.

![All eight slides](images/all-slides.png)

## What went in

| Input | File | Used for |
| --- | --- | --- |
| Product brief | [`brief.md`](brief.md) | Story, slide titles, every number, speaker notes |
| Architecture (HLD) | The `architecture-to-simple-flow` example spec ("Shop Search HLD v3") | The "how it works" flow, checked: 35 components, each one on the slide or left out with a reason |
| Phone screens | [`prototype.html`](prototype.html) | Cover video, problem and idea stills, the screen on the flow slide |

There was no Figma file, so the phone screens were drawn in HTML for this example. With a real product, `figma-to-html-prototype` builds the prototype from your Figma frames instead.

Nobody answered questions for this run, so the skill decided and wrote down its assumptions: audience leadership, 8 slides, English, one phone flow.

## What came out

**The flow slide.** The flow plays step by step and the phone plays in step with it: the spelling is fixed at step 2, the intent chips appear at step 3, and the results land when the line reaches Result. Both loop every 17 seconds.

![Flow slide: the flow animation and the phone play in sync](images/flow-slide.gif)

**The cover.** A tilted 3D phone plays the search journey on a transparent background.

![Cover slide with the 3D phone](images/cover-slide.gif)

**Problem and impact.** Every number carries its source, and indicative numbers carry an asterisk and a caveat line.

![Problem slide](images/problem.png)
![Impact slide](images/impact.png)

## The 8 slides

| # | Slide | Pattern | On it |
| --- | --- | --- | --- |
| 1 | Smart Search | Cover | Promise, 3D phone video |
| 2 | Search matched letters, not what people meant | Problem | Two numbers, the pain, the old “no results” screen |
| 3 | One search bar that understands the request | Concept | Live vs next pills, the new results screen |
| 4 | From typed words to the right package | Flow | Flow animation (general + detail chips, 2 branches), synced phone video |
| 5 | Fewer dead ends, more packages bought from search | Impact | Hero number, before vs pilot bars, two cards, caveat |
| 6 | Search by voice, and search that remembers | Next | “Next Capabilities Development” badge, design previews |
| 7 | From the app to every channel | Roadmap | App live, web shop and chat next |
| 8 | Two questions for the room | Close | The two decisions the meeting is for |

Every slide has speaker notes with what to say and the source.

## Files

- [`brief.md`](brief.md): the fictional brief, the deck's only source of facts.
- [`prototype.html`](prototype.html): the phone screens. Open it in a browser to watch the demo loop; `?t=12.5` freezes one moment, `?old` shows the old search.
- [`deck/`](deck): the deck's own files as the Slides artifact stores them (`deck.json`, `deck.css`, one HTML file per slide). The `/_blob/...` images and videos live in the artifact, not here.
- [`images/`](images): the pictures on this page. The GIFs are rendered frame by frame from the deck at 10 frames a second; in the deck itself the videos run at 30.

## Making it move in a README

GitHub plays GIFs inline, so the moving parts are GIFs, rendered at 960 px wide and 10 frames a second (the flow slide is 0.3 MB, the cover 1.4 MB). An MP4 in a repo shows only as a link; to play a video inline, upload it through GitHub's web editor instead.
