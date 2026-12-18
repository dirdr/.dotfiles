# never repeat PATH entries (zsh keeps the first occurrence)
typeset -U path PATH

if [ -z "$TMUX" ] && command -v tmux >/dev/null
then
    tmux attach -t TMUX || tmux new -s TMUX
fi

command -v fastfetch >/dev/null && fastfetch

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change the frequency the auto-updater is run (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line to set how old an update must be before it's applied, manually or via the auto-updater (in days).
# zstyle ':omz:update' cooldown 10

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
# # ~/.zshrc

command -v starship >/dev/null && eval "$(starship init zsh)"

alias vim="nvim"
alias rm="rm -iv"
alias k="kubectl"

if [[ "$OSTYPE" == darwin* ]]; then
  alias bup="brew update && brew upgrade && brew cleanup"
  command -v aerospace >/dev/null && alias as="aerospace"
else
  alias bup="sudo apt update && sudo apt upgrade && sudo apt autoremove"
  # Debian/Ubuntu ship fd as "fdfind"
  command -v fd >/dev/null || { command -v fdfind >/dev/null && alias fd="fdfind"; }
fi

if [[ "$HOME" == *numspot* ]]; then
  export GOPRIVATE=gitlab.tooling.cloudgouv-eu-west-1.numspot.internal
fi

command -v kubectl >/dev/null && source <(kubectl completion zsh)
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

gpg_tty=$(tty 2>/dev/null) && export GPG_TTY="$gpg_tty"

if [[ "$OSTYPE" == darwin* ]]; then
  export PNPM_HOME="$HOME/Library/pnpm"
else
  export PNPM_HOME="$HOME/.local/share/pnpm"
fi
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PNPM_HOME:$PATH" ;;
esac

export PATH="$HOME/.local/bin:$HOME/go/bin:$PATH"

for f in /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
         /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
         /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
         /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
  [[ -r "$f" ]] && source "$f"
done

alias dotfiles-sync="~/.config/dotfiles-sync.sh"
# tenant tunnel (local kubectl/k9s access to Kamaji tenant clusters)
export PATH="$HOME/bin:$PATH"
alias tt='tenant-tunnel.sh'

export EDITOR='nvim'
export VISUAL='nvim'

dry=(--dry-run=client -o yaml)

[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# Added by tmux-git-autofetch: fetches a repo when you cd into it.
if [ -x ~/.config/tmux/plugins/tmux-git-autofetch/git-autofetch.tmux ]; then
  autoload -Uz add-zsh-hook
  tmux-git-autofetch() { (~/.config/tmux/plugins/tmux-git-autofetch/git-autofetch.tmux --current &) }
  add-zsh-hook chpwd tmux-git-autofetch
fi
    
