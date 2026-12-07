{ lib, ... }:
{
  imports = [
    ./alacritty.nix
    ./fastfetch.nix
    ./git.nix
    ./k8s.nix
    ./kde.nix
    ./neovim
    ./packages.nix
    ./scripts
    ./shell.nix
    ./tmux.nix
  ];

  home.stateVersion = lib.mkDefault "26.11";
  xdg.enable = true;
}
