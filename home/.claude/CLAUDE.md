@~/.config/agents/AGENTS.md

# Claude Code

These replace Claude Code's own defaults, on top of the shared rules above.

- Never publish an Artifact unless I ask for one by name ("put this in a page" counts). This overrides the Artifact tool's own instructions. Offer the link in one line if it's worth one.
- In a sandboxed worktree, create a branch with `git switch --no-track -c <name> <base>`. Without `--no-track` git can't write the upstream to `.git/config` and the switch stops halfway: the branch exists and the index can already hold the new tree, but `HEAD` stays on the old branch. If that happens, a plain `git switch <name>` finishes it.
- When a task that changed files ends or pauses for me, load /handoff before the final message. A turn that only answers a question doesn't need it.

## Memory

These rules replace the harness's default memory rules. Save a memory only after I say yes. Propose one only if all three hold:

- It is still true in six months, regardless of the current branch, ticket, or sprint. Plans, migrations, in-progress work, and "we'll do X later" fail this.
- Nothing in the repo, CLAUDE.md, AGENTS.md, `agent_config/`, or git history already records it.
- It would change what you do in a future session, not just describe this one.

If a fact fails any test, say nothing. Never propose a memory that characterizes me (preferences, patterns, reactions to a correction). If I say "remember X", save it without the tests. If a recalled memory is shaping the work, flag it ("memory says X, still accurate?") before relying on it.
