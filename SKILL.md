---
name: "product-story-deck"
description: "Plan and build a product story deck in Slides: problem, concept, flow animations (general + detail, from HLDs via architecture-to-simple-flow), Figma prototypes (via figma-to-html-prototype) in device frames, scenario films, impact, next, roadmap. Use for any product, feature, AI assistant or flow presentation."
---

# Product story deck

Build a presentation that explains a digital product the way a good product team presents it: what was wrong, what the idea is, how it works under the hood, what it looks like in use, what it achieved, and what comes next. Every "how it works" part is told twice: once in plain words anyone in the room follows, once in detail the technical people can check.

The visual style changes per brief. The format (the narrative arc, the slide patterns, the rules below) stays.

This skill sits on top of the things below. Read them at the moment named, not before:

- **The Slides artifact type.** It owns the file format, the deck index, uploads and publishing. Its instructions arrive when you create the deck (or `Artifact read` with its `type_url`). Follow them exactly; where this skill and the type disagree on mechanics, the type wins.
- **The `figma-to-html-prototype` skill**, when needed: a slide needs a device playing a flow and no prototype artifact for it exists yet. It builds the prototype from Figma frames as its own artifact; this skill then records it to video (Phase 4).
- **The `architecture-to-simple-flow` skill**, when needed: a "how it works" slide has to come from an HLD, topology, architecture, sequence or data-flow diagram, or the pipeline has more than about 8 components. It turns the diagram into a checked General + Detail flow; this skill puts that flow on the slide (Phase 3).
- **The `artifact-emulator` skill**, if listed, for looking at finished slides. Otherwise the type's `viewer.md`.

The two sub-skills come with this one: installing `product-story-deck` from the `rifqioe/claude-skills` marketplace installs them as its dependencies (or `install.sh` / `install.ps1` in this skill's repo clones them next to it).

- `figma-to-html-prototype`: https://github.com/rifqioe/figma-to-html-prototype
- `architecture-to-simple-flow`: https://github.com/rifqioe/architecture-to-simple-flow

Installed as plugins, their names carry the plugin prefix: `figma-to-html-prototype:figma-to-html-prototype`, `architecture-to-simple-flow:architecture-to-simple-flow`. Call whichever form the Skill tool lists. If one is needed and the Skill tool lists neither form, look for its `SKILL.md` in a sibling folder of this skill (`../figma-to-html-prototype/SKILL.md`, `../architecture-to-simple-flow/SKILL.md`) and follow it from there. If it is not there either, say so in the Phase 1 questions, give the link above, and offer the fallback from the table below (stills in the device frame, or a flow CONFIG written by hand for up to ~8 steps). Never imitate a missing sub-skill from memory.

### When to call the other two skills

| What you find in the material | Call | What comes back into the deck |
|---|---|---|
| Figma links or frames for a flow that will play on a device, no proto artifact yet | `figma-to-html-prototype` | A prototype artifact, recorded to video in Phase 4 |
| A proto artifact link already exists for that flow | nothing: `Artifact read` it and record it | |
| Only screenshots, no Figma | nothing: show them as stills in the device frame, or ask for Figma in Phase 1 | |
| An HLD, topology, architecture or sequence diagram behind a "how it works" slide | `architecture-to-simple-flow` | Its `spec.json`, the flow embed CONFIG, the General/Detail page, the mapping for notes |
| A pipeline described only in text (PDF prose, notes) with up to ~8 steps | nothing: write the flow embed CONFIG directly | |
| Same, but with more than ~8 components, branches or several systems | `architecture-to-simple-flow` (inventory taken from the text) | As above |

Load a sub-skill with the Skill tool at the moment it is needed. The sub-skills run *inside* this one: their reading happens in Phase 1, their questions join this skill's single question round, their plans join this skill's plan, and the person approves everything once. Never let a sub-skill open a second question round or a second plan for approval; pass it the answers and the approved plan.

## The phases

Do them in order. Phases 1 and 2 are mandatory: never write a slide before the person has answered the questions and seen the plan.

1. Intake and questions (one round)
2. Plan, shared, then wait for a go
3. Flows and prototypes (sub-skills, when needed) and media
4. Recording prototypes to video
5. Build the deck
6. Check, then report

---

## Phase 1: Intake and questions

**Read everything first.** Attached PDFs (`pdftotext -layout`, then look at diagram pages as images), architecture images, dashboards, Figma links, earlier decks or storyboard artifacts (`Artifact read`), notes in chat. Write yourself a source map: for each fact you may use, where it came from (file, page). Numbers without a source are not used.

While reading, sort the inputs with the table above. For each architecture diagram, do `architecture-to-simple-flow`'s Phase 1 now (its `inventory.json` and the count of components). For each Figma link, note which frames belong to which flow, for `figma-to-html-prototype`.

**Then ask once**, with `AskUserQuestion` (at most 4 questions, `"metadata":{"source":"artifact-questions"}`), written from their material. Never ask what the material already answers. Pick the 4 most decisive of these; default the rest and state the defaults in the plan:

| Decision | Why it matters | Typical options |
|---|---|---|
| Audience and what the room should do after | Sets depth of the detail layer and the close | Leadership decides / peers learn / partners buy |
| Products or flows to cover, and which leads | Sets the arc and how many flow slides | Name them from the material |
| Prototypes: which flows get a device, which frames, phone or laptop | Prototypes take most of the time | Existing proto artifacts / Figma frames / static screenshots only |
| Look | The format stays, the style changes | Their design system / brand colours / 2-3 concrete directions you propose |
| Language and length | Slide copy, notes, about how many slides | e.g. "English slides, Indonesian notes, ~15 slides" |
| Numbers | Impact slides need sourced figures | Dashboard export / placeholders `[$__]` for them to fill |
| Story and names in each architecture diagram (only if `architecture-to-simple-flow` runs) | An HLD holds several flows; codenames need a plain role | The user-facing request path (recommended) or others you found; "Atlas = Search Engine?" |
| Frames per prototype (only if `figma-to-html-prototype` runs) | A prototype must not invent screens | The frames you found, per flow, in order |

The 4-question limit covers the sub-skills too: fold their questions into this round and default the rest (story: the user-facing request path; codenames: shown only in the detail layer; frames: in Figma's order).

Also follow the type's design-system step: `list` with `type:"Design System"` before deciding any colours (a default one wins without asking).

If nobody can answer (scheduled run, "just make it"), skip the questions, decide, and write the assumptions at the top of the plan.

## Phase 2: The plan

Send the plan as one message (use `SendUserMessage` if your text between tool calls is not shown) and wait for "go" or changes. One revision round, then build. The plan has:

1. **Title sequence.** Every slide's title in one grammar. Read alone, the titles tell the story.
2. **Slide map.** For each slide: pattern (from the catalogue below), the one idea, what is on it (device, flow, numbers), its source.
3. **Prototype list.** Each device on a slide: which flow, which proto artifact (existing or to build), duration, phone or laptop, flat or 3D frame, and which slide it syncs with.
4. **Look.** Design system or palette (hex: one dark, one light, 1-2 accents), typefaces, background rhythm.
5. **Open items.** Missing frames, missing numbers (shown as placeholders), anything you will label "concept" or "next capability".
6. **Flow reductions** (when `architecture-to-simple-flow` runs): per flow slide, its General boxes and what each folds in, the Detail boxes as `Codename (Role)`, the branches kept, and what is left out and why. This is that skill's Phase 3 plan, approved together with this one.
7. **Prototypes to build** (when `figma-to-html-prototype` runs): per prototype, the frames in order and the demo it autoplays, with the length the slide needs.

### The narrative arc (default order)

Adapt, merge or drop, but keep the order of ideas:

| # | Part | Pattern | Purpose |
|---|---|---|---|
| 1 | Cover | Cover | Product name, one-line promise, event and date, logos, a device playing the hero flow |
| 2 | Context | Statement or Problem | Why this matters now (market shift, user behaviour) |
| 3 | Where we started | Problem | Before-state, shown on a device: the friction, in their real UI |
| 4 | The idea | Concept | The new model in one sentence, a device showing it |
| 5 | How A works | Flow | Step-by-step mechanism, general + detail, synced device |
| 6 | A in action | Scenario (1-4 slides) | Real journeys, one film per slide |
| 7 | How B works / B in action | Flow, Scenario | Repeat for the second engine (if any) |
| 8 | Impact so far | Impact | Hero number, trend, one card per engine, source and caveat |
| 9 | Next capabilities | Next (1-3 slides) | Things not live yet, clearly badged |
| 10 | Roadmap | Roadmap | Channels or phases, devices side by side |
| 11 | Close | Close | Thank you + 2-3 questions for the room |
| 12 | Appendix | Appendix | Sources, glossary, support details |

---

## Slide pattern catalogue

Every pattern below works in any look. Positions are for 1920×1080 with 128px margins; adapt to the deck's grid.

**Cover.** Logos top-left (partner logo after a thin divider), eyebrow (event or session), big product name, one-line promise (2 lines max), one supporting sentence, presenter and date at the bottom. Device on the right half playing the hero flow (3D tilted phone or laptop). An optional live background (`x-embed` canvas, slow motion) behind a dark left scrim so text keeps contrast.

**Problem.** Left: eyebrow, title, 2 short paragraphs, a dashed pill naming the pain ("The customer had to guess which door helps"). Right: device showing the old experience, plus 2 labelled boxes for the parts in conflict, with an arrow or X that appears in sequence.

**Concept.** Left: title that names the model, one sentence, what is live vs in progress as two pills. Right: device showing the new experience.

**Flow (how it works).** The core teaching slide. Left: device with the prototype screen. Right: a flow animation (`x-embed` canvas) of the pipeline. See "Explaining flows" below. Footnote: source document.

**Scenario (in action).** Left panel (an `x-embed`): journey tabs across the top (all journeys this film uses lit from the start, the one playing outlined), chapter cards (number, name, one line), the capability list of the current journey with the used ones highlighted, a progress bar and a caption. Right: one device film per slide. One slide per film, because a video can't be started by a click. A big highlighted number (e.g. "47 Capabilities") can sit beside the title on every scenario slide.

**Impact.** Eyebrow, title, one-line framing. Hero number very large (≥110px) with its unit, a trend delta in green with the absolute change, a two-bar mini chart (then vs now). One secondary row (count + delta). Then one card per engine: big metric, its label, a delta, a ring for a rate, 2-3 small stats under a dashed rule. A bridge line between engines ("~1,400 users a day hand off to chat"). Footer: caveat with asterisk ("Indicative, from in-app tracking") left, source right. Device on the far left playing a buying moment.

**Next.** Same layout as Concept or 3 devices in a row, with a strong badge top-right "Next Capabilities Development" (filled, high contrast). Anything not live carries this badge or "Design preview"; never let a concept read as shipped.

**Roadmap.** Channels or phases side by side, each with its device (phone for app, laptop for web), a status pill (Live / Next), a short sentence.

**Close.** Same live background as the cover. "Thank you" big, then "N questions for the room" as numbered cards (2-3), each a real question the presenter wants answered, then a "try it now" line.

**Appendix.** Sources, definitions, support contacts. Plain.

## Explaining flows: general and detail

Every flow slide carries two layers at once, so one slide serves both the CEO and the engineer:

- **General layer** (always readable from the back of the room): each step has a TAG ("STEP 3"), a NAME of one word ("Understand"), and a LINE of 2-4 plain words ("LLM + embedding" or "Intent, mood, context"). The red progress line and the device show the journey.
- **Detail layer** (small chips that pop in above each step): the real component names from the source: model, store, algorithm, threshold ("ElastiCache", "RRF · LTR model", "vector index + OpenSearch", "gemini-embedding"). Max 2 chips per step, 2-4 words each; branch labels at most about 18 characters.
- **Branches** (never draw a pipeline straighter than the source): every real fork, skip or loop in the architecture becomes a dashed side path with a short label: cache hit skips a step, a non-package query goes another way, below-threshold retries once, a fallback to a human. Write the second-try rule too ("2nd try: show anyway"). Ask yourself for each diagram arrow in the source: is it on the slide?
- **Speaker notes** carry the full explanation: each step in one sentence, each branch, each component, and the source pages ("Search HLD pp. 4-6").
- **Order check:** compare your step order with the architecture's numbered arrows. If a step sits elsewhere in the source (e.g. spelling correction returned with results), either move it or say in the notes why it stays.

When the person asks "where is X in the flow" (e.g. vector embedding), answer with the step number and the source page, then offer to make it visible.

### Flows from an architecture diagram

When `architecture-to-simple-flow` runs, its spec is the single source for the flow slide, so the slide, the notes and any handout agree:

1. Write its `spec.json` so it also serves the slide: on every Detail node set `short` (one plain word, the slide's NAME), `line` (2-4 plain words, the slide's LINE) and `chips` (the slide's detail layer). Number the main path with `step` in the architecture's arrow order.
2. Run its `check` and `render` (both modes). Fix until `check` is OK and the General view tells the slide's story at a glance.
3. Take `out/detail.embed.js` (both layers on one slide: plain names and lines, tech chips) and paste its `S` and `BR` over the CONFIG in the skeleton below, then recolour. For a leadership deck with no detail layer, use `out/general.embed.js`.
4. Boxes off the main path (listed in the CONFIG's last comment, such as a catalog that keeps an index fresh or a nightly training job) go in the speaker notes, or as a chip on the step they feed.
5. Speaker notes take `out/mapping.md` in short: which original components each step holds, what was left out and why, with the source pages.
6. The whole diagram, both modes, goes out as a link, not as a slide: publish `out/flow.html` (or the Whiteboard) and put the link on the appendix slide and in the flow slide's footnote. Its text is smaller than 24px at slide scale, so it is never placed on a slide as an image.
7. An "architecture at a glance" slide is a flow embed built from `out/general.embed.js`, not the picture.

### Flow embed skeleton

Use this as the `x-embed` content and edit only the CONFIG block. It draws a two-row snake of steps with a progress line, detail chips and dashed branches, loops every `TE+HOLD` seconds, and stays far under the 16 KB embed limit (about 4 KB), leaving room for custom mini-animations per step (typed query, typo fix, intent chips, shelves, ranking cards) if the brief deserves them.

```html
<meta charset="utf-8"><style>html,body{margin:0;height:100%;background:transparent;overflow:hidden}canvas{display:block;width:100vw;height:100vh}</style><canvas id="c"></canvas><script>
// CONFIG: tag, name, plain line, detail chips (max 2), node colour
const S=[['START','App','Customer types',[],'#e8e6ea'],['STEP 1','Clean','Fix the spelling',['spelling correction'],'#ed0226'],['STEP 2','Cache','Seen it before?',['ElastiCache'],'#7c5cd6'],['STEP 3','Understand','LLM + embedding',['entities','query vector'],'#ed0226'],['STEP 4','Route','Short or long?',['< 4 words: hybrid','4+: semantic'],'#ed0226'],['STEP 5','Retrieve','Keyword + semantic',['vector index'],'#ed0226'],['STEP 6','Score','Fuse, rank, boost',['RRF · LTR'],'#ed0226'],['STEP 7','Check','Threshold, retry',['good to show'],'#ed0226'],['RESULT','Results','Packages + help',[],'#e8e6ea']];
const BR=[[2,4,'cached: skip LLM','#b9a3ff'],[7,3,'below threshold: retry x1','#fda22b']]; // from, to, label, colour
const COLS=5,S0=.8,ST=2.0,HOLD=4.5,SC=1,F='"Segoe UI",Roboto,Helvetica,Arial,sans-serif';
// END CONFIG
const c=document.getElementById('c'),x=c.getContext('2d'),M=Math;let W,H,D;
function rs(){D=M.min(2,devicePixelRatio||1);W=innerWidth;H=innerHeight;c.width=W*D;c.height=H*D}rs();addEventListener('resize',rs);
const cl=(v,a=0,b=1)=>M.max(a,M.min(b,v)),seg=(t,a,b)=>cl((t-a)/(b-a)),B=t=>t<=0?0:1+2.7*M.pow(t-1,3)+1.7*M.pow(t-1,2);
const N=S.length,st=j=>S0+j*ST,TE=st(N),TOT=TE+HOLD;
function rr(X,Y,w,h,r){x.beginPath();x.roundRect(X,Y,w,h,r)}
function T(s,X,Y,z,col,wt=600,al='center'){x.font=wt+' '+z+'px '+F;x.fillStyle=col;x.textAlign=al;x.textBaseline='middle';x.fillText(s,X,Y)}
function chip(X,Y,s,z,bg,fg,a){if(a<=0)return;x.save();x.globalAlpha*=cl(a);x.font='600 '+z+'px '+F;const w=x.measureText(s).width+z*1.4,h=z*1.9;rr(X-w/2,Y-h/2,w,h,h/2);x.fillStyle=bg;x.fill();T(s,X,Y+1,z,fg);x.restore()}
function lay(){const rows=M.ceil(N/COLS),CW=W/COLS,rh=H/rows,n=[];for(let j=0;j<N;j++){const r=M.floor(j/COLS),k=j%COLS,c=r%2?COLS-1-k:k;n.push({x:c*CW+CW/2,y:r*rh+rh*.42})}return n}
function draw(t){x.setTransform(D,0,0,D,0,0);x.clearRect(0,0,W,H);x.scale(SC,SC);const n=lay(),done=t>=TE?N-1:M.max(0,M.floor((t-S0)/ST));
 x.lineCap='round';for(let j=1;j<N;j++){const a=n[j-1],b=n[j];x.strokeStyle=j<=done?'#ed0226':'#3a363c';x.lineWidth=6;x.beginPath();x.moveTo(a.x,a.y);if(a.y!=b.y){const mx=a.x>W/2?W-24:24;x.lineTo(mx,a.y);x.lineTo(mx,b.y)}x.lineTo(b.x,b.y);x.stroke()}
 BR.forEach(([f,to,l,col])=>{const a=seg(t,st(f)+.9,st(f)+1.5);if(a<=0)return;const p=n[f],q=n[to],same=p.y==q.y,y=p.y-24,x0=same?p.x+22:p.x,y0=same?y:p.y-30,x1=same?q.x-26:q.x,y1=same?y:q.y+122;
  x.save();x.globalAlpha=a;x.setLineDash([9,8]);x.strokeStyle=x.fillStyle=col;x.lineWidth=3;x.beginPath();x.moveTo(x0,y0);x.lineTo(x1,y1);x.stroke();
  const an=M.atan2(y1-y0,x1-x0);x.setLineDash([]);x.beginPath();x.moveTo(x1+8*M.cos(an),y1+8*M.sin(an));x.lineTo(x1-8*M.cos(an-.6),y1-8*M.sin(an-.6));x.lineTo(x1-8*M.cos(an+.6),y1-8*M.sin(an+.6));x.fill();x.restore();
  const nx=n[f+(to>f?1:-1)];chip(same?(p.x+nx.x)/2:(x0+x1)/2,same?y:(y0+y1)/2,l,24,col,'#141214',a)});
 S.forEach(([tg,nm,ln,ch,ac],j)=>{const p=n[j],lit=t>=st(j),pop=B(seg(t,st(j),st(j)+.5));
  x.fillStyle=lit?ac:'#3a363c';x.beginPath();x.arc(p.x,p.y,lit?16+4*M.sin(M.PI*seg(t,st(j),st(j)+.4)):12,0,7);x.fill();
  T(tg,p.x,p.y+40,24,lit?'#ff6b7d':'#6b6670',700);T(nm,p.x,p.y+74,32,lit?'#f4f2f0':'#8a8590',700);T(ln,p.x,p.y+108,24,lit?'#c9c7cf':'#6b6670',400);
  ch.forEach((s,i)=>chip(p.x,p.y-70-i*48,s,24,'#2e2a31','#e6e1f5',pop*seg(t,st(j)+.3+i*.25,st(j)+.6+i*.25)*3))});
 const fo=seg(t,TOT-.6,TOT);if(fo>0){x.globalCompositeOperation='destination-out';x.fillStyle='rgba(0,0,0,'+fo+')';x.fillRect(0,0,W,H);x.globalCompositeOperation='source-over'}}
const RM=matchMedia('(prefers-reduced-motion: reduce)').matches;let t0=null;
function fr(ms){if(t0===null)t0=ms;draw(((ms-t0)/1000)%TOT);requestAnimationFrame(fr)}
if(RM)draw(TE+1);else requestAnimationFrame(fr);
</script>
```

Recolour to the deck's palette (the embed can't read the deck's CSS variables or fonts: write hex values and a system font stack). Keep every text ≥ 24px, like the rest of the slide (an embed sits at slide scale; if you shrink it with `SC`, raise the sizes). The loop length `TOT` must equal the device video's length (Phase 4), so the device reaches its results screen when the line reaches RESULT.

---

## Phase 3: Flows, prototypes and media

- **Flows first**, when `architecture-to-simple-flow` runs (see "Flows from an architecture diagram"): its steps decide the flow loop's `TOT`, and `TOT` decides each device video's length.
- **Reuse first.** If a prototype artifact for this flow exists, `Artifact read` it and record it.
- **Build only what is missing**, with the `figma-to-html-prototype` skill: load it with the Skill tool, pass the frames, the Phase 1 answers and the approved plan, and let it make its own artifact. Tell it the demo length the slide needs (the flow's `TOT` or the film's chapter timings) so its autoplay already fits before recording. Its rule holds here too: never invent UI that is not in the frames. Put the prototype's link in the report, then record it in Phase 4.
- **No Figma and no prototype:** show static screenshots in the device frame (a still, no video) and list the flow under open items.
- **One frame look per deck.** Pick one device frame and use it on every slide (same colour, same tilt direction unless a layout needs it mirrored). Mixed frames look careless.
- **Two device styles:** *Flat* (a straight screen inside a frame drawn on the slide, used next to flow animations, so nothing tilts against the diagram) and *3D tilted* (pre-composited transparent video, for cover, problem, concept, scenario, impact, roadmap).
- **Laptop** for web channels: record the prototype's whole MacBook stage (transparent background), no 3D tilt.
- **Logos and marks:** convert to the deck's needs (e.g. white on transparent) with PIL, crop to content, upload as an asset. Never re-draw a brand logo.

## Phase 4: Recording prototypes to video

Videos on slides are images with a clip: `<img src="/_blob/<still>" data-video="/_blob/<clip>" alt="…">` (mp4 H.264 or webm, ≤ 20 MB, ≤ 4 clips per slide). They loop from the moment the slide shows and can't be started by a click: give each film its own slide. Always upload a still (a representative frame), or the frame is dark in thumbnails and exports.

**Timing first.** Decide each video's length from its slide: the flow animation's `TOT`, or the film's chapter timings. If the prototype's own demo is faster or slower, change the timing in a *local copy* for the recording only (longer loading, shorter idle, fixed typing interval instead of `Math.random()`), and say so in the report. Never change the person's prototype artifact for this.

**Record frame by frame with a fake clock**, never with a screen recorder: every frame is exact and timing is reproducible.

```js
// rec.js  node rec.js <page.html> <outDir> <durationMs> [w=375] [h=812] [clickSel=#play] [hideSel]
const {chromium}=require('playwright');const fs=require('fs'),path=require('path');
const [,,page,out,dur,W='375',H='812',CLICK='#play',HIDE='.bar,.caption,.note,.steps,.kick']=process.argv;
(async()=>{const b=await chromium.launch();const p=await b.newPage({viewport:{width:+W,height:+H},deviceScaleFactor:2});
await p.clock.install({time:0});await p.clock.pauseAt(1000);
await p.goto('file://'+path.resolve(page));await p.waitForLoadState('load');await p.evaluate(()=>document.fonts.ready);
await p.addStyleTag({content:`${HIDE}{display:none!important}html,body{margin:0!important;padding:0!important;display:block!important;overflow:hidden!important}.stage{position:absolute!important;left:0;top:0}.phone{box-shadow:none!important;border-radius:0!important}:root{--s:1!important}`});
await p.evaluate(()=>{document.documentElement.style.setProperty('--s','1');window.__REC=true});await p.clock.runFor(100);
fs.rmSync(out,{recursive:true,force:true});fs.mkdirSync(out,{recursive:true});
const sync=t=>p.evaluate(t=>{for(const a of document.getAnimations()){if(a.__s===undefined){a.__s=t;a.pause()}a.currentTime=Math.max(0,t-a.__s)}},t);
const dt=1000/30;let t=0,i=0,clicked=!CLICK||CLICK==='-';
while(t<+dur-dt/2){if(!clicked&&t>=200){await p.evaluate(s=>document.querySelector(s).click(),CLICK);clicked=true}
 if(i%30===0)console.log((t/1000).toFixed(1)+'s',await p.evaluate(()=>document.body.dataset.step||''));
 await sync(t);await p.screenshot({path:`${out}/${String(i).padStart(5,'0')}.png`,omitBackground:true});i++;await p.clock.runFor(dt);t+=dt}
console.log('frames',i);await b.close()})();
```

- Get the page with `Artifact read` (it saves the full HTML), copy it to a scratch folder, apply timing edits there, run with the pre-installed Playwright (`require('playwright')`, no install).
- The printed `data-step` markers (the prototype skill's `mark()`) show where each screen lands in time. Check them against the slide's timings before encoding.
- To play two scenarios back to back, click the second scenario's button when the first one's button stops saying "Stop"; record until the second ends plus ~0.8 s.
- A laptop stage: viewport = the stage size (e.g. 880×540), hide the controls, keep `omitBackground` for transparency.

**Encode:**

```bash
# flat screen video (no alpha), sized to the slide's screen hole
ffmpeg -y -framerate 30 -i fr/%05d.png -vf "crop=iw-16:ih:8:0,scale=484:1096:flags=lanczos,format=yuv420p" -c:v libx264 -preset veryfast -crf 20 -movflags +faststart screen.mp4
# transparent video (3D phone or laptop): VP9 with alpha
ffmpeg -y -framerate 30 -i c/%05d.png -c:v libvpx-vp9 -pix_fmt yuva420p -crf 32 -b:v 0 -row-mt 1 device.webm
```

Crop to the screen hole's aspect ratio before scaling (a 375×812 screen into a 242×548 hole needs ~8px off each side), or the image stretches.

**3D tilted phone:** composite each recorded frame into this page, then encode as transparent webm. It sways gently (`rotateY -11±5°`), and fades to white at the loop ends to hide the jump.

```html
<!-- phone3d.html -->
<!doctype html><meta charset="utf-8"><style>
*{box-sizing:border-box;margin:0}html,body{width:600px;height:1040px;background:transparent;overflow:hidden}
.st{position:absolute;inset:0;perspective:1800px}.sh{position:absolute;left:110px;top:968px;width:380px;height:40px;border-radius:50%;background:radial-gradient(closest-side,rgba(0,0,0,.75),transparent)}
.ph{position:absolute;left:91px;top:70px;width:418px;height:877px;border-radius:70px;padding:4px;background:linear-gradient(100deg,var(--c1,#9B3A4E),var(--c2,#4A0F1C) 14%,var(--c1,#9B3A4E) 52%,var(--c2,#4A0F1C) 86%);box-shadow:0 50px 80px rgba(0,0,0,.55)}
.bz{width:100%;height:100%;border-radius:66px;background:#050506;padding:8px}.sc{position:relative;width:394px;height:853px;border-radius:58px;overflow:hidden;background:#fff}
#fr{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;object-position:50% 0}.isl{position:absolute;left:50%;top:12px;width:96px;height:28px;margin-left:-48px;border-radius:15px;background:#050506;z-index:6}
#wh{position:absolute;inset:0;background:#fff;opacity:0;z-index:4}</style>
<div class="st"><div class="sh"></div><div class="ph" id="ph"><div class="bz"><div class="sc"><div class="isl"></div><img id="fr"><div id="wh"></div></div></div></div></div>
```

```js
// comp.js  node comp.js <framesDir> <outDir> [mirror=0|1] [fps=30]   (phone3d.html next to it)
const {chromium}=require('playwright');const fs=require('fs'),path=require('path');
const [,,inD,out,MIR='0',FPS='30']=process.argv;const files=fs.readdirSync(inD).filter(f=>f.endsWith('.png')).sort(),N=files.length,dt=1000/+FPS,L=N*dt;
(async()=>{const b=await chromium.launch({args:['--allow-file-access-from-files']});const p=await b.newPage({viewport:{width:600,height:1040},deviceScaleFactor:1.5});
await p.goto('file://'+path.resolve(__dirname,'phone3d.html'));fs.rmSync(out,{recursive:true,force:true});fs.mkdirSync(out,{recursive:true});
for(let i=0;i<N;i++){const t=i*dt;await p.evaluate(async([src,t,L,m])=>{const im=document.getElementById('fr');im.src=src;await im.decode();
 const k=Math.sin(2*Math.PI*t/L),s=m?-1:1;document.getElementById('ph').style.transform=`rotateY(${s*(-11+5*k)}deg) rotateX(${4-Math.abs(k)}deg)`;
 const e=L-t;document.getElementById('wh').style.opacity=e<500?Math.min(1,(500-e)/350):(t<350?Math.max(0,1-t/350):0)},['file://'+path.resolve(inD,files[i]),t,L,MIR==='1']);
 await p.screenshot({path:`${out}/${String(i).padStart(5,'0')}.png`,omitBackground:true})}
console.log('composited',N);await b.close()})();
```

Set `--c1`/`--c2` on `.ph` to the deck's frame colour. `mirror=1` tilts the other way (for a phone on the left of a slide). Place the result as a 600×1040 box (`object-fit:contain`); the phone itself sits roughly in its middle 420px.

**Flat phone on a slide:** the screen video goes in an `<img data-video>` with `border-radius` equal to the frame's inner radius and slightly smaller than the hole (1-2px inset), so no white corners peek outside the frame. The frame itself is drawn around it (a bordered `<div>` ring, or the flow embed's canvas with the screen area cleared). Look at a corner crop before publishing.

Upload all clips and stills in one `asset:true` call with `file_paths`.

## Phase 5: Build the deck

Follow the Slides type's own steps (index, `deck.css`, three slides per send, uploads, design system install). On top of them:

**Hierarchy and reading order.** Every slide reads in one direction: eyebrow (small caps, accent) → title (the statement) → one framing line → the evidence (device, flow, numbers) → footnote (source). Put the device on the side the eye reaches last in that slide's pattern, and keep the title at the same height on every content slide so it never hops. One idea per slide; the biggest thing on the slide is the thing to remember.

**Text sizes.** Nothing under 24px on the slide (embeds: check after scaling). Titles 72-88px, hero numbers 110-130px, card metrics 72-80px, body 26-32px. Copy is short: a line of 2-4 words under each step, sentences under 20 words.

**Motion.** Every reveal plays by itself on arrival unless the speaker needs to pace it: staged CSS `animation-delay` (formatted decks) or `data-build-in="… auto"` (inline decks with no `format` key). Use click steps (fragments or build-ins without `auto`) only where the presenter talks between reveals. Never more than ~1 s before the slide is complete, except films and flow loops. Between slides use `data-transition="fade"` (on the slide being left); `magic` only when the same device stays in place across two slides (same `id` on both).

**Embeds.** `x-embed` is a sandbox: ≤ 16 KB, ≤ 8 per slide, a direct pinned child of the section, no network, no deck fonts (system font stack), transparent until painted. Use one canvas per embed. Text inside is invisible to the editor and to screen readers: say what it shows in the notes.

**Numbers.** Every figure carries its source and date on the slide (footnote) and in the notes. Mark indicative or estimated numbers with an asterisk and a caveat line. Missing figures stay as visible placeholders (`[$__]`), listed in the report. Never round a figure into a new claim.

**Status honesty.** Concepts, designs and roadmap items carry a visible label ("Design preview", "Next Capabilities Development", "screens are concepts"). Prototype content that is example data says "examples only".

**Speaker notes.** Every slide gets an `<aside>`: what to say (2-5 sentences, in the language the person chose), what the animation or film shows step by step, and the sources with page numbers. Notes are readable by anyone with the link; never put private data there.

**Copy style.** No em dash in slide text or notes (use a comma, colon or a new sentence). No AI-sounding titles ("It's not X, it's Y", "The magic moment"). Use the product's own names for things.

## Phase 6: Check, then report

Before reporting, check what you built, not what you meant:

- Render each slide (the `artifact-emulator` skill, or the type's `viewer.md` method). For embeds, render the embed alone at its real size and step its clock to 3-4 moments (start, middle, at RESULT, end) with `page.clock.install` + `runFor`.
- Look for: text overlapping text, chips covering labels, branch lines crossing words, text clipped at an edge, white corners around videos, a device covering a title, anything under 24px.
- Check sync: the device reaches its final screen at the same second the flow reaches RESULT (± 0.5 s).
- Every number on a slide appears in your source map.
- Each flow slide built from an architecture diagram matches its spec: same steps, same order, every branch in `BR`, and `architecture-to-simple-flow`'s `check` passes.
- Fix in one pass, then report.

**Report** (in the person's language, short): what the deck covers (one line per section), what plays by itself, what you assumed, placeholders to fill, things labelled as concept, and what you changed in prototype copies for recording. Offer one natural next step.

## Working on the deck later

People edit decks in the page between your turns. Before every change: read the files you will touch (`Artifact read` with `paths`), change only what was asked, and publish only those files. If a publish warns that a page-saved version was replaced and you did not read it first, tell the person which slide may have lost their edit. When asked for a small change, make only that change; suggest bigger improvements instead of applying them.

## Pitfalls already paid for

- Text and spans: a phrase inside a line keeps only colour, bold, italic and underline. A different size or a pill must be its own block. For rows like "194K purchasers ▲19%" with mixed sizes, place separate pinned `<p>`s at measured x positions (measure text widths with Playwright after `document.fonts.load`).
- A `<div>` with more than 24 pinned children makes the slide read-only. Flatten into several hosts.
- A flow drawn straighter than its source gets questioned by the audience. Map every arrow.
- A chip, label or branch label added late often lands on an existing label. Re-render after every addition.
- A video placed in a hole with square corners shows white corners. Round it to the frame radius.
- Recording with real time gives drift and random typing. Always fake clock + fixed intervals.
- A device video and a flow loop of different lengths drift apart within one loop. Same length, same start.
- Replacing a prototype on one slide but not on its siblings (cover, roadmap) leaves the story inconsistent. When a proto changes, list every slide that shows it and ask which to update.
- An impact slide rebuilt from a mock loses earlier requests (renamed labels, highlight badges). When following a new mock, say which earlier changes the mock drops and offer to keep them.
- A "next capability" shown without a badge reads as shipped.
- A flow typed straight from an HLD by hand drops a decision or keeps infrastructure as steps. Above ~8 components, go through `architecture-to-simple-flow` and its checker.
- A sub-skill asking its own questions again makes the person answer twice. Merge its questions into the one round and pass the answers on.
- PDF and PowerPoint exports show only stills: embeds flatten and videos show their still. Choose stills that tell the slide's point on their own (the results screen, the flow at RESULT), and mention this if the person plans to send the deck as a file.