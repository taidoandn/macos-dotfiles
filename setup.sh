#!/bin/bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
[[ $(uname -s) == Darwin ]] || { echo 'macOS only'; exit 1; }
if ! xcode-select -p >/dev/null 2>&1; then
    xcode-select --install
    echo 'Finish installing Command Line Tools and rerun setup.sh.'
    exit 1
fi
if [[ ! -x /opt/homebrew/bin/brew && ! -x /usr/local/bin/brew ]] && ! command -v brew >/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi
zsh -n config/terminal.zsh
brew bundle --file=Brewfile --no-upgrade
nvm_dir="${NVM_DIR:-$HOME/.nvm}"
if [[ ! -s "$nvm_dir/nvm.sh" ]]; then
    git clone --depth 1 --branch v0.42.0 https://github.com/nvm-sh/nvm.git "$nvm_dir"
fi
backup=$(mktemp -d "$HOME/terminal-backup.XXXXXXXX")
for f in "Library/Application Support/Code/User/settings.json" .zshrc .config/starship.toml .config/ghostty/config .config/terminal.zsh; do
    if [[ -f "$HOME/$f" ]]; then
        mkdir -p "$backup/$(dirname "$f")"
        cp -p "$HOME/$f" "$backup/$f"
    fi
done
bash scripts/fonts.sh
mkdir -p "$HOME/.config/ghostty"
install_config() {
    local src="$1" dest="$2" tmp
    tmp=$(mktemp "${dest}.tmp.XXXXXXXX")
    cp "$src" "$tmp"
    mv -f "$tmp" "$dest"
}
install_config config/starship.toml "$HOME/.config/starship.toml"
install_config config/ghostty.conf "$HOME/.config/ghostty/config"
install_config config/terminal.zsh "$HOME/.config/terminal.zsh"
touch "$HOME/.zshrc"
line='source "$HOME/.config/terminal.zsh"'
if ! grep -Fqx "$line" "$HOME/.zshrc"; then
    printf '\n%s\n' "$line" >> "$HOME/.zshrc"
fi
printf 'Setup complete. Backup: %s\nQuit and reopen VS Code and Ghostty.\n' "$backup"
