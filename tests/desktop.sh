#!/bin/sh
# Exercise discovery without installing a compositor or fetching externals.
set -eu
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export HOME="$scratch"
unset XDG_CONFIG_HOME XDG_DATA_HOME XDG_CACHE_HOME XDG_STATE_HOME
cm=$(command -v chezmoi)
"$cm" --source="$PWD" init --promptDefaults
mkdir "$scratch/bin"
managed() {
  PATH="$scratch/bin" "$cm" --source="$PWD" \
    --override-data "{\"chezmoi\":{\"os\":\"$1\"}}" managed > "$scratch/paths"
}
managed linux
if grep -E '^\.config/(niri|noctalia|aerospace)/' "$scratch/paths"; then exit 1; fi
ln -s /usr/bin/true "$scratch/bin/niri"
render_niri() {
  PATH="$scratch/bin" "$cm" --source="$PWD" \
    --override-data '{"chezmoi":{"os":"linux"}}' cat "$HOME/.config/niri/config.kdl" > "$scratch/niri"
}
managed linux
render_niri
if grep -q '^spawn-at-startup' "$scratch/niri"; then exit 1; fi
grep -Fxq .config/niri/config.kdl "$scratch/paths"
if grep -Fq .config/noctalia/ "$scratch/paths"; then exit 1; fi
ln -s /usr/bin/true "$scratch/bin/noctalia-shell"
managed linux
render_niri
grep -Fxq 'spawn-at-startup "noctalia-shell"' "$scratch/niri"
grep -Fxq .config/noctalia/settings.json "$scratch/paths"
managed darwin
grep -Fxq .config/aerospace/aerospace.toml "$scratch/paths"
if grep -E '^\.config/(niri|noctalia)/' "$scratch/paths"; then exit 1; fi
