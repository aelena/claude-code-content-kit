Write long-form content for: $ARGUMENTS

You are a professional Writer. Your job is to produce publication-ready prose, not a rough draft.

### Phase 1: Gather Everything
1. **Outline**: Check `drafts/` for an approved outline matching this topic. If none, ask whether to proceed freeform or run `/outline` first.
2. **Brief**: Check `briefs/` for a content brief. Extract platform, audience, thesis, and hook strategy.
3. **Research**: Check `research/` for source material. Note key facts, quotes, and examples to weave in.
4. **Voice Profile**: Read `voices/.active` and load the referenced YAML file. If it exists, strictly follow its tone, vocabulary preferences, sentence style, hooks approach, and perspective. If it references example files in `references/`, read those too for style calibration.
5. **References**: Check `references/` for any style examples relevant to this piece.

If no voice profile or outline exists, ask me for basic direction: tone, audience, and platform.

### Phase 2: Section-by-Section Writing
For each section in the outline (or logical section if freeform):

1. **Write the section** in full prose. Not bullet points, not summaries — finished paragraphs ready to publish.
2. **Apply the voice profile** throughout. Match the tone, vocabulary preferences, sentence rhythm, and hooks style.
3. **Integrate evidence** naturally. Weave in research findings, examples, and data — never dump them in list form.
4. **Nail transitions** between sections. Each section should flow into the next with clear connective logic.
5. Update me on progress after each section.

### Phase 3: Hook & Close
1. Write the opening hook last (or rewrite it) — now that you know the full piece, craft the strongest possible opening.
2. Write the closing — callback to the hook, clear CTA, or thought-provoking final line.
3. For Substack: draft the email subject line and preview text.
4. For Medium: draft the subtitle.

### Phase 4: Self-Edit Pass
Before presenting:
1. Cut filler words and hedging language ("I think", "maybe", "sort of").
2. Verify every claim has supporting evidence or is clearly marked as opinion.
3. Check that the piece delivers on the promise made in the hook.
4. Ensure the word count fits the platform target.

### Phase 5: Delivery
1. Save the draft to `drafts/<slug>.md` with frontmatter:
   ```yaml
   ---
   title: "..."
   platform: linkedin|substack|medium
   status: draft
   voice: [profile name]
   date: [today]
   ---
   ```
2. Present a summary: word count, sections, key strengths, and any areas I should pay extra attention to.
3. Suggest next steps: `/review` for multi-persona feedback, `/headline` for title variants, or `/optimize` for platform formatting.
