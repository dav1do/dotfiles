# Rex feature wishlist

The goal is to move between agents, open their output and launch tools without leaving the keyboard. Done means these workflows work from one Mac window across core, UI and workbench. All items are proposed. A built-in Rex action that covers the workflow is enough.

## Try in Rex first

Use the [Mac Actions reference](https://www.superlogical.com/rex/docs/reference/mac-actions) for action names and default shortcuts. Check what the running client offers with `rex client ls` followed by `rex -C <client-id> actions`.

- [ ] **Keep inactive panes readable.** Set inactive content and surface opacity to 100% and highlight the active pane edges in the accent color. Check Helix inlay hints while typing in the next pane.
- [ ] **Match the pane to the program.** Try compact panes, headers on hover, automatic program-colored padding and “Include Pane Header in Program Colors.” Compare Helix and the shell side by side.
- [ ] **Preview output with ⌘Y.** Try Quick Look on a screenshot, an HTML report and a URL. Check what still needs keyboard selection or a separate opener.
- [ ] **Try New Quick Switcher** under Developer → Experimental. Rex 1.0.1 exposes `client.setting.developer.experimental.new_quick_switcher`. Open ⌘P with an empty query and check whether you can browse every tab and pane, then search for a running process.
- [ ] **Triage agents with ⌘.** Group Activity by priority. Check that Claude and Codex report waiting, failed and finished states. Mark a tab unread with ⌥⌘U, switch sessions and see how easy it is to find again. Mute noisy tabs individually.
- [ ] **Quiet the recurring bell.** Disable Play Activity Sounds and check whether the noise stops. Compare it with `printf '\a'` in a Rex shell. Start with tab indicators for all states, Dock badges and notifications only for waiting and errors, and no sounds. If waiting agents go unnoticed, try sound for waiting alone.
- [ ] **Test Force Theme Palette for Text** (`client.setting.terminal.colors.palette`) last. Compare the same Helix buffer with it on and off. Check whether syntax and diagnostics stay distinct. Check backgrounds separately.

## Keyboard workflows to cover

- [ ] **Pick text on screen** (tmux prefix + Space). Show short keyboard hints over URLs, paths and other matches. Type a hint to copy the match, as in tmux-thumbs.
- [ ] **Open the clipboard** (prefix + O). Open URLs in the browser, directories in Finder and files in Helix. Resolve relative paths from the focused pane and turn Git remotes into browser URLs. See `home/.config/tmux/scripts/open-clipboard.sh` for the existing behavior.
- [ ] **Browse all tabs and panes across sessions.** Show everything before the first keystroke, grouped by session and tab. Include enough context to tell worktrees apart. Filter by typing, move the highlight from the home row and press Enter to jump. If the experimental switcher still hides entries, try `rex window ls -A --json` and `rex block ls -A --json` as data sources. In the current setup, ⌘P finds matches once you type.
- [ ] **Navigate Activity and picker results without arrows.** Try j/k where typing doesn't start a search and Ctrl-J/K where it does. Check whether Rex's list actions cover both views and leave terminal input alone.

## Next

- [ ] **Quick-launch tools in a new tab or split.** Try Ctrl-Space with Show Key Hints as a discoverable menu for g, b and m. Start lazygit, btm or macmon in the focused pane's working directory so lazygit opens the right worktree.
- [ ] **Break the focused pane out into its own tab** (prefix + !). Keep the running process and scrollback intact.

## Lower priority

- [ ] **Move a live pane to another tab or session.** Pick a destination without restarting the process. The old tmux bindings worked in opposite directions. Prefix + @ pulled another pane into the current window. Prefix + S sent the current pane to another session.

## Other experiments

- [ ] **Target a specific agent pane.** Use Copy Block ID and `rex capture -b <block-id> --unwrap` to read a test failure from another pane. Check whether an agent can follow the same logs after you switch sessions.
- [ ] **Pass files to agents.** Try ⌃⌘I (Insert Path), Insert File and Insert Photo from an agent prompt.
- [ ] **Jump through noisy output.** Try ⌘↑ and ⌘↓ after a test run. Shell integration needs to supply prompt markers.
- [ ] **Keep empty project sessions.** Set Closing Last Tab to Keep Session and check that a project remains available without a placeholder shell.
- [ ] **Keep a scratch shell.** Float or dock with ⌥⌘Enter, minimize with ⌥⌘M and minimize all with ⇧⌥⌘M. Try it for quick diffs and monitoring.
- [ ] **Restore font shortcuts.** Try ⌃⌘1 for 13 pt and ⌃⌘2 for 18 pt using `client.setting.terminal.typography.size` with an absolute `value`. Check which existing panes change before relying on it for screen sharing.
- [ ] **Consider workspace presets** only if the same settings keep changing together. Try 13 pt for coding, 12 pt with a vertical sidebar and visible headers for agent work, and 18 pt with the sidebar hidden for screen sharing. Check that each preset can set its target state twice without toggling anything back.
