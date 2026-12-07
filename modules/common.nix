# Nix settings, the per-host user option and Home Manager wiring.
{
  config,
  lib,
  ...
}:
{
  options.user.name = lib.mkOption {
    type = lib.types.nonEmptyStr;
    description = "Primary username for this system (set per host).";
  };

  config = {
    nixpkgs.config.allowUnfree = true;

    nix = {
      channel.enable = false;

      settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      optimise.automatic = true;
    };

    # Home Manager owns compinit and the prompt.
    programs.zsh = {
      enable = true;
      enableBashCompletion = false;
      enableGlobalCompInit = false;
      promptInit = "";
    };

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.${config.user.name}.imports = [ ./home/base.nix ];
    };
  };
}
