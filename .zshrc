source ~/dotfiles/all.zsh
if [[ "$OSTYPE" == darwin* ]]; then
  source ~/dotfiles/mac.zsh
elif [[ -n "$WSL_DISTRO_NAME" ]]; then
  source ~/dotfiles/wsl.zsh
elif [[ "$OSTYPE" == linux-gnu* ]]; then
  source ~/dotfiles/linux.zsh
fi

fpath+=(~/.local/share/zsh/site-functions)
autoload -Uz compinit && compinit

eval "$(sheldon source)"
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OH' beginning-of-line
bindkey '^[OF' end-of-line

command -v fzf >/dev/null && source <(fzf --zsh)
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
command -v mise >/dev/null && eval "$(mise activate zsh)"

if [[ -f ~/.local.sh ]]; then
  source ~/.local.sh
fi
