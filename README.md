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

## Linux and WSL

Install Git and curl before bootstrapping. Provide unzip and a C compiler
for editor plugins, plus wl-clipboard on Wayland. On NixOS, the host also
provides compatibility for dynamically linked Linux tools. The optional
nix-direnv integration loads only when installed under the system profile.

When migrating from Home Manager, preserve local edits and release its
managed files before applying these dotfiles. Check `chezmoi diff` for
unexpected replacements. Keep your previous generation available until
you've verified the new shell and desktop.

On Linux, installing Niri or Noctalia enables its personal settings on the
next apply. Niri launches Noctalia when available. Review Noctalia settings
before reapplying if you changed them in the UI.
