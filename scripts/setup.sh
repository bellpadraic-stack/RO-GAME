#!/usr/bin/env bash
# Installs the pinned Luau toolchain into .tools/ (Linux x86_64). Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")/.."

STYLUA=2.7.0
SELENE=0.33.0
LUAU_LSP=1.71.0
LUNE=0.11.2
ROJO=7.8.1

mkdir -p .tools
gh=https://github.com
stamp="$STYLUA $SELENE $LUAU_LSP $LUNE $ROJO"
[ "$(cat .tools/stamp 2>/dev/null)" = "$stamp" ] && exit 0

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fetch() { # url binary
	curl -fsSL --retry 3 "$1" -o "$tmp/$2.zip"
	unzip -oq "$tmp/$2.zip" "$2" -d .tools
	chmod +x ".tools/$2"
}
fetch "$gh/JohnnyMorganz/StyLua/releases/download/v$STYLUA/stylua-linux-x86_64.zip" stylua
fetch "$gh/Kampfkarren/selene/releases/download/$SELENE/selene-$SELENE-linux.zip" selene
fetch "$gh/JohnnyMorganz/luau-lsp/releases/download/$LUAU_LSP/luau-lsp-linux-x86_64.zip" luau-lsp
fetch "$gh/lune-org/lune/releases/download/v$LUNE/lune-$LUNE-linux-x86_64.zip" lune
fetch "$gh/rojo-rbx/rojo/releases/download/v$ROJO/rojo-$ROJO-linux-x86_64.zip" rojo
curl -fsSL --retry 3 "https://raw.githubusercontent.com/JohnnyMorganz/luau-lsp/$LUAU_LSP/scripts/globalTypes.d.luau" -o .tools/globalTypes.d.luau
echo "$stamp" > .tools/stamp
