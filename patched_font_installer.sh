#!/usr/bin/env bash

set -euo pipefail

font_name="JetBrainsMono"

if [[ "$OSTYPE" == "darwin"* ]]; then
    fonts_dir="$HOME/Library/Fonts"
else
    fonts_dir="$HOME/.local/share/fonts"
fi

mkdir -p "$fonts_dir"

tmp_zip="$(mktemp -t "${font_name}.XXXXXX").zip"
trap 'rm -f "$tmp_zip"' EXIT

curl -fL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/${font_name}.zip" \
    -o "$tmp_zip"

unzip -o "$tmp_zip" '*.ttf' -d "$fonts_dir"

if [[ "$OSTYPE" != "darwin"* ]]; then
    fc-cache -f
fi

echo "${font_name} Nerd Font installed successfully."
