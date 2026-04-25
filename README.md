# Claude Code Content Creation Kit

A structured set of 17 custom slash commands for [Claude Code](https://docs.anthropic.com/en/docs/claude-code) that turn it into a full content creation studio — from ideation to publication across LinkedIn, Substack, Medium, X/Twitter, and Threads.

**What makes it different from "just asking Claude to write":** a voice profile system that maintains your authorial voice across pieces, a few-shot reference system that learns from your existing content or writers you admire, and a multi-persona review pipeline (Editor, Technical Reviewer, SEO/GEO Advisor) that catches issues before you publish.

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

## Commands Reference

### Writing Pipeline

| Command | Persona | Purpose |
|---|---|---|
| `/ideate` | Content Strategist | Brainstorm ideas by niche, audience, and format |
| `/research` | Senior Researcher | Deep-dive a topic, save sources |
| `/brief` | Content Strategist | Create structured content brief |
| `/outline` | Content Architect | Platform-aware section outline |
| `/draft` | Writer | Write full long-form content with voice profile |
| `/blurb` | Copywriter | Generate short-form posts (X, LinkedIn, Threads) |

### Review & Optimization

| Command | Persona(s) | Purpose |
|---|---|---|
| `/review` | Editor + Tech Reviewer + SEO Advisor | Three-pass review with consolidated report |
| `/revise` | Copy Editor | Interactive revision from review findings |
| `/headline` | Headline Specialist | Generate and score headline variants |
| `/optimize` | Platform Optimizer | Platform-specific formatting pass |

### Voice & References

| Command | Persona | Purpose |
|---|---|---|
| `/voice` | Voice Analyst | Create, analyze, switch voice profiles |
| `/reference` | Style Analyst | Load examples from files, URLs, or repos |

### Planning & Publishing

| Command | Persona | Purpose |
|---|---|---|
| `/series` | Content Strategist | Plan multi-part content series |
| `/repurpose` | Adaptation Specialist | Adapt content across platforms |
| `/publish` | Publishing Coordinator | Pre-publish checklist and packaging |
| `/task` | Project Manager | Track content backlog — what's drafted, in review, published |
| `/docs` | Technical Writer | Analyze codebase and generate project documentation (for technical content) |

## Typical Workflow

### Full Pipeline (deep Substack newsletter)

```
/voice create                     ← Set up your writing voice (once)
/ideate AI agents for startups    ← Brainstorm angles
/research AI agent frameworks     ← Deep-dive the topic
/brief                            ← Formalize the plan
/outline                          ← Build section structure
/draft                            ← Write the piece
/review                           ← Editor + Tech + SEO review
/revise                           ← Apply feedback
/headline                         ← Test title variants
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

Claude: Let's build your voice profile. First question:
  What's a name for this voice?

You: Technical Thought Leader

Claude: Describe the tone in 3-5 adjectives.

You: Direct, conversational, slightly contrarian, authoritative

Claude: What words or phrases should be avoided?

You: synergy, game-changing, innovative, delve, at the end of the day

Claude: [continues questionnaire...]

  Voice profile saved to voices/technical-thought-leader.yaml
  Set as active profile.
```

### `/reference` — Load Style Examples

```
You: /reference url https://newsletter.pragmaticengineer.com/p/some-article

Claude: Fetched and saved to references/pragmatic-engineer-article.md

  Style analysis:
  - Tone: authoritative but conversational, data-driven
  - Hooks: usually starts with a current event or announcement
  - Structure: context → analysis → implications → actionable takeaways
  - Sentences: medium length, minimal jargon, lots of specific examples
  - Distinctive: uses inline data tables, cites specific companies/people

  Analysis saved to references/pragmatic-engineer-article-analysis.md
  Link this to a voice profile?

You: yes, Technical Thought Leader

Claude: Added to voices/technical-thought-leader.yaml examples list.
```

### `/ideate` — Brainstorm Content Ideas

```
You: /ideate content about AI coding assistants for engineering managers

Claude: Using your "Technical Thought Leader" voice profile.

  Thought Leadership:
  1. "Your AI Coding Assistant Is Making Your Team Worse"
     Hook: "We measured. Juniors using Copilot wrote 40% more code — and 60% more bugs."
     Thesis: Without guardrails, AI assistants erode fundamentals.
     Format: LinkedIn article, Medium

  2. "The Manager's Guide to AI-Assisted Code Review"
     Hook: "AI wrote the PR. Now what?"
     Thesis: Code review culture needs to evolve when AI is the first author.
     Format: Substack newsletter (deep enough for a series)

  Practical:
  3. "How I Set Up AI Coding Guidelines for a 20-Person Team"
     Hook: "It took us 3 failed experiments and one production outage."
     ...

  [8 more ideas]

  Top 3 by resonance x feasibility:
  1. #1 — contrarian, data-friendly, viral potential
  2. #3 — practical, shareable, evergreen
  3. #2 — depth, series potential

  Which ones interest you?
```

### `/draft` — Write With Voice

```
You: /draft Your AI coding assistant is making your team worse

Claude: Found:
  - Brief: briefs/ai-coding-assistant-team.md
  - Research: research/ai-coding-assistants/
  - Voice: Technical Thought Leader (conversational, direct, contrarian)
  - Reference examples: 2 files linked to voice profile

  Writing Section 1: The Hook...
  Writing Section 2: The Data...
  [section by section]

  Draft complete. Saved to drafts/ai-coding-assistant-team.md
  Word count: 1,847 (target: 1,500-2,000)

  Suggest: /review for multi-persona feedback
```

### `/review` — Three-Persona Review

```
You: /review

Claude: Reviewing drafts/ai-coding-assistant-team.md

  === EDITOR REVIEW ===
  Hook strength: 9/10 — the data claim is specific and surprising
  Structure: 8/10 — Section 3 could be tighter, the anecdote runs long
  [detailed findings]

  === TECHNICAL REVIEW ===
  Accuracy: 7/10 — the "60% more bugs" claim needs a source
  Depth: 8/10 — good balance for the audience
  [detailed findings]

  === SEO/GEO REVIEW ===
  Headline: 7/10 — provocative but missing primary keyword
  Keywords: 6/10 — "AI coding assistant" absent from first 100 words
  [detailed findings]

  CONSOLIDATED REPORT:
  Overall: 7.5/10

  Critical:
  - Source the bug-rate claim or soften to "in our experience"

  Important:
  - Tighten Section 3 anecdote (cut ~150 words)
  - Add "AI coding assistant" to opening paragraph

  Report saved to drafts/ai-coding-assistant-team-review.md
  Run /revise to work through these interactively.
```

### `/blurb` — Generate Promotional Posts

```
You: /blurb for my AI coding assistant article, LinkedIn post and tweet

Claude: Source: drafts/ai-coding-assistant-team.md

  === LINKEDIN POST ===

  Variant A (Question Hook):
  "What happens when your junior devs write 40% more code — but 60% more bugs?

  We gave our team AI coding assistants 6 months ago.
  The productivity numbers looked incredible.
  The code review numbers told a different story.

  Here's what we learned about AI-assisted development
  when you actually measure what matters: [key insight]

  What's been your team's experience?

  #AIAssistants #EngineeringManagement #SoftwareDevelopment"
  (847 chars)

  Variant B (Bold Statement):
  ...

  === TWEET ===
  ...

  Which variants do you prefer?
```

### `/repurpose` — Cross-Platform Adaptation

```
You: /repurpose my Substack newsletter to a LinkedIn article and tweet thread

Claude: Source: content/substack/ai-coding-assistants.md (2,400 words)

  Adaptation strategy:
  - LinkedIn article: Keep the core argument, cut the subscriber-specific
    sections, shorten by ~800 words, add LinkedIn-style CTA
  - Tweet thread: Extract the 5 key insights as individual tweets,
    write new hook tweet, add CTA tweet at the end

  Proceed?

You: yes

Claude: LinkedIn article saved to content/linkedin/ai-coding-assistants.md (1,600 words)
  Tweet thread saved to content/short-form/x-ai-coding-assistants.md (7 tweets)
```

### `/task` — Track Your Content Pipeline

```
You: /task

Claude: Current content roadmap:
  [/] "AI Coding Assistants" — draft complete, needs review
  [ ] "The Manager's Guide to AI Code Review" — brief exists, no draft
  [ ] "Microservices for Small Teams" — idea only

  Recently published:
  [x] "Why We Chose SSE" — published to Substack + LinkedIn

  Suggested next: Review the AI Coding Assistants draft (/review)

You: /task create Series on AI pair programming patterns

Claude: Added to TASKS.md: "Series on AI pair programming patterns" [ ] Todo
```

### `/docs` — Technical Documentation

```
You: /docs

Claude: Analyzing codebase...

  Gap analysis:
  - docs/index.md — missing (no project overview)
  - docs/deploy.md — missing (Dockerfile exists but undocumented)
  - docs/design.md — missing (3 architectural patterns detected)

  Proposal:
  1. Create docs/index.md — project overview, core features, use cases
  2. Create docs/deploy.md — Docker setup, env vars, health checks
  3. Create docs/design.md — event-driven architecture, CQRS pattern

  Approve this plan?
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
examples:
  - references/example-post-1.md
  - references/example-post-2.md
```

Manage with `/voice create`, `/voice analyze <url>`, `/voice switch <name>`, `/voice list`.

## Few-Shot Reference System

The `/reference` command supports four input types:

| Input | Command | What Happens |
|---|---|---|
| Local file | `/reference add my-post.md` | Copies to references/, analyzes style |
| Published URL | `/reference url https://...` | Fetches article, strips to content, analyzes |
| GitHub repo | `/reference repo https://github.com/user/blog` | Reads .md files, analyzes patterns |
| Voice binding | (automatic) | Links analysis to voice profile's `examples:` list |

Each reference gets an analysis file covering: tone, structure patterns, hook style, sentence rhythm, vocabulary fingerprint, and replicable patterns.

## Platform Quick Reference

| Platform | Format | Length | Key Constraint |
|---|---|---|---|
| LinkedIn article | Long-form | 1,200-2,000 words | First 2 lines visible before fold |
| Substack | Newsletter | 1,500-3,000 words | Subject line + preview text make-or-break |
| Medium | Article | 1,500-2,500 words | Subtitle critical, 5 tags max |
| LinkedIn post | Short-form | ~3,000 chars | No outbound links (kills reach) |
| X/Twitter | Tweet/thread | 280 chars / tweet | Hook tweet is everything |
| Threads | Post | 500 chars | Conversational, casual tone |
