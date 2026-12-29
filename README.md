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
| `Brewfile`      | Homebrew packages (`brew bundle`)      | macOS only         |

## Per-machine overrides (untracked)

- `~/.zshrc.local`: shell settings for this machine only
- `~/.config/ghostty/local.ghostty`: e.g. `font-size = 13`
- `~/.config/tmux/local.conf`: tmux settings for this machine only
- `~/.config/nvim/lua/config/local.lua`: workspaces for the tmux session picker
