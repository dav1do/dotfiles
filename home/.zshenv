. "$HOME/.cargo/env"

# ── Tooling node on PATH, without running fnm ──────────────────────────────────
# In .zshenv, not .zshrc, because this is sourced for non-interactive shells too:
# helix and anything it spawns needs prettier and the language servers. fnm's
# default alias is a symlink that `fnm default` repoints, so a static PATH entry
# follows it with no subprocess. Interactive shells layer `fnm env` on top in
# .zshrc for per-directory switching.
[[ -d $HOME/.local/share/fnm/aliases/default/bin ]] &&
  export PATH="$HOME/.local/share/fnm/aliases/default/bin:$PATH"

# ── Secrets, per-machine — never synced ────────────────────────────────────
[[ -r "$HOME/.zshenv.local" ]] && . "$HOME/.zshenv.local"
