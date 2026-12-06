# Dotfiles

On a new machine with Git and curl:

```sh
sh -c "$(curl -fsSL https://chezmoi.io/get)" -- \
  -b "$HOME/.local/bin" init --apply alex-bue
```

If Chezmoi is already installed, run `chezmoi init --apply alex-bue`. On an
existing setup, omit `--apply` to review `chezmoi diff` before `chezmoi apply`.

Choose your Git name and email when prompted, then open a new shell. Run
`chezmoi update` to pull and apply updates.

## Optional GUI app configs

Set `data.guiApps` in your local chezmoi config to the apps you want configured
on that machine. For example, in `~/.config/chezmoi/chezmoi.yaml`, add this list
under the existing `data` key:

```yaml
data:
  guiApps: [aerospace, ghostty, wezterm]
```

Omit apps you do not use. The default list is empty, and AeroSpace only applies
on macOS. Install the apps separately, then review and apply the dotfiles.
