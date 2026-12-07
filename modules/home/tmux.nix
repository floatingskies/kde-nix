{
  config,
  pkgs,
  ...
}:
{
  programs.tmux = {
    enable = true;
    baseIndex = 1;
    focusEvents = true;
    historyLimit = 10000;
    keyMode = "vi";
    mouse = true;
    prefix = "C-q";
    shell = "${config.home.profileDirectory}/bin/zsh";
    terminal = "tmux-256color";

    plugins = [
      pkgs.tmuxPlugins.catppuccin
      {
        plugin = pkgs.tmuxPlugins.vim-tmux-navigator;
        extraConfig = ''
          # Preserve Atuin's own navigation keys alongside Vim and fzf.
          set -g @vim_navigator_pattern '(\S+/)?g?\.?(view|l?n?vim?x?|fzf|atuin)(diff)?(-wrapped)?'
        '';
      }
    ];

    extraConfig = ''
      # Renumber windows automatically when one is closed.
      set -g renumber-windows on

      # Catppuccin Macchiato status bar, matching the desktop theme.
      set -g @catppuccin_flavor "macchiato"
      set -g @catppuccin_status_background "none"
      set -g @catppuccin_window_current_number_color "#{@thm_peach}"
      set -g @catppuccin_window_current_text " #W"
      set -g @catppuccin_window_current_text_color "#{@thm_bg}"
      set -g @catppuccin_window_number_color "#{@thm_blue}"
      set -g @catppuccin_window_text " #W"
      set -g @catppuccin_window_text_color "#{@thm_surface_0}"
      set -g @catppuccin_status_left_separator "█"

      set -g status-justify absolute-centre
      set -g status-left ""
      set -g window-status-separator " • "
      set -g status-right "#{E:@catppuccin_status_host}#{E:@catppuccin_status_date_time}"

      # Muted inactive borders and rounded popups on the terminal background.
      set -g pane-border-style "fg=brightblack"
      set -g popup-style default
      set -g popup-border-style "fg=brightblack"
      set -g popup-border-lines rounded

      # Allow applications inside tmux to copy to the system clipboard
      set -s set-clipboard on
      # Forward tmux-wrapped terminal sequences, including clipboard requests
      set -g allow-passthrough on

      # Vi copy-mode selection and yank bindings
      bind -T copy-mode-vi v send-keys -X begin-selection
      bind -T copy-mode-vi C-v send-keys -X rectangle-toggle
      bind -T copy-mode-vi y send-keys -X copy-selection-and-cancel

      # Split panes while preserving the current directory
      unbind '"'
      unbind %
      bind v split-window -h -c "#{pane_current_path}"
      bind s split-window -v -c "#{pane_current_path}"

      # Rename window with prefix + r
      bind r command-prompt -I "#W" { rename-window -- "%%" }

      # Reload tmux config by pressing prefix + R
      bind R source-file "${config.xdg.configHome}/tmux/tmux.conf" \; display "TMUX Conf Reloaded"

      # Open project selector in a popup
      bind -n C-f display-popup -E cd-to-project
    '';
  };
}
