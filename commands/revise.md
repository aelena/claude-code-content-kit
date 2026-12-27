---
description: Work through review findings and apply the approved changes
argument-hint: "[file or title]"
disable-model-invocation: true
---

Revise: $ARGUMENTS

## Load
Read the piece from `drafts/` or `content/`, its report at `drafts/<slug>-review.md`, and the active voice profile (`voices/.active`) with its examples. Without a report, offer `/review` first, or do a general pass if I prefer.

## Sort the findings
- **Mechanical** (typos, broken links, a figure corrected from a confirmed source): fix them all and list them.
- **Judgement** (structure, argument, tone, cuts, anything about my own experience): these need my approval.
- **Disagree**: if a finding would make the piece worse, say so and recommend leaving it.

## Judgement calls
Present them in batches of up to five, critical first. Number them so I can answer "1 yes, 2 no, 3 shorter". For each one show:
- the passage as it stands
- the full replacement text
- one line on why

Apply what I approve before moving to the next batch.

While revising:
- Change as little as fixes the problem, and leave good sentences alone.
- Keep the voice. If a fix reads more smoothly but less like the examples, use the rougher version.
- When cutting, cut. Don't swap one filler for another.
- Strengthen a claim with a specific detail, never a stronger adjective. If the detail isn't known, ask for it.

## Finish
Read the whole piece through once for contradictions, repeated words and joins the edits left behind. Set `status: revised` in the frontmatter. Report what changed, what you left alone, any `[NEEDED]` still open, and the word count before and after. Suggest `/headline`, `/optimize` or `/publish`.
