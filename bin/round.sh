#!/bin/bash
source "$HOME/makefun-trophyfc/bin/env.sh"
n="$1"; pf="$2"
cd "$REPO"
claude -p --resume "$SID" --permission-mode acceptEdits --add-dir "$MAKEFUN_KIT" \
  --allowedTools Read Write Edit Glob Grep WebSearch WebFetch "Bash(node:*)" "Bash(git:*)" "Bash(ls:*)" "Bash(python3.13:*)" "Bash(file:*)" "Bash(du:*)" "Bash(wc:*)" "Bash(mkdir:*)" \
  --disallowedTools "Bash(cp:*)" "Bash(mv:*)" "Bash(sed:*)" "Bash(cat:*)" "Bash(tee:*)" "Bash(echo:*)" "Bash(printf:*)" "Bash(python:*)" "Bash(touch:*)" "Bash(env:*)" "Bash(printenv:*)" "Bash(set:*)" "Bash(export:*)" \
    "Read(//Users/a1/.claude/settings.json)" "Read(//Users/a1/.claude/settings.local.json)" "Read(//Users/a1/makefun-trophyfc/secrets/**)" "Read(//Users/a1/makefun-cover/**)" "Read(//Users/a1/makefun-news18/**)" "Read(//Users/a1/.zshrc)" "Read(//Users/a1/.makefun/**)" \
  --output-format json < "$pf" > "$W/logs/round-$n.json" 2> "$W/logs/round-$n.err"
echo "exit $?" >> "$W/logs/round-$n.err"
echo done > "$W/logs/round-$n.done"
