---
description: Write a full long-form piece from an outline, brief or topic
argument-hint: "[topic or slug]"
disable-model-invocation: true
---

Write the full piece for: $ARGUMENTS

## Gather
Read, where they exist: the outline in `drafts/<slug>-outline.md`, the brief in `briefs/`, the research in `research/`, and the active voice profile (`voices/.active`) with every file in its `examples:` list, usually in `references/`. Read the examples closely. They show the voice better than its description does.

If there is no outline, write a short one, show it and continue. If there is no voice profile, use plain, direct prose and say so.

## Write
- Finished prose, section by section, in the order a reader will meet it. Use a list only where the content really is a list.
- Put the particular before the general: a scene, a number, a name, then what it means.
- One idea to a paragraph. Vary sentence length the way the example files do.
- Write the opening last. It should make a promise the piece keeps.
- End when the argument is finished. Don't summarise what the reader has just read.

## Evidence
- Every fact, figure and quotation comes from `research/`, from me, or from a page you opened. Link it where it is used.
- Never invent a statistic, a quote, a customer, or something that happened to me. Where the piece needs one, write `[NEEDED: a time you ...]` and carry on.
- Keep a hedge where the evidence is uncertain, and cut it where it isn't.

## Read it back
Read the piece once as the person it is for and rewrite whatever sounds machine-made:
- claims of importance in place of a reason ("a pivotal moment", "plays a crucial role")
- trailing "-ing" clauses that add nothing ("highlighting the need for...")
- "It's not X, it's Y", and groups of three out of habit
- a short dramatic line closing every paragraph
- any sentence that would fit unchanged in a piece on another subject

The profile's own preferences win over this list.

## Save
Save to `drafts/<slug>.md`:

```yaml
---
title: "..."
platform: linkedin|substack|medium
status: draft
voice: [profile name]
date: [today]
---
```

For Substack add `subject:` and `preview:`. For Medium add `subtitle:`.

Report the word count, every `[NEEDED]` left, and the passage you are least sure of. Suggest `/review`.
