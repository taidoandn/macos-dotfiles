# macOS dotfiles

Nord-themed Ghostty + Zsh + Starship. Homebrew manages dependencies.

## Install

Clone this repository, review `setup.sh`, then run `bash setup.sh` from the repository directory. If Command Line Tools are missing, finish their installation and rerun. Quit and reopen VS Code and Ghostty to reload fonts.

## Update

Run `git pull --ff-only` and `bash setup.sh`. Existing managed files are backed up under `~/terminal-backup.*`. The installer appends a source line to `.zshrc` only if missing; existing shell frameworks may conflict. Config files are copied, not linked. Edit repository files and rerun setup to apply changes.

## Node.js

Setup reuses nvm in `$NVM_DIR` (default `~/.nvm`) or clones nvm v0.42.0 there. It leaves installed Node.js versions and the default alias unchanged. If you already load nvm after `terminal.zsh` in `~/.zshrc`, you can remove that duplicate initialization after setup.

Open a new terminal and run `nvm --version` to verify. On a new machine, run `nvm install --lts` to install Node.js. In a project with a `.nvmrc`, run `nvm install` once and `nvm use` when returning to the project.

## Notes

The installer overwrites managed Starship, Ghostty and terminal.zsh files after backup. Restore the desired files manually from the printed backup directory if necessary. Never commit secrets. Check for other Ghostty config locations or STARSHIP_CONFIG overrides if settings do not appear.

## Starship icons after a clean install

Run `bash setup.sh` from the cloned repository. Homebrew installs JetBrainsMono Nerd Font. The Bash script checks all eight regular, bold, italic and bold italic faces for Ghostty and VS Code with `atsutil fonts -list`. If the files are installed but missing from this list, enable them in Font Book and rerun setup. The script checks registration only.

Setup backs up VS Code settings and writes these defaults for a new or empty settings file. For existing settings, it prints suggested changes. Check the active profile if you use Settings Sync.

```json
{
  "editor.fontFamily": "'JetBrainsMono Nerd Font Mono', monospace",
  "terminal.integrated.fontFamily": "'JetBrainsMono Nerd Font Mono', monospace"
}
```

Run `bash scripts/fonts.sh` to repeat this check. Quit and reopen both apps after font changes.
