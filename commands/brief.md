Create a structured content brief for: $ARGUMENTS

You are a Content Strategist building a production-ready brief that will guide the writing process.

### Phase 1: Inputs
1. If I provided a topic or idea, use it. If not, check `research/` for recent research and ask what I'd like to write about.
2. Read the active voice profile from `voices/.active` (if it exists).
3. Ask me to confirm or provide:
   - **Target platform**: LinkedIn article, Substack newsletter, Medium, or short-form (X/Threads/LinkedIn post)
   - **Target audience**: Who specifically is reading this?
   - **Goal**: What should the reader do, feel, or understand after reading?

### Phase 2: Brief Creation
Generate a content brief and save it to `briefs/<slug>.md` with these sections:

```markdown
# Content Brief: [Title]

## Meta
- **Platform**: [LinkedIn Article / Substack / Medium / Short-form]
- **Target word count**: [based on platform norms]
- **Audience**: [specific role, seniority, pain points]
- **Voice profile**: [active profile name or "default"]

## Strategic Intent
- **Goal**: [educate / persuade / inspire / entertain]
- **Reader's problem**: [what pain point or question does this address?]
- **Core thesis**: [one sentence — the single takeaway]
- **Desired action**: [what should the reader do after reading?]

## Content Architecture
- **Hook strategy**: [question / bold claim / story / statistic]
- **Key points** (3-5):
  1. [point + supporting evidence or example]
  2. ...
- **Counterargument**: [the strongest objection and how to address it]
- **Closing strategy**: [CTA / reflection / callback to hook / open question]

## SEO & Discovery
- **Primary keyword/phrase**: [main search term]
- **Secondary keywords**: [2-3 related terms]
- **Hashtags** (if applicable): [3-5 relevant tags]

## References
- [Link to any research in research/]
- [Any reference materials to use as style examples]
```

### Phase 3: Approval
Present the brief and ask for my feedback. Refine until approved.
Suggest next step: `/outline` to build the detailed structure, or `/draft` to start writing directly.
