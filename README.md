# NixOS Configuration

A Nix flake for this machine: NixOS 26.11 with KDE Plasma configured declaratively.

## Showcase

![KDE Plasma](./assets/screenshots/linux.png)

## Layout

```text
.
├── flake.nix          # Inputs, host definition, and formatter
├── Makefile           # Rebuild, update, and format commands
├── assets/
│   ├── screenshots/
│   └── wallpapers/    # KDE wallpaper
├── hosts/
│   └── nixos/         # This machine: hardware, hostname, user, services
└── modules/
    ├── common.nix     # Nix settings, user.name option, and HM wiring
    ├── nixos/         # NixOS baseline and the Plasma desktop package set
    └── home/          # Home Manager modules, terminal, shell, Neovim, scripts
```

## Desktop

KDE Plasma 6, configured declaratively with
[plasma-manager](https://github.com/nix-community/plasma-manager):

- **System side** (`modules/nixos/kde`): SDDM on Wayland, Plasma 6, fonts, and an
  excluded set of KDE applications.
- **User side** (`modules/home/kde.nix`): Catppuccin Macchiato (lavender accent)
  color scheme from `catppuccin-kde`, Tela icons, Yaru cursor, a three-part top
  panel (Kara workspace pager, digital clock, system tray), five virtual
  desktops, rounded window corners via `kde-rounded-corners`, Krohnkite tiling,
  window rules, ABNT2 keyboard, and the wallpaper from
  `assets/wallpapers/kde.jpg`.
- **Terminal**: Alacritty with the Macchiato palette and a Catppuccin tmux
  status bar, started as a single tmux session.

## Conventions

- `flake.nix` passes Home Manager and `modules/nixos/base.nix` alongside the host
  module for `nixosConfigurations.nixos`.
- Settings live in the module that uses them; there is no shared preferences
  layer. The only custom option is `user.name` (declared in `modules/common.nix`,
  set per host).
- `modules/nixos/` is NixOS-only; `modules/home/` is the user environment.
- Host-specific settings (hardware, timezone, locale, keymap, services) live in
  `hosts/nixos/default.nix`.
- Terminal colors are defined once in `modules/home/alacritty.nix`; CLI/TUI tools
  inherit the terminal's ANSI palette.

## Rebuild

```bash
make nixos-rebuild     # sudo nixos-rebuild switch --flake .#$(hostname -s)
make flake-update      # nix flake update
make fmt               # nix fmt
```
