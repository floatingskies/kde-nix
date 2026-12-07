{
  config,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ../common.nix
    ./kde
  ];

  # plasma-manager provides the declarative `programs.plasma` options used by
  # modules/home/kde.nix.
  home-manager.sharedModules = [ inputs.plasma-manager.homeModules.plasma-manager ];

  boot = {
    consoleLogLevel = 0;
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [ "quiet" ];
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
      };
      timeout = 0;
    };
    plymouth.enable = true;
  };

  systemd.services.NetworkManager-wait-online.enable = false;

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  users.users.${config.user.name} = {
    description = config.user.name;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    isNormalUser = true;
    shell = config.programs.zsh.package;
  };

  security.sudo.wheelNeedsPassword = false;
}
