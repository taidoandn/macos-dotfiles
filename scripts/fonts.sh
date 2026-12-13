#!/bin/bash
set -euo pipefail

# Check registered fonts, since a .ttf file alone does not guarantee activation.
registered=$(atsutil fonts -list)
missing=0
for family in JetBrainsMonoNF JetBrainsMonoNFM; do
    for style in Regular Bold Italic BoldItalic; do
        if ! grep -Eq "^[[:space:]]*${family}-${style}[[:space:]]*$" <<< "$registered"; then
            echo "Missing font: ${family}-${style}" >&2
            missing=1
        fi
    done
done
if (( missing )); then
    echo "Install font-jetbrains-mono-nerd-font with Homebrew or enable the missing fonts in Font Book, then rerun setup." >&2
    exit 1
fi
echo "All 8 JetBrainsMono Nerd Font faces are registered."

settings="$HOME/Library/Application Support/Code/User/settings.json"
font="'JetBrainsMono Nerd Font Mono', monospace"
if [[ ! -s "$settings" || $(tr -d "[:space:]" < "$settings") == "{}" ]]; then
    mkdir -p "$(dirname "$settings")"
    cat > "$settings" <<EOF
{
  "editor.fontFamily": "$font",
  "terminal.integrated.fontFamily": "$font"
}
EOF
else
    # Leave custom settings and JSONC comments intact.
    for key in editor.fontFamily terminal.integrated.fontFamily; do
        if ! grep -F "\"$key\"" "$settings" | grep -F 'JetBrainsMono Nerd Font Mono' >/dev/null; then
            echo "Check VS Code setting: \"$key\": \"$font\""
        fi
    done
fi
