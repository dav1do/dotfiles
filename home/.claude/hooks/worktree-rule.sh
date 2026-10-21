#!/usr/bin/env bash
# PostToolUse(EnterWorktree) hook: the session just became worktree-isolated,
# which SessionStart never sees when the session started in the main checkout.

set -euo pipefail

rule='Worktree-isolated session: a guard statically parses every Bash command and
refuses anything it cannot prove stays inside the worktree. It refuses on
"cannot prove", not on "found git" — compound commands fail even with no git
in them. One operation per Bash call: no ;, &&, heredocs, pipes into files, or
$VAR as a command argument. Expand the variable and use the literal path.'

jq -n --arg c "$rule" '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: $c}}'
