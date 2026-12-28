# Dotfiles

On a new machine with Git and curl:

```sh
sh -c "$(curl -fsSL https://chezmoi.io/get)" -- \
  -b "$HOME/.local/bin" init --apply alex-bue
```

If Chezmoi is already installed, run `chezmoi init --apply alex-bue`. On an
existing setup, omit `--apply` to review `chezmoi diff` before `chezmoi apply`.

Choose your Git name and email when prompted, then open a new shell.

## Everyday commands

| Command | Use it to |
| --- | --- |
| `chezmoi diff` | Preview what would change in your home directory. |
| `chezmoi apply` | Apply changes from your local dotfiles repo. |
| `chezmoi edit ~/.zshrc` | Edit the source for a managed file. |
| `chezmoi add ~/.config/example/config.toml` | Start tracking a file that already exists. |
| `chezmoi update` | Pull remote changes and apply them. |
| `chezmoi cd` | Open a shell in the dotfiles repo. |

## Color themes

Set `defaultColorTheme` in [the repo palette data](home/.chezmoidata/colors.toml)
and commit that change to share a default across machines. The current repo
default is Everforest.

To override it on one machine with Catppuccin Frappé, run
`chezmoi edit-config` and add this setting under the existing `[data]` section:

```toml
colorTheme = "catppuccin-frappe"
```

If your chezmoi config is YAML, add `colorTheme: catppuccin-frappe` under `data:`.

Available theme names:

- `everforest-dark-hard`, `everforest-dark-medium`, `everforest-dark-soft`
- `everforest-light-hard`, `everforest-light-medium`, `everforest-light-soft`
- `catppuccin-latte`, `catppuccin-frappe`, `catppuccin-macchiato`, `catppuccin-mocha`

The default `everforest` profile preserves the original mix of dark variants.
The original `catppuccin` name still selects Mocha.

Review `chezmoi diff`, then run `chezmoi apply`. Remove the local `colorTheme`
setting to follow the repo default. Reload or reopen any running apps that still show the previous
theme.

[Palette data](home/.chezmoidata/colors.toml) supplies Ghostty, WezTerm,
Starship, Herdr, and tmux when enabled. Each app keeps its own layout and
settings. LazyVim selects the matching upstream colorscheme for syntax and
plugin highlights.
