# Content Creation Workspace

This project uses Claude Code custom commands to manage a structured content creation workflow — from research to publication across LinkedIn, Substack, Medium, and short-form social platforms.

## Workflow

The typical flow for a piece of content:

```
/ideate → /research → /brief → /outline → /draft → /review → /revise → /headline → /optimize → /publish
                                                                                          ↓
                                                                                       /blurb (promotional posts)
                                                                                       /repurpose (other platforms)
```

You don't need every step for every piece. A quick LinkedIn post might just need `/blurb`. A deep Substack newsletter might use the full pipeline.

## Commands

| Command | Persona | Purpose |
|---|---|---|
| `/ideate` | Content Strategist | Brainstorm content ideas for a niche/audience |
| `/research` | Senior Researcher | Deep-dive a topic, save sources to `research/` |
| `/brief` | Content Strategist | Create a structured content brief in `briefs/` |
| `/outline` | Content Architect | Build a platform-aware section outline |
| `/draft` | Writer | Write full long-form content, voice-profile-aware |
| `/blurb` | Copywriter | Generate short-form posts (X, LinkedIn, Threads) |
| `/review` | Editor + Tech Reviewer + SEO Advisor | Three-persona review cycle |
| `/revise` | Copy Editor | Interactive revision from review findings |
| `/headline` | Headline Specialist | Generate and score headline/subject-line variants |
| `/optimize` | Platform Optimizer | Platform-specific formatting pass |
| `/voice` | Voice Analyst | Create, analyze, and switch voice profiles |
| `/reference` | Style Analyst | Load example content for style guidance |
| `/series` | Content Strategist | Plan multi-part content series |
| `/repurpose` | Adaptation Specialist | Adapt content across platforms |
| `/publish` | Publishing Coordinator | Pre-publish checklist and packaging |

## Directory Conventions

- `voices/` — Voice profile YAML files. `voices/.active` tracks the current profile.
- `references/` — Example content and style analyses for few-shot guidance.
- `research/` — Research materials organized by topic.
- `briefs/` — Content briefs.
- `drafts/` — Work-in-progress content.
- `content/` — Finished content, organized by platform:
  - `content/linkedin/`
  - `content/substack/`
  - `content/medium/`
  - `content/short-form/`
- `series/` — Multi-part series plans.

## Voice Profiles

All writing commands respect the active voice profile. A profile defines:
- Tone, perspective, audience
- Preferred and banned vocabulary
- Sentence style and hook strategies
- Links to reference examples

Manage profiles with `/voice create`, `/voice analyze`, `/voice switch`, `/voice list`.

## Few-Shot References

Use `/reference` to load writing examples. Supports:
- Local markdown files
- Published article URLs (fetched and analyzed)
- Public GitHub repos (reads markdown files)

References are analyzed for style patterns and can be linked to voice profiles. Writing commands (`/draft`, `/blurb`, `/repurpose`) read linked references for style calibration.

## Platform Targets

| Platform | Format | Typical Length | Key Constraint |
|---|---|---|---|
| LinkedIn article | Long-form | 1,200-2,000 words | First 2 lines visible before fold |
| Substack newsletter | Long-form | 1,500-3,000 words | Subject line + preview text critical |
| Medium article | Long-form | 1,500-2,500 words | Subtitle matters, 5 tags max |
| LinkedIn post | Short-form | ~3,000 chars | No outbound links (kills reach) |
| X/Twitter | Short-form | 280 chars / thread | Hook tweet is everything |
| Threads | Short-form | 500 chars | Conversational, casual |
