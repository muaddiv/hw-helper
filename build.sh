#!/usr/bin/env bash
# Generates everything uploadable from the sources in src/ and shared/.
#   ./build.sh          write skills/ (plugin), upload/<skill>/SKILL.md (single file), upload/<skill>.zip, upload/hwhelper-plugin.zip
#   ./build.sh --check  fail if the committed outputs differ from what the sources produce
# Edit only src/ and shared/. Never edit the generated folders by hand.
set -euo pipefail
cd "$(dirname "$0")"
PROMPT='The assignment prompt is the text the user gave with this request.'

build() { # $1 = output root
  local out=$1 tmp root=$PWD; tmp=$(mktemp -d)
  rm -rf "$out/skills" "$out/upload"; mkdir -p "$out/skills" "$out/upload"
  printf 'Before anything else, read `references/rules.md` and `references/workflow.md` in this skill'"'"'s folder. Follow them exactly.\n\n%s\n' "$PROMPT" > "$tmp/thin.txt"
  { printf 'The rules and workflow are included below in this file. Follow them exactly.\n\n%s\n\n---\n\n' "$PROMPT"
    sed 's/^#/##/' shared/rules.md; printf '\n---\n\n'
    sed -e 's/^#/##/' -e 's/`rules\.md`/the Rules section above/g' shared/workflow.md
    printf '\n---\n'; } > "$tmp/inline.txt"
  for src in src/*/SKILL.md; do
    local s; s=$(basename "$(dirname "$src")")
    mkdir -p "$out/skills/$s/references" "$out/upload/$s"
    cp shared/rules.md shared/workflow.md "$out/skills/$s/references/"
    awk -v f="$tmp/thin.txt" '/<!--SHARED-->/{while((getline l<f)>0)print l;next}1' "$src" > "$out/skills/$s/SKILL.md"
    awk -v f="$tmp/inline.txt" '/<!--SHARED-->/{while((getline l<f)>0)print l;next}1' "$src" > "$out/upload/$s/SKILL.md"
    # fixed mtimes + sorted names + -X so the zip is reproducible
    mkdir "$tmp/z"; cp -R "$out/skills/$s" "$tmp/z/"; find "$tmp/z" -exec touch -t 202001010000 {} +
    (cd "$tmp/z" && find "$s" -type f | LC_ALL=C sort | zip -X -q "$out/upload/$s.zip" -@)
    rm -rf "$tmp/z"
  done
  # all four in one: a plugin zip (manifest + skills/) for claude.ai's "Upload plugin"
  mkdir -p "$tmp/p/.claude-plugin"; cp .claude-plugin/plugin.json "$tmp/p/.claude-plugin/"; cp -R "$out/skills" "$tmp/p/"
  find "$tmp/p" -exec touch -t 202001010000 {} +
  (cd "$tmp/p" && find .claude-plugin skills -type f | LC_ALL=C sort | zip -X -q "$out/upload/hwhelper-plugin.zip" -@)
  rm -rf "$tmp"
}

zsum() { unzip -Z1 "$1" | LC_ALL=C sort | while read -r f; do echo "$f $(unzip -p "$1" "$f" | cksum)"; done; }

if [ "${1:-}" = "--check" ]; then
  t=$(mktemp -d); build "$t"; bad=0
  diff -r -x '*.zip' -x .DS_Store "$t/skills" skills >/dev/null || { echo "skills/ is out of date"; bad=1; }
  diff -r -x '*.zip' -x .DS_Store "$t/upload" upload >/dev/null || { echo "upload/ is out of date"; bad=1; }
  for z in "$t"/upload/*.zip; do
    [ -f "upload/$(basename "$z")" ] && [ "$(zsum "$z")" = "$(zsum "upload/$(basename "$z")")" ] || { echo "$(basename "$z") is out of date"; bad=1; }
  done
  for z in upload/*.zip; do
    [ -f "$t/upload/$(basename "$z")" ] || { echo "$(basename "$z") is unexpected"; bad=1; }
  done
  rm -rf "$t"
  [ $bad = 0 ] && echo "in sync" || { echo "run ./build.sh and commit"; exit 1; }
else
  # build into a scratch root, then swap in, so a failure never leaves half-written outputs
  t=$(mktemp -d); build "$t"; rm -rf skills upload dist; mv "$t/skills" "$t/upload" .; rm -rf "$t"
  for s in src/*/; do echo "built $(basename "$s")"; done
fi
