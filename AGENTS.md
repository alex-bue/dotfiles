# Personal environment

Keep the terminal environment usable on macOS and Linux, including Ubuntu
and WSL without Nix. See the [ownership decision](https://github.com/alex-bue/nix-config/blob/main/docs/environment-ownership.md).

- Check both repositories for existing owners before adding tools or files.
  Inspect templates, exclusions and active host imports. Keep one writer
  per target. Coordinate handovers before replacing Home Manager symlinks.
- Add personal CLI tools and default runtimes to
  `home/dot_config/mise/conf.d/10-dotfiles.toml.tmpl`. Verify backend support
  on target platforms. Pin sensitive versions. Keep project pins in projects.
- Use chezmoi for personal dotfiles and file-based GUI preferences. Keep
  secrets in a secret manager and generated state local.
- Route GUI installs, services, fonts and privileged integration to nix-config
  on managed hosts. Document bootstrap exceptions there. Keep bootstrap
  independent of Nix and avoid activating the other repository.
- Explain changes spanning both repositories and validate them separately.
  Test bootstrap changes with `sh tests/bootstrap.sh` in a disposable
  environment. Inspect rendered diffs before any handover. Do not apply to
  a live home without explicit approval.
