# Handoff: ro-game

Written 28 December 2026, to move the work from a claude.ai project to Claude Code on a Windows PC.
`CLAUDE.md` has the commands and working rules. This file has the rest.

## Goal

A Roblox game used as a test bed to improve AI coding, especially agentic work and code review.
Speed and accuracy matter more than token use.

## Done

- This repo: a small coin pickup starter (server decides, client asks), with `scripts/check.sh`
  (format, lint, types, tests, build), a Stop hook, a session setup hook, `REVIEW.md` and GitHub Actions.
- The check passes on Linux and on GitHub Actions for the first commit. It caught a planted rule bug and a planted type error.
- Lint uses `roblox_lite.yml`, a short list of Roblox globals, because selene's full library could not
  download in the cloud. On the PC you can try `std = "roblox"` in `selene.toml`.

## Not done or not tested

- Nothing has been run on Windows. `setup.sh` has a Windows branch whose download links exist, but it has not run there.
- Nothing has been playtested in Studio.
- The hooks have not been seen running in a real Claude Code session.
- Studio is not connected to Claude Code, as far as this conversation knows.
- No scoreboard tasks yet.
- `main` has no branch protection and there is no pre-commit hook.

## Start on Windows

1. Install [Git for Windows](https://git-scm.com/downloads/win) if needed. The hooks and scripts need Git Bash.
2. Clone: `git clone https://github.com/bellpadraic-stack/ro-game`
3. Open that folder in Claude Code (a local Code session in the desktop app, or `claude` in a terminal).
4. Ask: "Read HANDOFF.md, run scripts/setup.sh and scripts/check.sh with Git Bash, and fix anything that fails on Windows."

## Connect Roblox Studio (optional, needed for playtesting)

Warning: a connected client can read and change any place that can be opened in Studio.

1. In Studio: Assistant > ... > Manage MCP Servers > Enable Studio as MCP server.
2. From inside the `ro-game` folder, in Command Prompt:
   `claude mcp add --transport stdio Roblox_Studio -- "cmd.exe" "/c" "cd /d %LOCALAPPDATA%\Roblox && .\mcp.bat"`
3. Check with `claude mcp list`.

Docs: https://create.roblox.com/docs/en-us/studio/mcp.md

## Recommendations for the setup

Items 1 to 4 are built in this repo.

1. **A pass or fail check** agents must run. Keep it under about 30 seconds and keep game rules in plain modules.
2. **Sessions start ready**, with pinned tool versions installed automatically.
3. **Short `CLAUDE.md` and `REVIEW.md`.** Add anything you have had to correct twice.
4. **Enforce the check** with a Stop hook and GitHub Actions.
5. **Review each change with a fresh reviewer:** `/code-review high`. Add `--include-nits --include-pre-existing`
   for a full sweep, and use `/code-review ultra` for risky changes such as saved data or purchases.
6. **Models:** Opus 5.6 at high effort for design, hard bugs and review; Sonnet 5.6 for small, clear edits.
   Fast mode (`/fast`) is up to 2.5x faster, moves you from Opus 5.6 to Opus 5.5, and bills to usage credits.
7. **Playtest with Studio's MCP server** (above). The file checks cannot see gameplay.
8. **Cut friction:** skip brainstorming for small fixes; use parallel agents only for independent pieces or a second opinion.

## Scoreboard (suggested, not yet agreed)

About 10 fixed tasks: features, bugs, and changes with planted bugs for review. For each model and
effort setting record time, hidden tests passed first try, planted bugs found, false alarms and how
often you had to step in. Keep answers and hidden tests outside this repo. Keep a setup change only if the numbers improve.

## Other advice given

- **CodeRabbit:** not yet. Its docs list only Luacheck for Lua, not Luau, and the free plan gives private
  repos PR summaries only. Try the 14-day trial once there are real PRs and compare it with Claude's review.
- **roblox-dev plugin** (Claude plugin directory, community made, untested): try it and compare with and without.
  Unknown whether it is installed.
