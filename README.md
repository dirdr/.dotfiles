# macOS + Linux dotfiles

My personal dotfiles, shared between two machines:

- a **macOS** work laptop (AeroSpace window manager)
- a **Linux** personal machine (Pop!_OS with the COSMIC desktop)

The same repo is checked out as `~/.config` on both. Shared configs work on both
OSes; OS-only configs live in their own folder and are simply unused on the
other system.

![welcome](./welcome.png)

![neovim](./nvim.png)

## What's in here

| Config | What | OS |
|---|---|---|
| `nvim/` | Neovim (LazyVim) | macOS + Linux |
| `tmux/` | tmux (plugins via tpm) | macOS + Linux |
| `ghostty/` | Ghostty terminal | macOS + Linux |
| `starship.toml` | shell prompt | macOS + Linux |
| `.zshrc` | zsh + Oh My Zsh, linked to `~/.zshrc` | macOS + Linux |
| `aerospace/` | AeroSpace tiling window manager | macOS only, opt-in |
| `cosmic/` | COSMIC keybinds + window rules only | Linux only |
| `install.sh` | bootstrap script (detects the OS) | macOS + Linux |
| `Brewfile` | Homebrew packages used by `install.sh` | macOS only |

Neovim is installed from the official release into `~/.local/opt` on both OSes
(not apt/brew), so there is one Neovim version and `vim`/`vi` point to it.

## New machine

```sh
cd ~/.config
git init -b main
git remote add origin git@github.com:dirdr/.dotfiles.git
git fetch origin
git checkout -f -t origin/main
~/.config/install.sh
```

`install.sh` uses apt on Linux and Homebrew + `Brewfile` on macOS. It installs
Neovim, the Nerd Font, Oh My Zsh, tpm (`~/.tmux/plugins/tpm`), links
`~/.zshrc` and makes zsh the login shell. It is safe to re-run.

Opt-in flags:

```sh
WITH_AEROSPACE=1 ~/.config/install.sh   # macOS: AeroSpace
WITH_TEX=1 ~/.config/install.sh         # vimtex viewer: Skim (macOS) / zathura (Linux)
UPDATE_NVIM=1 ~/.config/install.sh      # reinstall the latest Neovim release
```

Then inside tmux press `prefix + I` to install the tmux plugins.

If an older Neovim from apt or brew is still installed, remove it
(`sudo apt remove neovim neovim-runtime` / `brew uninstall neovim`).

## Per-machine overrides (untracked)

- `~/.zshrc.local`: shell settings for this machine only
- `~/.config/ghostty/local.ghostty`: e.g. `font-size = 13`

## Keeping it cross-platform

- In zsh, branch on `[[ "$OSTYPE" == darwin* ]]`; in Lua, on `vim.fn.has("mac") == 1`.
- Don't hard-code `/usr/bin/...` or `/opt/homebrew/...`: guard with `command -v` or `[[ -r ... ]]`.
- Put an OS-only tool's config in its own folder and mark it in the table above.
- Machine-specific values go in the untracked override files, not in tracked config.

## Sync

Run `dotfiles-sync`. It commits **everything** that changed (`git add -A`),
pulls with rebase and pushes, so check `git status` first.

To track a new config folder, add `!/<name>/` to `.gitignore`.
