# Dotfiles

Chezmoi manages personal settings and mise supplies CLI tools. See the
[ownership decision](https://github.com/alex-bue/nix-config/blob/main/docs/environment-ownership.md) for machine and project boundaries.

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
