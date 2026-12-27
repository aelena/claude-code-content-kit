---
description: Compare project documentation with the code, propose updates, then write the approved ones
argument-hint: "[area to focus on]"
disable-model-invocation: true
---

Bring the documentation in `docs/` in line with the code. Focus, if given: $ARGUMENTS

## Read
Read the README, everything in `docs/`, `CHANGELOG.md`, and the recent entries in `journal/` if there is one. Then read the code itself: entry points, configuration, how data flows, dependencies, tests, and how it is built and deployed. Where documents and code disagree, the code is right.

## Propose
Don't change any files yet. Show:
- **Wrong**: statements the code contradicts, with the file and line on both sides
- **Missing**: what a new developer or user would need and can't find
- **Remove**: out-of-date or duplicated text
- **Plan**: a line for each file on what would change

Fit the plan to the project. Usual files are `docs/index.md` (what it is and who it is for), `docs/deploy.md` (run and release), `docs/design.md` (architecture and the reasons for it) and `docs/develop.md` (setup, workflow, tests). Leave out any that would be padding.

Ask, in one message, about anything the code can't tell you, such as why a decision was made. Then wait for my approval.

## Write
After approval, make the approved changes only. Run every command you document where it is safe to, and mark the ones you couldn't run. Link to code rather than copying it, since copies go stale. Finish with the files changed and any question still open.
