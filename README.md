# macOS + Linux dotfiles

My lovely dotfiles, shared between two machines:

- **macOS** work laptop (running AeroSpace for window manager)
- a **Linux** personal machine (Pop!_OS with the COSMIC desktop for window manager)

![welcome](./welcome.png)

![neovim](./nvim.png)

| Config          | What                                   | OS                 |
| --------------- | -------------------------------------- | ------------------ |
| `nvim/`         | Neovim (LazyVim)                       | macOS + Linux      |
| `tmux/`         | tmux (plugins via tpm)                 | macOS + Linux      |
| `ghostty/`      | Ghostty terminal                       | macOS + Linux      |
| `starship.toml` | shell prompt                           | macOS + Linux      |
| `.zshrc`        | zsh + Oh My Zsh, linked to `~/.zshrc`  | macOS + Linux      |
| `aerospace/`    | AeroSpace tiling window manager        | macOS only, opt-in |
| `cosmic/`       | COSMIC keybinds + window rules only    | Linux only         |
| `claude/`       | Claude Code settings and hooks         | macOS + Linux      |
| `codex/`        | Codex hooks                            | macOS + Linux      |
| `agents/`       | shared instructions for coding agents  | macOS + Linux      |
| `Brewfile`      | Homebrew packages (`brew bundle`)      | macOS only         |

## Per-machine overrides (untracked)

- `~/.zshrc.local`: shell settings for this machine only
- `~/.config/ghostty/local.ghostty`: e.g. `font-size = 13`
- `~/.config/tmux/local.conf`: tmux settings for this machine only
- `~/.config/nvim/lua/config/local.lua`: workspaces for the tmux session picker

## Coding agents

Link the shared files:

```sh
mkdir -p ~/.claude ~/.codex ~/.agents
ln -s ~/.config/claude/settings.json ~/.claude/settings.json
ln -s ~/.config/codex/hooks.json ~/.codex/hooks.json
ln -s ~/.config/agents/AGENTS.md ~/.agents/AGENTS.md
ln -s ~/.agents/AGENTS.md ~/.claude/CLAUDE.md
ln -s ~/.agents/AGENTS.md ~/.codex/AGENTS.md
```

`~/.codex/config.toml` stays untracked. Add the bell settings to its `[tui]` table, then trust the hooks with `/hooks`:

```toml
[tui]
notifications = true
notification_method = "bel"
notification_condition = "always"
```
