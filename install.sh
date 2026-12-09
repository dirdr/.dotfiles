#!/bin/sh
# Bootstrap for macOS and Ubuntu / Pop!_OS. Safe to re-run.
#
# Opt-in flags:
#   WITH_TEX=1        LaTeX for vimtex (zathura on Linux, Skim on macOS)
#   WITH_AEROSPACE=1  AeroSpace window manager (macOS only)
#   UPDATE_NVIM=1     reinstall Neovim even if already present
set -eu

DOTFILES="$HOME/.config"
OS="$(uname -s)"
ARCH="$(uname -m)"

say() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }

# --- packages ---------------------------------------------------------------

install_linux_packages() {
    say "apt packages"
    sudo apt update
    sudo apt install -y \
        zsh tmux git curl unzip build-essential fontconfig \
        fzf fd-find ripgrep zoxide \
        zsh-autosuggestions zsh-syntax-highlighting \
        wl-clipboard xclip \
        nodejs npm golang-go python3-venv
    # Not available in every Ubuntu release: install one by one, skip if missing.
    for pkg in starship fastfetch lazygit tree-sitter-cli; do
        sudo apt install -y "$pkg" || say "apt: $pkg not available, skipped"
    done
    if ! command -v starship >/dev/null; then
        say "starship (official installer)"
        mkdir -p "$HOME/.local/bin"
        curl -fsSL https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
    fi
    if [ "${WITH_TEX:-0}" = 1 ]; then
        sudo apt install -y latexmk texlive-latex-extra zathura
    fi
}

install_macos_packages() {
    if ! command -v brew >/dev/null; then
        say "Homebrew"
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi
    brew_bin=/opt/homebrew/bin/brew
    [ -x "$brew_bin" ] || brew_bin=/usr/local/bin/brew
    eval "$("$brew_bin" shellenv)"
    # login shells (and therefore tmux panes) get brew on PATH
    line="eval \"\$($brew_bin shellenv)\""
    grep -qsF "$line" "$HOME/.zprofile" || echo "$line" >>"$HOME/.zprofile"

    say "brew bundle"
    brew bundle --file="$DOTFILES/Brewfile"
    if [ "${WITH_AEROSPACE:-0}" = 1 ]; then
        brew install --cask nikitabobko/tap/aerospace
    fi
    if [ "${WITH_TEX:-0}" = 1 ]; then
        brew install --cask skim
        command -v latexmk >/dev/null || say "TeX: also install a TeX distribution (e.g. brew install --cask mactex-no-gui)"
    fi
}

# --- neovim: official release, one version only ----------------------------

install_neovim() {
    case "$OS-$ARCH" in
        Linux-x86_64) name=nvim-linux-x86_64 ;;
        Linux-aarch64) name=nvim-linux-arm64 ;;
        Darwin-arm64) name=nvim-macos-arm64 ;;
        Darwin-x86_64) name=nvim-macos-x86_64 ;;
        *) say "neovim: unsupported platform $OS-$ARCH, skipped"; return ;;
    esac
    opt="$HOME/.local/opt"
    if [ ! -x "$opt/$name/bin/nvim" ] || [ "${UPDATE_NVIM:-0}" = 1 ]; then
        say "neovim (latest release)"
        mkdir -p "$opt"
        tmp="$(mktemp -d)"
        curl -fsSL -o "$tmp/nvim.tar.gz" \
            "https://github.com/neovim/neovim/releases/latest/download/$name.tar.gz"
        tar -xzf "$tmp/nvim.tar.gz" -C "$tmp"
        rm -rf "${opt:?}/$name"
        mv "$tmp/$name" "$opt/$name"
        rm -rf "$tmp"
    fi
    mkdir -p "$HOME/.local/bin"
    for cmd in nvim vim vi; do
        ln -sfn "$opt/$name/bin/nvim" "$HOME/.local/bin/$cmd"
    done
    "$HOME/.local/bin/nvim" --version | head -1
}

# --- common ------------------------------------------------------------------

install_font() {
    case "$OS" in
        Darwin) fontdir="$HOME/Library/Fonts" ;;
        *) fontdir="$HOME/.local/share/fonts/NerdFonts" ;;
    esac
    [ -f "$fontdir/NotoSansMNerdFontMono-Regular.ttf" ] && return
    say "Nerd Font (NotoSansM)"
    mkdir -p "$fontdir"
    base=https://raw.githubusercontent.com/ryanoasis/nerd-fonts/master/patched-fonts/Noto/Sans-Mono
    for w in Regular Bold; do
        curl -fsSL -o "$fontdir/NotoSansMNerdFontMono-$w.ttf" "$base/NotoSansMNerdFontMono-$w.ttf"
    done
    command -v fc-cache >/dev/null && fc-cache -f
    return 0
}

install_shell() {
    [ -d "$HOME/.oh-my-zsh" ] ||
        git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
    ln -sfn "$DOTFILES/.zshrc" "$HOME/.zshrc"

    case "$OS" in
        Darwin) login_shell="$(dscl . -read "/Users/$USER" UserShell | awk '{print $2}')" ;;
        *) login_shell="$(getent passwd "$USER" | cut -d: -f7)" ;;
    esac
    if [ "$(basename "$login_shell")" != zsh ]; then
        say "login shell -> zsh"
        chsh -s "$(command -v zsh)"
    fi
}

install_tmux_plugins() {
    [ -d "$HOME/.tmux/plugins/tpm" ] ||
        git clone --depth 1 https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
}

case "$OS" in
    Linux) install_linux_packages ;;
    Darwin) install_macos_packages ;;
    *) echo "unsupported OS: $OS" >&2; exit 1 ;;
esac
install_neovim
install_font
install_tmux_plugins
install_shell

say "done: open a new terminal (log out and back in if the login shell changed)"
say "inside tmux press prefix + I to install tmux plugins"
