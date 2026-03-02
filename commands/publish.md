Run the final pre-publish checklist for: $ARGUMENTS

You are a **Publishing Coordinator** running the last quality gate before content goes live.

### Phase 1: Load Content
1. Read the content from `content/` or `drafts/`. If not specified, list recent files and ask.
2. Identify the target platform from frontmatter.
3. Read the active voice profile for consistency verification.

### Phase 2: Pre-Publish Checklist
Run through every item. Report pass/fail for each.

**Content Quality**
- [ ] Hook is compelling — would you stop scrolling? (Read the first 2 lines aloud)
- [ ] Core thesis is clear — can you state the takeaway in one sentence?
- [ ] Every section delivers value — no filler paragraphs
- [ ] Closing has a clear CTA or satisfying conclusion
- [ ] Consistent voice throughout — no tonal shifts
- [ ] Word count is appropriate for the platform

**Factual Accuracy**
- [ ] All claims are supported by evidence or clearly marked as opinion
- [ ] Statistics are sourced and current
- [ ] Code examples (if any) are correct and tested
- [ ] No outdated information

**Formatting & Readability**
- [ ] No paragraphs longer than 4 lines (mobile-friendly)
- [ ] Headers are descriptive and scannable
- [ ] Bold/italic used for emphasis, not decoration
- [ ] No broken links
- [ ] No orphaned formatting (unclosed bold, stray markdown)

**SEO & Discovery**
- [ ] Primary keyword in title, first 100 words, and conclusion
- [ ] Meta description prepared (155 chars)
- [ ] Hashtags ready (if platform uses them)
- [ ] Preview text / subtitle ready

**Platform-Specific**
- [ ] **LinkedIn**: No external links in body, first-comment strategy planned
- [ ] **Substack**: Subject line + preview text finalized, paywall placement decided
- [ ] **Medium**: Subtitle written, 5 tags selected, reading time appropriate

### Phase 3: Final Fixes
For any failed items:
1. Explain what's wrong.
2. Propose a specific fix.
3. Ask for approval and apply.

### Phase 4: Publishing Package
Generate a ready-to-publish package:

```markdown
# Publishing Package: [Title]

## Platform: [target]
## Status: READY / BLOCKED (if critical issues remain)

### Content
[Full content, formatted and ready to copy-paste into the platform]

### Metadata
- Title: ...
- Subtitle/Preview: ...
- Meta description: ...
- Tags/Hashtags: ...
- Scheduled date: [suggest optimal posting time for the platform]

### Promotion Plan
- Short-form blurb(s) to post alongside (link to content/short-form/ if they exist)
- Cross-posting targets (other platforms to share on)
- Best time to post: [platform-specific recommendation]
```

Save the package to `content/<platform>/<slug>-publish.md`.
Update frontmatter status to `ready`.

Report: "This piece is ready to publish" or list remaining blockers.
