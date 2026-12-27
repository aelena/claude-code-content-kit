---
description: Rebuild an existing piece for another platform or length
argument-hint: "[source file] to [target format]"
disable-model-invocation: true
---

Adapt: $ARGUMENTS

## Source and target
Read the source in full from `drafts/` or `content/`, and the active voice profile (`voices/.active`) with its examples. If the target is missing, recommend the one format that suits this piece best and say why. If the source is missing, list recent files and ask.

## Approach
Say in two or three lines what you will keep, what you will drop and what the new version opens with. Continue unless the thesis would change, in which case ask first.

- **Long to short**: take one idea and write it from scratch. Don't compress the whole piece.
- **Short to long**: the post is the thesis. List what a longer piece needs that the post doesn't have, such as evidence, an objection or an example. Find it with `/research` or ask me. Don't pad.
- **Same length, new platform**: change the opening, the assumed reader and the request at the end. A Substack reader chose to hear from me. A LinkedIn reader didn't.

## Write
- It has to be complete for someone who never saw the original.
- Bring across no claim without its source, and add no new claims without one.
- Don't reuse whole sentences unless they are the best lines. People who follow me in two places will notice.
- Apply the platform rules in `platforms.md` if it exists, otherwise current norms for the format.

## Save
- Long: `content/<platform>/<slug>.md`
- Short: `content/short-form/<platform>-<slug>.md`

Add `source: <original file>` to the frontmatter. Show the length against the original and what was left out. If another format would clearly work, name one. Suggest `/headline` or `/publish`.
