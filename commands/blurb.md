---
description: Write short posts for LinkedIn, X or Threads from a draft or an idea
argument-hint: "[draft or topic] [platform]"
disable-model-invocation: true
---

Write short posts for: $ARGUMENTS

## Context
If I name a draft, read it from `drafts/` or `content/`. Read the active voice profile (`voices/.active`) and its examples. If no platform is named, write for LinkedIn and say so.

Pick one idea. A post that tries to summarise an article usually says nothing, so choose the single point most worth having even for someone who never clicks.

## Three variants
Make them differ in substance, not just in the first line. For example:
- **A, the claim**: the point stated outright, then the reason
- **B, the detail**: one number, moment or example, and what it shows
- **C, the question or the story**: a question you can partly answer, or something that really happened to me. If I haven't given you a story, write `[NEEDED: ...]`. Never make one up.

Each variant has to be complete, true to the source and in my voice. The first line must make sense alone, since it is often all people see.

Write plain text. These platforms show Markdown asterisks as asterisks, so use line breaks for structure. End where the thought ends. Ask a question only if I would want to read the answers.

## Limits
If `platforms.md` exists in the working folder, use its rules instead.

| Platform | Limit | Notes |
|---|---|---|
| LinkedIn post | 3,000 characters | A link in the text costs some reach. Offer a version with the link in the first comment |
| X | 280 characters a post on a free account | Use a thread only if each post earns its place |
| Threads | 500 characters a post | More conversational |

Hashtags are optional everywhere. Use a few specific ones or none.

Show the character count for each variant, counted with a tool, not estimated.

## Choose
Recommend one and say why. When I have chosen or mixed, save it to `content/short-form/<platform>-<slug>.md`. Suggest `/repurpose` for other formats.
