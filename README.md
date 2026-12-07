# NixOS & nix-darwin Configurations

A single Nix flake covering my NixOS and macOS machines, with KDE Plasma as the
Linux desktop.

## Showcase

### KDE Plasma

![linux](./assets/screenshots/linux.png)

### macOS

![macos](./assets/screenshots/mac.png)

## Layout

```text
.
├── flake.nix          # Inputs, host definitions, and formatter
├── Makefile           # Common rebuild, update, and format commands
├── assets/
│   ├── screenshots/
│   └── wallpapers/    # KDE wallpaper (jpg) and macOS dynamic HEIC
├── hosts/             # Machine-specific configurations
│   ├── energy/        # NixOS desktop (KDE Plasma + gaming)
│   ├── xps/           # NixOS laptop (KDE Plasma)
│   └── work-mac/      # macOS work laptop (AeroSpace)
└── modules/
    ├── common.nix     # Shared Nix settings, user.name option, and HM wiring
    ├── nixos/         # NixOS baseline and the Plasma desktop + package set
    ├── darwin/        # macOS baseline, system preferences, keyboard, and AeroSpace
    └── home/          # Cross-platform Home Manager modules, Neovim, and scripts
```

## Desktop

The Linux desktop is KDE Plasma 6, configured declaratively with
[plasma-manager](https://github.com/nix-community/plasma-manager):

- **System side** (`modules/nixos/kde`): SDDM on Wayland, Plasma 6, the fonts used
  by the panel and terminal, and an excluded set of KDE applications.
- **User side** (`modules/home/kde.nix`): Catppuccin Macchiato (lavender accent)
  color scheme from `catppuccin-kde`, Tela icons, Yaru cursor, a three-part
  top panel (Kara workspace pager, digital clock, system tray), five virtual
  desktops, rounded window corners via `kde-rounded-corners`, Krohnkite tiling,
  window rules, and the wallpaper from `assets/wallpapers/kde.jpg`.
- **Terminal**: Alacritty with the Macchiato palette and a Catppuccin tmux
  status bar, started as a single tmux session.

## Conventions

- `flake.nix` wires each host directly via `nixpkgs.lib.nixosSystem` or
  `nix-darwin.lib.darwinSystem`, passing Home Manager and the matching platform
  `base.nix` alongside the host module.
- Settings live in the module that uses them; there is no shared preferences
  layer. The only custom option is `user.name` (declared in `modules/common.nix`,
  set per host).
- Directory boundaries follow platform scope strictly: `modules/common.nix` is
  shared system setup, `modules/nixos/` is NixOS-only, `modules/darwin/` is
  macOS-only, and `modules/home/` is shared across all machines.
- Baseline workstation features live in `modules/nixos/base.nix`,
  `modules/darwin/base.nix`, and `modules/home/base.nix`. Host-specific settings
  live directly in `hosts/<name>/default.nix`.
- Hardware support is plain NixOS options in each host's `hardware.nix`.
- Terminal colors are defined once in `modules/home/alacritty.nix`; CLI/TUI
  tools (`tmux`, `fzf`, `starship`, `lazygit`, `btop`, `opencode`) inherit the
  terminal's ANSI palette.

## How to use this repo for yourself

### 1. Fork and clone

Fork this repository and clone the fork.

### 2. Replace personal settings

Personal values live where they are used:

- Git name, email, and signing key: [`modules/home/git.nix`](modules/home/git.nix)
- Terminal font package, family, and size: [`modules/home/alacritty.nix`](modules/home/alacritty.nix)
- Keyboard layouts: `programs.plasma.input.keyboard` in
  [`modules/home/kde.nix`](modules/home/kde.nix)
- Username: `user.name` in each file under `hosts/` (and the NixOS user
  description in [`modules/nixos/base.nix`](modules/nixos/base.nix))

Replace `assets/wallpapers/kde.jpg` with your own wallpaper.

### 3. Rebuild

```bash
make nixos-rebuild     # sudo nixos-rebuild switch --flake .#$(hostname -s)
make flake-update      # nix flake update
make fmt               # nix fmt
```
