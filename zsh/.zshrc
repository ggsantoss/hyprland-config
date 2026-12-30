if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# --- NVM ---
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# --- PATHS ---
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.bun/bin:$PATH"
export PATH="$PATH:$HOME/.dotnet/tools"

export BUN_INSTALL="$HOME/.bun"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

export NNN_FIFO='/tmp/nnn.fifo'
export NNN_PLUG='p:preview-tui'
export NNN_OPENER="kitty -e nvim"
alias nnn='nnn -P preview-tui'

export KITTY_LISTEN_ON=unix:/tmp/kitty

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias update='sudo pacman -Syu'
alias ff='fastfetch'
alias fastfetch-random='~/.config/fastfetch/random_ascii.sh'
alias ff='~/.config/fastfetch/random_ascii.sh'
alias ffx='fastfetch-random'

if command -v fastfetch &> /dev/null; then
    fastfetch-random
fi


[ -f ~/.zshrc.local ] && source ~/.zshrc.localr
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

# Load Angular CLI autocompletion.
# ng completion travava o shell por >20s a cada terminal; carrega só no 1º uso do ng
ng() { unfunction ng; source <(command ng completion script 2>/dev/null); command ng "$@"; }

# dotnetup: begin
if [ -x '/home/gui/.dotnetup/dotnetup' ]; then
    eval "$('/home/gui/.dotnetup/dotnetup' env script --shell zsh --dotnet --dotnetup)"
fi
# dotnetup: end
export PATH="$HOME/.local/share/workstation/bin:$PATH"  # workstation
