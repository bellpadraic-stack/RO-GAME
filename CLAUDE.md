# ro-game

A Roblox game, and a test bed for agentic coding and code review.
Priority: speed and accuracy over token use.

## Commands
- Setup (Linux or Git Bash, done automatically by the session hook): `bash scripts/setup.sh`
- Check, must pass before work is done: `bash scripts/check.sh`
- Tests only: `.tools/lune run tests/run`
- Format: `.tools/stylua src tests`

## Layout
- `src/shared/` game rules as plain modules. No Roblox services, so they can be tested.
- `src/server/` decides outcomes. `src/client/` only asks and displays.
- `default.project.json` maps the folders into Studio (Rojo).

## Working here
- Add or update a test in `tests/` when a rule changes.
- Small, clear fixes go straight to code and check; no brainstorming or written plan.
- Use parallel agents only for independent pieces or a second opinion.
- The check cannot see gameplay. Say so unless you playtested in Studio.
- Before merging, run `/code-review high`.
