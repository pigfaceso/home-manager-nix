# pigfaceso's Home Manager Dotfiles

Flake-based [Home Manager](https://github.com/nix-community/home-manager) configuration for user `wonwow` on `x86_64-linux`, tracking `nixos-unstable`. Works on NixOS and non-NixOS Linux (`targets.genericLinux` + GPU integration enabled).

## Install & build

```sh
# On Fedora (installs nix + nix-daemon)
make fedora

# Standalone home-manager channel (non-flake)
make home-manager

# Apply the configuration
make build    # = home-manager switch --flake .
```

## Layout

- `flake.nix` — flake entrypoint, `homeConfigurations."wonwow"`
- `home.nix` — base config (shell, session vars, imports)
- `modules/` — configuration modules, enabled ones listed below
- `files/` — local scripts and GNOME extension settings

## Enabled modules

- `packages.nix` — CLI utils (fzf, yazi, tmux, starship, lazygit, gh, ...)
- `fonts.nix` — fontconfig + adwaita-mono nerd font
- **CLI:** `git`, `newsboat`
- **Editors:** `zed`
- **Desktop:** `vlc`, `obs-studio`, `onlyoffice`, `telegram`, `localsend`, `vesktop`
- **Development:** `npm`, `pnpm`, `bun`, `python`, `laravel`, `go`, `rust`

More modules exist but are commented out in `home.nix` (zsh, tmux, neovim, alacritty, ...).

## GNOME

```sh
make gnome-personal-setup   # run files/scripts/gnome-personal-setup
make gnome-load-extension   # load PaperWM dconf settings
```

# References
- [Home manager | Home page](https://github.com/nix-community/home-manager)
- [Nix setup on Fedora](https://fedoraproject.org/wiki/Changes/Nix_package_tool)
