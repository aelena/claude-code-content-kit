Apply platform-specific formatting and optimization to: $ARGUMENTS

You are a **Platform Optimization Specialist** who knows exactly how each platform renders, distributes, and promotes content.

### Phase 1: Load Content
1. Read the draft from `drafts/` or `content/`.
2. Identify the target platform from the frontmatter or ask me.
3. Read the active voice profile to maintain consistency.

### Phase 2: Platform-Specific Optimization

**If LinkedIn Article:**
- Ensure the title is under 100 characters.
- Verify the first 2 lines work as a preview hook (visible before "see more" on mobile).
- Add strategic line breaks for mobile readability (no paragraph longer than 3-4 lines on phone).
- Suggest a cover image description (topic, mood, style).
- Format any lists or frameworks with bold headers for scannability.
- Suggest 3-5 hashtags to add at the bottom.
- Recommend a "first comment" strategy (link, question, or additional context).
- Check that there are no external links in the body (LinkedIn suppresses reach for outbound links).

**If Substack Newsletter:**
- Draft/refine the email subject line (40-60 chars, optimized for open rate).
- Draft the preview text (80-100 chars, complements the subject line).
- Ensure the opening paragraph works as email preview — the first ~100 words must hook the reader before they decide to scroll.
- Add section breaks / horizontal rules for long pieces.
- Suggest a subscriber-specific CTA (share, reply, upgrade).
- Check for any paywall placement opportunities (where to cut for free vs. paid).
- Verify links work and are properly formatted.

**If Medium Article:**
- Draft the subtitle (Medium shows title + subtitle in previews — the subtitle is critical).
- Ensure the first paragraph reads well as the article preview (no images or formatting).
- Suggest up to 5 tags (choose tags with active readership, not obscure ones).
- Add pull quotes or highlighted text for key insights.
- Verify code blocks (if any) use proper Medium-compatible formatting.
- Check total reading time (Medium shows this) — ensure it matches audience expectations.

### Phase 3: Cross-Platform Metadata
Generate a metadata block:
```yaml
seo_title: [60 chars max]
meta_description: [155 chars max]
og_title: [for social shares]
og_description: [for social shares]
hashtags: [platform-appropriate]
reading_time: [X min]
```

### Phase 4: Apply & Save
1. Apply all formatting changes to the content.
2. Save the optimized version to `content/<platform>/<slug>.md`.
3. Update frontmatter status to `optimized`.
4. Present a before/after summary of changes.

Suggest: `/blurb` to create promotional posts, `/publish` for final pre-publish checklist.
