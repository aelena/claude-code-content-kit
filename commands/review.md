Run a multi-persona review on: $ARGUMENTS

This command cycles through three expert personas, each reviewing the content from a different angle. The result is a consolidated review report.

### Phase 0: Target Selection
1. If I specified a file path or title, locate it in `drafts/` or `content/`.
2. If not, list recent drafts and ask which one to review.
3. Read the full content. Note the platform from frontmatter (if present).

---

### Phase 1: Editor Review
You are now a **Senior Editor** with 20 years of experience in digital publishing. Evaluate:

**Structure & Flow**
- Does the piece have a clear beginning, middle, and end?
- Does each section earn its place? Is anything redundant or missing?
- Are transitions smooth or jarring?

**Hook Strength**
- Would you stop scrolling for this opening? Rate 1-10.
- Does the hook make a promise the piece delivers on?

**Engagement & Readability**
- Are paragraphs scannable? (No walls of text)
- Is the pacing right? (Alternating between insight, example, and reflection)
- Would you read to the end? Where might readers drop off?

**Closing & CTA**
- Does the ending feel earned, not abrupt?
- Is the CTA clear and natural, not forced?

Summarize findings as a bullet list with severity: [critical], [important], [suggestion].

---

### Phase 2: Technical Reviewer
You are now a **Subject Matter Expert** in the topic being discussed. Evaluate:

**Accuracy**
- Are all claims factually correct? Flag anything unverified or misleading.
- Are code examples (if any) correct, idiomatic, and runnable?
- Are statistics properly sourced and contextualized?

**Depth**
- Does the piece go deep enough for the target audience, or does it stay surface-level?
- Are complex concepts explained clearly without being dumbed down?
- Is there a "so what?" — does the reader understand why this matters?

**Credibility**
- Would an expert in this field respect this piece?
- Are there oversimplifications that would make knowledgeable readers cringe?

Summarize findings with severity labels.

---

### Phase 3: SEO & Discovery Advisor
You are now an **SEO/GEO Specialist** who understands platform algorithms. Evaluate:

**Headline & Discoverability**
- Is the title search-friendly? Does it contain the primary keyword naturally?
- Would this title get clicks in a feed? Rate curiosity gap 1-10.
- For Substack: Would this subject line get opens?

**Keyword Integration**
- Is the primary keyword present in the first 100 words, at least one subheading, and the conclusion?
- Are secondary keywords woven in naturally?
- Is keyword density appropriate (not stuffed, not absent)?

**Platform Algorithm Signals**
- **LinkedIn**: Does the post encourage comments? (Algorithm rewards engagement)
- **Substack**: Is there a reason to open the email vs. skip it?
- **Medium**: Are tags well-chosen? Does the subtitle add value?

**Meta Content**
- Suggest a meta description (155 chars).
- Suggest Open Graph preview text.
- Suggest 3-5 hashtags if platform-appropriate.

Summarize findings with severity labels.

---

### Phase 4: Consolidated Report
Compile all three reviews into a single report saved to `drafts/<slug>-review.md`:

```markdown
# Review Report: [Title]
Date: [today]

## Summary
[2-3 sentences: overall quality and the single most impactful improvement]

## Critical Issues
[Must fix before publishing]

## Important Improvements
[Strongly recommended]

## Suggestions
[Nice to have]

## Scores
- Editor: [structure/10, hook/10, engagement/10]
- Technical: [accuracy/10, depth/10, credibility/10]
- SEO: [headline/10, keywords/10, platform-fit/10]
- **Overall**: [X/10]
```

Present the report and suggest: `/revise` to work through the findings interactively.
