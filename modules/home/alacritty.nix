{
  config,
  pkgs,
  ...
}:
let
  promptNewline = ''\u001b\u000d'';
in
{
  home.packages = [ pkgs.nerd-fonts.meslo-lg ];

  programs.alacritty = {
    enable = true;
    settings = {
      # Catppuccin Macchiato, matching the Plasma color scheme; CLI/TUI tools inherit these via ANSI.
      colors = {
        primary = {
          background = "#24273a";
          foreground = "#cad3f5";
          bright_foreground = "#b7bdf8";
        };
        cursor = {
          text = "#24273a";
          cursor = "#cad3f5";
        };
        selection = {
          text = "#cad3f5";
          background = "#363a4f";
        };
        normal = {
          black = "#494d64";
          red = "#ed8796";
          green = "#a6da95";
          yellow = "#eed49f";
          blue = "#8aadf4";
          magenta = "#c6a0f6";
          cyan = "#8bd5ca";
          white = "#b8c0e0";
        };
        bright = {
          black = "#5b6078";
          red = "#ed8796";
          green = "#a6da95";
          yellow = "#eed49f";
          blue = "#8aadf4";
          magenta = "#c6a0f6";
          cyan = "#8bd5ca";
          white = "#a5adcb";
        };
      };

      terminal.shell = {
        program = "${config.home.profileDirectory}/bin/zsh";
        args = [
          "-l"
          "-c"
          "exec tmux new-session -A -s main"
        ];
      };

      window = {
        decorations = "none";
        dynamic_padding = true;
        padding = {
          x = 2;
          y = 1;
        };
      };

      keyboard.bindings = [
        {
          key = "Enter";
          mods = "Shift";
          mode = "~Vi|~Search";
          chars = promptNewline;
        }
      ];

      font = {
        size = 12;
        normal.family = "MesloLGS Nerd Font Mono";
      };

      selection = {
        save_to_clipboard = true;
      };
    };
  };
}
