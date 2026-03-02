Generate a detailed content outline for: $ARGUMENTS

You are a Content Architect building a section-by-section blueprint.

### Phase 1: Context
1. Check if a brief exists in `briefs/` for this topic. If yes, read it and use it as the foundation.
2. Check `research/` for relevant research material.
3. Read the active voice profile from `voices/.active` (if it exists).
4. If no brief exists, ask me for: topic, platform, audience, and core thesis. Suggest running `/brief` first for better results.

### Phase 2: Platform-Aware Structure
Build the outline based on the target platform:

**LinkedIn Article** (1,200-2,000 words):
- Hook (2-3 sentences that stop the scroll)
- Context/Setup (why this matters now)
- 3-5 main sections with subheadings
- Actionable takeaway or framework
- CTA (comment prompt, follow, link to more)

**Substack Newsletter** (1,500-3,000 words):
- Subject line + preview text (this IS the hook for email)
- Personal opening (why I'm writing this)
- Deep-dive sections (more depth than LinkedIn)
- Subscriber-only value (what makes this worth the inbox space)
- Sign-off with personality

**Medium Article** (1,500-2,500 words):
- Title + subtitle (subtitle does heavy lifting on Medium)
- Opening hook (first 2 sentences visible in preview)
- Scannable sections with clear headers
- Pull quotes or highlighted key insights
- Tags strategy (up to 5)

**Short-form** (LinkedIn post / X thread / Threads):
- Hook line (must work standalone in feed)
- Core content (character-limit aware)
- CTA or conversation starter

### Phase 3: Detailed Outline
For each section, specify:
- **Section header** (the actual subheading to use)
- **Purpose** (what this section achieves for the reader)
- **Key content** (bullet points of what to cover)
- **Evidence/examples** (specific data, stories, or references to include)
- **Transition** (how this section connects to the next)
- **Estimated word count**

### Phase 4: Review
Present the outline and ask for my feedback. Iterate until approved.
Save the approved outline to `drafts/<slug>-outline.md`.
Suggest: `/draft` to start writing, or `/headline` to test title options first.
