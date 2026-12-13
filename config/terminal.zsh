if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE AUTO_CD
autoload -Uz compinit
(( $+functions[compdef] )) || compinit
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if (( ! $+functions[nvm] )) && [[ -s "$NVM_DIR/nvm.sh" ]]; then
    source "$NVM_DIR/nvm.sh"
fi
alias ls='eza --icons'
alias ll='eza -lah --icons --git'
alias lt='eza --tree --level=2 --icons'
alias gs='git status'
alias gl='git log --oneline --graph --decorate'
alias reload='exec zsh'
# Nord
export BAT_THEME=Nord
export FZF_DEFAULT_OPTS="--color=fg:#D8DEE9,bg:#2E3440,hl:#EBCB8B
--color=fg+:#ECEFF4,bg+:#434C5E,hl+:#EBCB8B
--color=info:#81A1C1,prompt:#88C0D0,pointer:#BF616A,marker:#A3BE8C,spinner:#B48EAD,header:#81A1C1"
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#687892'

command -v fzf >/dev/null && source <(fzf --zsh)
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
command -v starship >/dev/null && eval "$(starship init zsh)"
if command -v brew >/dev/null; then
    _terminal_brew_prefix="$(brew --prefix)"
    for _terminal_plugin in zsh-autosuggestions zsh-syntax-highlighting; do
        _terminal_plugin_file="$_terminal_brew_prefix/share/$_terminal_plugin/$_terminal_plugin.zsh"
        [[ ! -f "$_terminal_plugin_file" ]] || source "$_terminal_plugin_file"
    done
    unset _terminal_brew_prefix _terminal_plugin _terminal_plugin_file
fi

if (( ${+ZSH_HIGHLIGHT_STYLES} )); then
    ZSH_HIGHLIGHT_STYLES[command]='fg=#88C0D0'
    ZSH_HIGHLIGHT_STYLES[builtin]='fg=#81A1C1'
    ZSH_HIGHLIGHT_STYLES[alias]='fg=#81A1C1'
    ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#BF616A,bold'
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#A3BE8C'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#A3BE8C'
fi
