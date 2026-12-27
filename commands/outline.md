---
description: Build a section-by-section outline with evidence attached
argument-hint: "[topic or brief slug]"
disable-model-invocation: true
---

Build an outline for: $ARGUMENTS

## Context
Read the matching brief in `briefs/`, the research in `research/` and the active voice profile (`voices/.active`). Without a brief, infer platform, audience and thesis, state them at the top, and offer `/brief` if the thesis is unclear.

## Structure
Let the argument decide the shape. Don't default to an introduction, three sections and a conclusion. Order the sections so that each one raises the question the next one answers, and cut any section the thesis survives without.

Usual lengths, to adjust to the idea:

| Platform | Length | What the reader sees first |
|---|---|---|
| LinkedIn article | 800-2,000 words | Title and cover, then the first lines |
| Substack | 800-3,000 words | Subject line and preview text in the inbox |
| Medium | 1,000-2,500 words | Title and subtitle |
| LinkedIn post, X, Threads | see `/blurb` | The first line |

If `platforms.md` exists in the working folder, its rules replace these.

## For each section
- **Heading**: as it will appear, saying something rather than naming a topic
- **Job**: what the reader knows afterwards that they didn't before
- **Content**: the points, in order
- **Evidence**: the exact finding, quote or story, with its file or link. Write `NEEDED` where there is none
- **Hand-over**: the question this section leaves open
- **Words**: rough count

End with a list of every `NEEDED`, split into what you can research and what only I can supply.

## Approval
Show the outline and name its weakest section. Refine until I approve, then save to `drafts/<slug>-outline.md` and suggest `/draft`.
