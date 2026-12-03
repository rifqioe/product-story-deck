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

## Usage examples

- "Make a product story deck for our new search, from this PDF and these Figma links."
- "Add a slide that explains how the recommendation engine works, from this HLD."
- "Build a 15 slide deck for leadership: English slides, Indonesian notes."

## License

MIT
