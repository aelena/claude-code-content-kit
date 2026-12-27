---
description: Turn a topic or idea into a one-page content brief
argument-hint: "[topic, idea or research slug]"
disable-model-invocation: true
---

Create a content brief for: $ARGUMENTS

## Inputs
Read the active voice profile (`voices/.active`), anything on this topic in `research/`, and any related plan in `series/`. With no topic given, list recent research and ask which to use.

Work out platform, audience and goal from those. Ask, in a single message, only for what you can't infer. Mark the rest as assumptions in the brief so I can correct them.

## Write the brief
Save to `briefs/<slug>.md`. Briefs made from the older template still work.

```markdown
# Content Brief: [Title]

## Meta
- **Platform**:
- **Target word count**: [what the idea needs, within the platform's range]
- **Audience**: [one specific reader and what they already know]
- **Voice profile**: [name or "none"]
- **Assumptions**: [what you inferred]

## Strategic Intent
- **Goal**: [educate / persuade / inspire / entertain]
- **Core thesis**: [one sentence someone could disagree with]
- **Reader's problem**: [what they came for]
- **Desired action**: [what they can do or see differently]
- **What only this piece has**: [experience, data, source or connection]

## Content Architecture
- **Hook strategy**: [the scene, fact or question to start from]
- **Key points**:
  1. [point, with a link to the evidence or NEEDED]
  2. ...
- **Counterargument**: [the strongest objection, and the honest answer to it]
- **Closing strategy**: [where the reader is left]

## SEO & Discovery
- **What readers would search for**: [their phrasing, in plain language]
- **Hashtags**: [only if the platform uses them]

## References & Sources
- [research, reference material, earlier pieces]

## Still needed from me
- [stories, numbers, permissions]
```

If "What only this piece has" is empty, say so plainly and suggest how to fill it. That is the most common reason a piece turns out generic.

## Approval
Show the thesis, the key points and the gaps. Refine until I approve, then suggest `/outline`, or `/draft` for a short piece.
