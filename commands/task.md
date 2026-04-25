Manage the project roadmap in `TASKS.md`. Action: $ARGUMENTS

### Report (Default)
If no arguments or intent is unclear:
1. Analyze `TASKS.md` and list all `[ ]` Todo or `[/]` In Progress tasks.
2. For each, assess **Feasibility** and **Strategic Value**.
3. Sort by high value and feasibility, suggesting 2-3 top priorities.
4. Ask if I want to create a new task or work on an existing one.

### Create
Add a new task to `TASKS.md`:
1. Read `TASKS.md` to understand current structure.
2. Use the description from arguments, or infer from conversation context.
3. Add the task with status `[ ]` Todo in the appropriate section.
4. Follow existing formatting conventions. Verify the file after updating.

### Work
Mark a task as In Progress:
1. Locate the target task in `TASKS.md`.
2. Update its status to `[/]` In Progress.
3. If a plan exists for the task, ask me to confirm next steps and start working.
4. Otherwise, suggest running `/plan` to create a plan first.

### Update
Synchronize `TASKS.md` with project progress:
1. Read `TASKS.md`, `CHANGELOG.md`, and recent `journal/` entries.
2. Analyze uncommitted changes and conversation context.
3. Mark completed tasks as `[x]` Done, move current work to `[/]` In Progress, add new features if missing.
4. Update descriptions if implementation differed from the original plan.
5. Verify the file after updating.
