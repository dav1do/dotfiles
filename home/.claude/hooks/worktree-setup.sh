#!/usr/bin/env bash
# SessionStart and PostToolUse(EnterWorktree) hook: symlink .env and run direnv
# allow if we're in a worktree.

set -euo pipefail

input=""
if read -t 2 -r -d '' input; then :; fi

cwd="$(echo "$input" | jq -r '.tool_response.worktreePath? // .cwd // empty')"
[[ -z "$cwd" ]] && exit 0

toplevel="$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null)" || exit 0
original_repo="$(git -C "$cwd" worktree list --porcelain | head -1 | sed 's/^worktree //')"
[[ "$original_repo" == "$toplevel" ]] && exit 0  # main checkout, possibly a subdirectory of it

if [[ -f "$original_repo/.env" && ! -e "$toplevel/.env" ]]; then
  ln -s "$original_repo/.env" "$toplevel/.env"
fi

# The branch may be someone else's, and .envrc runs code: only trust an identical copy.
if command -v direnv &>/dev/null \
  && cmp -s "$original_repo/.envrc" "$toplevel/.envrc" \
  && (cd "$original_repo" && direnv status --json 2>/dev/null | jq -e '.state.foundRC.allowed == 0' &>/dev/null); then
  direnv allow "$toplevel"
fi
