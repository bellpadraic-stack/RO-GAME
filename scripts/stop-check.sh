#!/usr/bin/env bash
# Stop hook: sends the agent back (exit 2) if the check fails.
cd "$(dirname "$0")/.."
input=$(cat)
# Do not loop: if the hook already sent the agent back once, let it stop.
case $input in *'"stop_hook_active":true'* | *'"stop_hook_active": true'*) exit 0 ;; esac
# Nothing to check on a machine without the Linux toolchain.
[ -f .tools/stamp ] || exit 0
if ! out=$(bash scripts/check.sh 2>&1); then
	printf 'scripts/check.sh failed. Fix this before finishing:\n%s\n' "$out" >&2
	exit 2
fi
