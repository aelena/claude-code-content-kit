---
description: Run the last checks and assemble a ready-to-paste publishing package
argument-hint: "[file or title]"
disable-model-invocation: true
---

Final check before publishing: $ARGUMENTS

This prepares a package. It does not post anything.

## Load
Read the piece from `content/` or `drafts/`, its review report, and the active voice profile (`voices/.active`). If no file is named, list recent ones and ask.

## Blockers
Any of these stops publication:
- a `[NEEDED]` marker, placeholder or note to self still in the text
- a figure, quote or claim about a real person without a source that you have opened
- something told as my experience that I haven't confirmed
- a quotation that doesn't match its source word for word, or a long passage of someone else's work
- a link that fails or goes to the wrong place
- private information: client names, internal figures, addresses
- a critical finding in the review that is still open

Test them. Open the links, search the text for the markers, compare the quotes.

## AI disclosure
Tell me which rules apply to the platform, and leave the wording and the decision to me. If `platforms.md` exists, use its rules. As of December 2026:
- **Medium** [asks for a label](https://help.medium.com/hc/en-us/articles/22576852947223-Artificial-Intelligence-AI-content-policy) within the first two paragraphs on stories that use AI assistance. Stories mostly written by AI can't go behind its paywall, even when labelled. Outlining, spelling and fact-checking help don't count.
- **Substack** lets readers scan a post for AI-written text.
- **Elsewhere**: look up the current rule.

## Worth fixing
List these, but they don't block:
- the first two lines, read as a stranger would see them in a feed or inbox
- the title keeps its promise
- paragraphs that look like a wall of text on a phone
- subtitle, preview text, description, tags and image alt text

Propose each fix as finished text. Apply the mechanical ones and ask about the rest.

## Package
Save to `content/<platform>/<slug>-publish.md`:

```markdown
# Publishing Package: [Title]
**Platform**:
**Status**: READY / BLOCKED: [reason]

## Content
[final text, formatted for pasting into the platform]

## Details
- Title / subtitle or preview:
- Description:
- Tags:
- Image and alt text:
- AI disclosure: [the rule, and the wording if I want one]

## Promotion
- Posts to go with it: [files in content/short-form/]
- Where else it could go, and what would need to change
```

Suggest a time to post only from my own past results. General "best time to post" advice is weak. Set `status: ready` only when nothing blocks. Say "ready to publish", or list what is left.
