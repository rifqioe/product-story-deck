# product-story-deck

A skill for AI agents that plans and builds a product story deck: problem, concept, how it works, the product in action, impact, what comes next and the roadmap. Every "how it works" slide is told twice, once in plain words for the whole room and once in technical detail for the engineers.

It is written in the [Agent Skills](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/overview) format (`SKILL.md` with YAML frontmatter) and is built for Claude with the Slides artifact type.

## It uses two other skills

| Skill | Called when |
| --- | --- |
| [figma-to-html-prototype](https://github.com/rifqioe/figma-to-html-prototype) | A slide needs a device playing a flow and there is no prototype for it yet. The deck records the prototype to video. |
| [architecture-to-simple-flow](https://github.com/rifqioe/architecture-to-simple-flow) | A "how it works" slide comes from an HLD, topology or architecture diagram, or the pipeline has more than about 8 parts. |

Install it from the marketplace (below) and the other two come with it. Without them the deck still works: it shows screenshots as stills and draws simple flows by hand, and it tells you which skill is missing.

## What it does

1. Reads all the material and asks one round of questions (audience, flows, prototypes, look, language, numbers).
2. Shares a plan (title sequence, slide map, prototypes, look, open items) and waits for a go.
3. Builds flows and prototypes through the two sub-skills when needed.
4. Records prototypes to video frame by frame with a fake clock, flat or in a tilted 3D phone.
5. Builds the deck from a catalogue of slide patterns, with speaker notes and sources.
6. Checks every slide (overlaps, text under 24px, sync between device and flow) before reporting.

## Install

### From the marketplace (recommended)

This skill is in the [claude-skills](https://github.com/rifqioe/claude-skills) marketplace.

From a terminal (PowerShell, Terminal, bash), for Claude Code and the desktop app's Code tab:

```bash
claude plugin marketplace add rifqioe/claude-skills
claude plugin install product-story-deck@claude-skills
```

This also installs figma-to-html-prototype and architecture-to-simple-flow.

On Windows, if `claude` is not recognized, use `& "$HOME\.local\bin\claude.exe"` instead of `claude`. Inside a Claude Code session in the terminal, the same works as `/plugin marketplace add rifqioe/claude-skills` and `/plugin install product-story-deck@claude-skills` (not in PowerShell, and not in the desktop app, where `/plugin` opens only the official marketplace). More detail: [claude-skills install guide](https://github.com/rifqioe/claude-skills#install).

Claude apps (claude.ai, desktop): Customize > Plugins > Add > Add marketplace, enter `rifqioe/claude-skills`, then install `product-story-deck`.

### Manual

#### Claude Code

All three skills at once, for all projects:

```bash
git clone https://github.com/rifqioe/product-story-deck ~/.claude/skills/product-story-deck
sh ~/.claude/skills/product-story-deck/install.sh
```

Windows (PowerShell):

```powershell
git clone https://github.com/rifqioe/product-story-deck "$HOME\.claude\skills\product-story-deck"
& "$HOME\.claude\skills\product-story-deck\install.ps1"
```

For one project only, pass the project's skills folder: `sh install.sh .claude/skills` or `.\install.ps1 -Dest .claude\skills`. Running the script again updates all three.

Restart Claude Code, then ask for a product deck or call `/product-story-deck`.

#### Claude apps (claude.ai, desktop)

Upload each of the three skills separately: download each repo as a ZIP (Code > Download ZIP), then add it under Settings > Capabilities > Skills.

- https://github.com/rifqioe/product-story-deck
- https://github.com/rifqioe/figma-to-html-prototype
- https://github.com/rifqioe/architecture-to-simple-flow

## Example

A full run for a fictional product, ShopApp Smart Search: 8 slides from a one-page brief, an HLD and phone screens. The flow slide plays the request path step by step while the phone plays the same search in sync.

![Flow slide: the flow animation and the phone play in sync](examples/shopapp-search/images/flow-slide.gif)

![All eight slides](examples/shopapp-search/images/all-slides.png)

What went in, what came out and every slide: [examples/shopapp-search](examples/shopapp-search).

## How to use

### Where it runs

- **Claude with the Slides artifact type** (claude.ai, the Claude desktop app, or Claude Code with artifact publishing). The deck is a Slides artifact: it plays in the browser and exports to PDF or PowerPoint.
- **Video of prototypes** needs Playwright and ffmpeg where Claude runs code (the skill expects them pre-installed, as in Claude's code environment). Without them a device on a slide shows a still screen.
- Exported PDF and PowerPoint files show stills only: animations flatten and videos show one frame. Present from the artifact link when the motion matters.

### 1. Gather your material

Attach as much as you have. The more the material answers, the fewer questions Claude asks.

| Material | Used for | Without it |
| --- | --- | --- |
| A product brief, PRD or one-pager (PDF, doc, notes) | Problem, idea, slide titles, speaker notes | Claude asks, or writes the story from your chat |
| Figma links or exported frames (PNG 2x) per flow | Devices on slides that play the real flow | Still screenshots in the device frame |
| An existing prototype artifact link | Recorded to video directly, nothing rebuilt | Built from Figma first |
| An HLD, architecture or sequence diagram | "How it works" slides in two layers (plain and detailed) | A simple flow written from the text, up to about 8 steps |
| Dashboard numbers or an export | Impact slide (hero number, trend, one card per engine) | `[$__]` placeholders for you to fill |
| Your brand colours or design system | The look | Claude proposes 2 or 3 directions |

Every number on a slide must come from your material. Claude does not invent figures.

### 2. Ask for the deck

Say what it is for, who it is for, and attach the material. For example:

> Make a product story deck for our new in-app search. Audience: leadership, who decide on the next phase. Attached: the PRD, the search HLD and the Figma file. About 15 slides, English slides with Indonesian speaker notes.

Or call it by name: `/product-story-deck`.

### 3. Answer one round of questions

Claude reads everything first, then asks at most 4 questions, only about what the material does not answer: audience, which flows lead, which flows get a device, the look, language and length, numbers. Anything it does not ask about gets a default that you will see in the plan. If you say "just make it", it skips the questions and lists its assumptions instead.

### 4. Check the plan, then say "go"

Before building anything, Claude sends one plan:

- **Title sequence:** every slide title in order. Read alone, the titles tell the story.
- **Slide map:** per slide the pattern (cover, problem, concept, flow, scenario, impact, next, roadmap, close), the one idea and its source.
- **Prototypes:** which flow plays on which device, phone or laptop, flat or 3D, and how long.
- **Look:** colours, typefaces, background rhythm.
- **Open items:** missing frames or numbers, and anything that will carry a "concept" or "next capability" label.
- **Flow reductions** (when there is an HLD): which boxes the plain and detailed views keep, and what is left out and why.

Reply with changes or "go". There is one revision round, then Claude builds.

### 5. Wait for the build

Claude builds the flows and prototypes (through the two other skills when needed), records prototypes to video, builds the slides with speaker notes, and checks every slide for overlapping text, text under 24px and a device out of sync with its flow. A full deck takes a while.

### 6. Read the report

The report lists what each section covers, what plays by itself, what was assumed, the placeholders you need to fill, what is labelled as concept, and the link to each prototype it built.

### Changing the deck later

Ask for one change at a time ("make slide 6 shorter", "swap the cover phone for a laptop"). Claude reads the current slides first and changes only what you asked, so edits you made in the page are kept. When a prototype changes, Claude lists every slide that shows it (cover, flow, roadmap) and asks which to update.

### More example requests

- "Make a product story deck for our new search, from this PDF and these Figma links."
- "Add a slide that explains how the recommendation engine works, from this HLD."
- "Build a 15 slide deck for leadership: English slides, Indonesian notes."
- "Turn this storyboard into a deck, and use the prototype at this link on the cover."
- "Add an impact slide from this dashboard export, with last quarter as the baseline."

## License

MIT
