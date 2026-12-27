---
description: Track a content or project backlog in TASKS.md
argument-hint: "[report | create <task> | work <task> | update]"
disable-model-invocation: true
---

Manage the roadmap in `TASKS.md`: $ARGUMENTS

The tasks may be pieces of writing, code or both. Statuses are `[ ]` to do, `[/]` in progress and `[x]` done. Keep the file's existing sections and wording style, and change only the lines the action needs. If the file doesn't exist, offer to create it.

## report (default)
List open and in-progress tasks. Recommend the two or three to do next, with a line each on the value, the effort and anything blocking them. Point out tasks that look finished, duplicated or no longer relevant. Ask which to start.

## create
Add the task as `[ ]` in the section it belongs to, taken from the arguments or this conversation. Say what "done" means in a few words. If a similar task exists, show it and ask before adding another.

## work
Mark the task `[/]` and read what relates to it. For a small, clear task, start. For a larger one, or if there is more than one reasonable approach, show a short plan first and wait for my agreement.

## update
Compare the file with what exists: the `status` in the frontmatter of files in `drafts/` and `content/`, `CHANGELOG.md`, `journal/`, recent commits and uncommitted changes, whichever the project has.
- Mark `[x]` only where you can point to the evidence, such as a published piece, a commit or a passing test. List the doubtful ones and ask.
- Move work under way to `[/]`.
- Add work that was done but never listed.
- Correct descriptions where the result differs from the plan.

Show the changes as a short list.
