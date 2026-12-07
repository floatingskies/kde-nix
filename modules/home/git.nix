{ lib, pkgs, ... }:
{
  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = "Arik C. Novais";
          email = "arielcloss@gmail.com";
        };
        pull.rebase = true;
      };
    };

    gpg.enable = true;

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        syntax-theme = "ansi";
      };
    };

    lazygit = {
      enable = true;
      settings = {
        gui.showNumstatInFilesView = true;
        git.diffRenderers = [
          {
            command = "delta --paging=never";
          }
        ];
      };
    };
  };

  services.gpg-agent = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    enable = true;
    pinentry.package = pkgs.pinentry-gnome3;
  };
}
