{ config, lib, pkgs, ... }:

{
  imports = [ ./hardware.nix ];

  networking.hostName = "nixos";
  user.name = "float";
  system.stateVersion = "26.11";

  # Networking, audio and Bluetooth for the desktop session
  networking.networkmanager.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  security.rtkit.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Swap comprimido em RAM
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # Prioridade de processos para o desktop
  services.system76-scheduler.enable = true;

  # Impressão, containers e banco de dados
  services.printing.enable = true;
  services.postgresql.enable = true;
  virtualisation.docker.enable = true;
  # Real Docker instead of podman's docker-compat shim
  virtualisation.podman.dockerCompat = lib.mkForce false;

  # Fuso horário, idioma e teclado ABNT2
  time.timeZone = "America/Porto_Velho";
  i18n.defaultLocale = "pt_BR.UTF-8";

  services.xserver.xkb = {
    layout = "br";
    variant = "abnt2";
    options = "terminate:ctrl_alt_bksp";
  };
  console.useXkbConfig = true;

  programs.firefox.enable = true;

  # Jogos: Steam, gamemode e HUD do mangohud
  programs.steam.enable = true;
  programs.gamemode.enable = true;
  hardware.steam-hardware.enable = true;
  hardware.graphics.enable32Bit = true;

  # Execução de AppImages e binários dinâmicos (ld)
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
  programs.nix-ld.enable = true;

  # Programas de sistema
  environment.systemPackages = with pkgs; [
    android-tools
    audacity
    ffmpeg
    gimp
    inkscape
    jdk17
    mangohud
    mpv
    nodejs
    obs-studio
    retroarch
    sqlite
    unzip
    uv
    vim
    vscode
    watchman
    wget
    yt-dlp
    zip
  ];

  # Back up existing dotfiles instead of failing the first activation
  home-manager.users.float.home.backupFileExtension = "hm-backup";
}
