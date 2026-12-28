#!/usr/bin/env bash
# The one pass/fail check: format, lint, types, tests, build.
set -uo pipefail
cd "$(dirname "$0")/.."
export PATH="$PWD/.tools:$PATH"

defs=.tools/globalTypes.d.luau
if [ ! -f "$defs" ]; then
	echo "Missing $defs. Run: bash scripts/setup.sh" >&2
	exit 1
fi

failed=0
step() {
	local name=$1
	shift
	if out=$("$@" 2>&1); then
		echo "ok    $name"
	else
		echo "FAIL  $name"
		echo "$out"
		failed=1
	fi
}

step format stylua --check src tests
step lint selene src
step sourcemap rojo sourcemap default.project.json -o sourcemap.json
step types luau-lsp analyze --platform=roblox --sourcemap=sourcemap.json --definitions=@roblox=$defs src
step tests lune run tests/run
step build rojo build default.project.json -o .tools/build.rbxl
exit $failed
