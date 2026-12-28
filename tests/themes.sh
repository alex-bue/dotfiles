#!/bin/sh
set -eu

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
cp -R home "$scratch/source"
# Theme rendering runs offline and does not install plugins or packages.
rm "$scratch/source/.chezmoiexternal.toml.tmpl"
mkdir "$scratch/dest"
config="$scratch/chezmoi.toml"

cm() {
  chezmoi --source "$scratch/source" --destination "$scratch/dest" \
    --config "$config" --cache "$scratch/cache" --persistent-state "$scratch/state" \
    --override-data '{"disabledFeatures":[]}' "$@"
}

apply_theme() {
  cm apply --exclude=scripts
  cm verify --exclude=scripts
}

check_theme() {
  ghostty_background=$1
  wezterm_background=$2
  prompt_directory=$3
  herdr_selection=$4
  tmux_accent=$5
  editor=$6
  grep -Fx "background = $ghostty_background" "$scratch/dest/.config/ghostty/themes/dotfiles"
  grep -Fx "background = \"$wezterm_background\"" "$scratch/dest/.config/wezterm/colors/dotfiles.toml"
  grep -Fx "prompt_directory = \"$prompt_directory\"" "$scratch/dest/.config/starship.toml"
  grep -Fx "selection_bg = \"$herdr_selection\"" "$scratch/dest/.config/herdr/config.toml"
  grep -Fx "set -g @accent \"$tmux_accent\"" "$scratch/dest/.config/tmux/palettes/active.tmux"
  grep -F "colorscheme = \"$editor\"" "$scratch/dest/.config/lazyvim/lua/plugins/colorscheme.lua"
}

cm init --prompt --promptString 'Git name=Theme Test,Git email=theme@example.invalid'
cp "$config" "$scratch/default.toml"
apply_theme
check_theme '#1e2326' '#2d353b' '#7fbbb3' '#495156' '#a7c080' everforest
cp -R "$scratch/dest/.config" "$scratch/everforest"

printf 'colorTheme = "catppuccin"\n' >> "$config"
cm init --promptDefaults
grep -Fx 'colorTheme = "catppuccin"' "$config"
apply_theme
check_theme '#1e1e2e' '#1e1e2e' '#b4befe' '#585b70' '#cba6f7' catppuccin-mocha

select_theme() {
  cp "$scratch/default.toml" "$config"
  printf 'colorTheme = "%s"\n' "$1" >> "$config"
  apply_theme
}

check_catppuccin() {
  select_theme "$1"
  check_theme "$2" "$2" "$3" "$4" "$5" "$1"
}

check_everforest() {
  select_theme "everforest-$1-$2"
  check_theme "$3" "$3" "$4" "$5" "$6" everforest
  editor_config="$scratch/dest/.config/lazyvim/lua/plugins/colorscheme.lua"
  grep -F "vim.o.background = \"$1\"" "$editor_config"
  grep -F "vim.g.everforest_background = \"$2\"" "$editor_config"
}

check_catppuccin catppuccin-latte '#eff1f5' '#7287fd' '#acb0be' '#8839ef'
check_catppuccin catppuccin-frappe '#303446' '#babbf1' '#626880' '#ca9ee6'
check_catppuccin catppuccin-macchiato '#24273a' '#b7bdf8' '#5b6078' '#c6a0f6'
check_catppuccin catppuccin-mocha '#1e1e2e' '#b4befe' '#585b70' '#cba6f7'

check_everforest dark hard '#1e2326' '#7fbbb3' '#495156' '#a7c080'
check_everforest dark medium '#232a2e' '#7fbbb3' '#4f585e' '#a7c080'
check_everforest dark soft '#293136' '#7fbbb3' '#555f66' '#a7c080'
check_everforest light hard '#f2efdf' '#3a94c5' '#e8e5d5' '#8da101'
check_everforest light medium '#efebd4' '#3a94c5' '#e0dcc7' '#8da101'
check_everforest light soft '#e5dfc5' '#3a94c5' '#d8d3ba' '#8da101'

if cm apply --exclude=scripts --override-data '{"colorTheme":"typo"}' > "$scratch/invalid.log" 2>&1; then
  echo 'An unknown theme was accepted.' >&2
  exit 1
fi
grep -F 'Unknown colorTheme "typo"' "$scratch/invalid.log"
cm verify --exclude=scripts

cp "$scratch/default.toml" "$config"
printf 'colorTheme = "everforest"\n' >> "$config"
apply_theme
diff -r "$scratch/everforest" "$scratch/dest/.config"
