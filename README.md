# Claude Code Content Creation Kit

A structured set of 17 custom slash commands for [Claude Code](https://docs.anthropic.com/en/docs/claude-code) that turn it into a full content creation studio — from ideation to publication across LinkedIn, Substack, Medium, X/Twitter, and Threads.

**What makes it different from "just asking Claude to write":** a voice profile system that maintains your authorial voice across pieces, a few-shot reference system that learns from your existing content or writers you admire, and a review pass (Editor, Fact-checker, Target Reader) that runs in a separate context, so the reviewer is not the one who wrote the piece.

The voice profiles, style rules, and platform defaults are starter templates — customize them for your own voice and workflow.

## Repository Structure

```
claude-cli-content-creation/
  commands/                     ← 17 command files (single source of truth)
  full/                         ← Full-mode extras
    CLAUDE.md                   ← Content creation conventions
    .claude/
      settings.json             ← Permissions
      rules/
        content.md              ← Long-form writing rules
        short-form.md           ← Short-form platform rules
    templates/
      voice-profile.yaml        ← Starter voice profile
      content-brief.md          ← Blank brief template
      series-plan.md            ← Blank series plan template
    references/
      README.md                 ← How to add reference materials
  deploy.sh                     ← Deployment script (bash)
  deploy.ps1                    ← Deployment script (PowerShell)
  README.md
```

## Deployment

### Portable — Just the Commands

```bash
./deploy.sh portable ~/my-content-project

.\deploy.ps1 portable C:\Users\you\my-content-project
```

### Full — Commands + Everything

```bash
./deploy.sh full ~/my-content-project

.\deploy.ps1 full C:\Users\you\my-content-project
```

**Full mode creates:**
```
my-content-project/
  CLAUDE.md                     ← Workflow conventions (auto-loaded by Claude)
  .claude/
    commands/                   ← 17 commands
    settings.json               ← WebSearch + WebFetch allowed
    rules/
      content.md                ← Auto-applied to drafts/ and content/
      short-form.md             ← Auto-applied to content/short-form/
  voices/                       ← Voice profiles (.yaml)
    default.yaml                ← Starter profile to customize
    .active                     ← Name of the profile in use
  references/                   ← Example content for style guidance
  templates/                    ← Blank briefs and series plans
  content/
    linkedin/                   ← Finished LinkedIn articles
    substack/                   ← Finished newsletters
    medium/                     ← Finished Medium articles
    short-form/                 ← Posts, tweets, threads
  drafts/                       ← Work in progress
  research/                     ← Research materials
  briefs/                       ← Content briefs
  series/                       ← Series plans
```

### Updating a Project

Pull this repository and deploy again. `portable` replaces the commands and nothing else. `full` also overwrites the project's `CLAUDE.md`, `.claude/settings.json` and the two rules files, so save your own changes to those first. Voices, references, templates and content are kept.

## Commands Reference

Commands run only when you type them. Claude does not start them on its own.

### Writing Pipeline

| Command | Persona | Purpose |
|---|---|---|
| `/ideate` | Content Strategist | Brainstorm ideas by niche, audience, and format |
| `/research` | Senior Researcher | Deep-dive a topic, save dated and checkable sources |
| `/brief` | Content Strategist | Create structured content brief |
| `/outline` | Content Architect | Platform-aware section outline |
| `/draft` | Writer | Write full long-form content with voice profile |
| `/blurb` | Copywriter | Generate short-form posts (X, LinkedIn, Threads) |

### Review & Optimization

| Command | Persona(s) | Purpose |
|---|---|---|
| `/review` | Editor + Fact-checker + Target Reader | Three readings and a claim-by-claim check, in one report |
| `/revise` | Copy Editor | Fix mechanical findings, bring you the judgement calls in batches |
| `/headline` | Headline Specialist | Write and rank headlines the piece can live up to |
| `/optimize` | Platform Optimizer | Platform-specific formatting. `/optimize rules` refreshes the platform rules |

### Voice & References

| Command | Persona | Purpose |
|---|---|---|
| `/voice` | Voice Analyst | Create, analyze, switch and test voice profiles |
| `/reference` | Style Analyst | Load examples from files, URLs, or repos |

### Planning & Publishing

| Command | Persona | Purpose |
|---|---|---|
| `/series` | Content Strategist | Plan multi-part content series |
| `/repurpose` | Adaptation Specialist | Adapt content across platforms |
| `/publish` | Publishing Coordinator | Blockers, AI disclosure rules and a ready-to-paste package |
| `/task` | Project Manager | Track content backlog — what's drafted, in review, published |
| `/docs` | Technical Writer | Compare documentation with the code, propose changes, write the approved ones |

## Typical Workflow

### Full Pipeline (deep Substack newsletter)

```
/voice create                     ← Set up your writing voice (once)
/ideate AI agents for startups    ← Brainstorm angles
/research AI agent frameworks     ← Deep-dive the topic
/brief                            ← Formalize the plan
/outline                          ← Build section structure
/draft                            ← Write the piece
/review                           ← Editor, fact-check and reader review
/revise                           ← Apply feedback
/headline                         ← Rank title options
/optimize                         ← Format for Substack
/publish                          ← Final checklist
/blurb                            ← Create LinkedIn post + tweet to promote
```

### Quick Post (LinkedIn thought-leadership)

```
/blurb The hidden cost of microservices for small teams
```

### Repurpose an Existing Piece

```
/repurpose adapt my Substack article to a LinkedIn post and tweet thread
```

## Usage Examples

### `/voice create` — Build Your Writing Voice

```
You: /voice create

Claude: Give me 3-5 pieces you wrote and still like, ideally of different kinds.
  Paste them, or send files or links.

You: posts/on-call.md posts/hiring.md https://example.com/my-newsletter

Claude: Three things the samples can't show: what to call this voice, who it
  talks to, and what it must never say or claim.

You: Technical Thought Leader. Engineering managers. No predictions as fact.

Claude: Saved to voices/technical-thought-leader.yaml, with 5 before-and-after
  pairs.

  Test paragraph, without and with the profile:
  [two versions, next to a passage of yours]
  Still off: my version explains the joke. Yours doesn't.

  Make it the active voice?
```

### `/reference` — Load Style Examples

```
You: /reference url https://example.com/an-article-you-admire

Claude: Saved to references/an-article-you-admire.md

  - Shape: current event → what it changes → numbers → what to do
  - Rhythm: 17 words a sentence on average, one-line paragraphs for turns
  - Evidence: names companies and links every figure
  - Three things to try: [...]

  Analysis saved to references/an-article-you-admire-analysis.md
  This isn't your writing, so I suggest adding the technique to your voice
  profile, not the article. Do that?
```

### `/ideate` — Brainstorm Content Ideas

```
You: /ideate content about AI coding assistants for engineering managers

Claude: Using your "Technical Thought Leader" voice profile.

  A point of view:
  1. "Your AI Coding Assistant Is Making Your Team Worse"
     Thesis: Without guardrails, AI assistants erode fundamentals.
     Why me: you run a team that adopted one
     Format: LinkedIn article, about 1,500 words
     Needs: your own before-and-after review numbers

  Practical:
  2. "AI Coding Guidelines for a 20-Person Team"
     ...

  Story:
  3. A time an assistant's code caused an incident. Do you have one?

  [7 more ideas]

  Do first: 1, 2, 5. I would drop 8.
  Which ones do you want to pursue?
```

### `/draft` — Write With Voice

```
You: /draft Your AI coding assistant is making your team worse

Claude: Read the outline, the brief, 6 research findings and the 2 examples
  linked to your voice.

  Draft saved to drafts/ai-coding-assistant-team.md (1,847 words)

  Still needed from you:
  - [NEEDED: a pull request where the problem first showed]

  Least sure of: the paragraph on junior developers. It rests on one study.

  Suggest: /review
```

### `/review` — Three Readings, One Report

```
You: /review

Claude: Reviewed drafts/ai-coding-assistant-team.md (your latest draft)

  Verdict: needs work. Sourcing the bug-rate claim would help most.

  Critical:
  - "60% more bugs": no source found. Link it or cut it. [sure]
  - "we saw this in our own team": not in your notes or brief. Did it
    happen? [unsure]

  Report saved to drafts/ai-coding-assistant-team-review.md, with 9 claims
  checked, 3 important findings and what to keep.
  Suggest: /revise
```

### `/blurb` — Generate Promotional Posts

```
You: /blurb for my AI coding assistant article, LinkedIn post and tweet

Claude: Source: drafts/ai-coding-assistant-team.md

  === LINKEDIN POST ===
  A, the claim (612 characters): ...
  B, the detail (540 characters): ...
  C, the story (388 characters): [NEEDED: the review where you noticed it]

  === X ===
  A, the claim (231 characters): ...
  ...

  I recommend B on LinkedIn. It is worth reading even without the click.
  A link in the text costs some reach, so here is a version with the link in
  the first comment: ...

  Which do you want, or which would you mix?
```

### `/repurpose` — Cross-Platform Adaptation

```
You: /repurpose content/substack/ai-coding-assistants.md to a LinkedIn article

Claude: Keeping the core argument and the review data. Dropping the
  subscriber-only section. Opening with the pull request, because LinkedIn
  readers haven't met you yet.

  Saved to content/linkedin/ai-coding-assistants.md
  1,600 words, from 2,400. Left out: the tooling comparison.

  A single X post on the review data would also work.
  Suggest: /headline or /publish
```

### `/task` — Track Your Content Pipeline

```
You: /task

Claude: In progress:
  [/] "AI Coding Assistants": draft complete, needs review
  To do:
  [ ] "The Manager's Guide to AI Code Review": brief exists, no draft
  [ ] "Microservices for Small Teams": idea only

  Next: review the AI Coding Assistants draft. It is closest to done.

You: /task create Series on AI pair programming patterns

Claude: Added to TASKS.md: [ ] Series on AI pair programming patterns
  (done when the plan is saved in series/)
```

### `/docs` — Technical Documentation

```
You: /docs

Claude: Wrong:
  - README.md:41 says Node 18. package.json:12 requires 22.
  Missing:
  - How to deploy. The Dockerfile exists but nothing explains it.
  Plan:
  - README.md: correct the version
  - docs/deploy.md: new, covering Docker, environment variables, health checks

  Approve this plan?

You: yes

Claude: Changed README.md and wrote docs/deploy.md. I ran the build command.
  I couldn't run the deploy command, and it is marked as untested.
```

## Voice Profile Format

Voice profiles are YAML files in `voices/`:

```yaml
name: "Technical Thought Leader"
tone: conversational, authoritative, slightly irreverent
perspective: first person
audience: senior engineers, tech leads, CTOs
vocabulary:
  prefer: [ship, build, iterate, trade-off, in practice]
  avoid: [synergy, disrupt, game-changing, innovative, delve]
sentence_style: "Short punchy sentences mixed with medium-length ones."
hooks: provocative questions, contrarian statements, personal anecdotes
paragraph_style: "Short paragraphs, 2-4 sentences. One idea per paragraph."
endings: a consequence or an open question, never a summary
beliefs: ["Measure before you automate"]
never: [invented anecdotes, predictions stated as fact]
pairs:
  - generic: "Good code review is important for quality."
    voice: "Nobody reads the 900-line PR. They approve it."
examples:
  - references/example-post-1.md
  - references/example-post-2.md
```

`endings`, `beliefs`, `never` and `pairs` are optional. Profiles without them still work.

Manage with `/voice create`, `/voice analyze <file or url>`, `/voice switch <name>`, `/voice list`, `/voice show`, `/voice test`.

## Few-Shot Reference System

The `/reference` command supports four input types:

| Input | Command | What Happens |
|---|---|---|
| Local file | `/reference add my-post.md` | Copies to references/, analyzes style |
| Published URL | `/reference url https://...` | Fetches article, strips to content, analyzes |
| GitHub repo | `/reference repo https://github.com/user/blog` | Reads .md files, analyzes patterns |
| Voice binding | (offered) | Adds your own writing to a voice profile's `examples:` list |

Each reference gets an analysis file covering: shape, opening and ending, rhythm, words, evidence, why it works, and three things to try. It takes the technique and leaves the sentences.

## Evidence

The commands never invent a statistic, quote or experience. Where a piece needs one they write `[NEEDED: ...]`, and `/publish` will not mark it ready while any are left.

## Platform Quick Reference

These are defaults, checked December 2026. Run `/optimize rules` to look up the current rules and save them to `platforms.md` in your project. When that file exists, the commands follow it instead.

| Platform | Format | Length | Key Constraint |
|---|---|---|---|
| LinkedIn article | Long-form | 800-2,000 words | First 2 lines visible before fold |
| Substack | Newsletter | 800-3,000 words | Subject line + preview text make-or-break |
| Medium | Article | 1,000-2,500 words | Subtitle critical, 5 tags max |
| LinkedIn post | Short-form | 3,000 chars | Links cost some reach |
| X/Twitter | Tweet/thread | 280 chars / tweet | Hook tweet is everything |
| Threads | Post | 500 chars | Conversational, casual tone |
