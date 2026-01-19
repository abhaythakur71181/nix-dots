{
  inputs,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ../modules/shared/hyprland.nix
    ../modules/shared/theme.nix
    ../modules/shared/wayland-utils.nix
  ];

  home.username = "tuf";
  home.homeDirectory = "/home/tuf";
  home.stateVersion = "24.05";

  programs.home-manager.enable = true;

  # TUF-specific packages
  # Add packages specific to the TUF user here
  home.packages = with pkgs; [
    # Terminal and editor
    kitty
    starship

    # User applications
    spotify
    (discord.override {
      withOpenASAR = true;
      withTTS = true;
    })
    brave

    # Utils tools
    wofi

    # Development tools
    mold
    clang
    lld
    lldb
    jdk11
  ];

  # TUF-specific programs
  # Git configuration
  programs.git = {
    enable = true;
    userName = "falcon71181";
    userEmail = "abhaythakur71181@gmail.com";
    extraConfig = {
      credential.helper = "store";
      "filter \"lfs\"" = {
        clean = "git-lfs clean -- %f";
        smudge = "git-lfs smudge -- %f";
        process = "git-lfs filter-process";
        required = true;
      };
    };
  };

  # Tmux configuration
  home.file.".tmux.conf" = {
    text = ''
      unbind C-b
      set-option -g prefix C-a
      bind-key C-a send-prefix

      set -g mouse on
      set -s exit-empty off
      set -g base-index 1
      setw -g pane-base-index 1
      set-option -wg automatic-rename off
    '';
  };

  programs.zsh.enable = true;
  # Kitty configuration
  programs.kitty = {
    enable = true;
    font = {
      name = "Iosevka Nerd Font";
      size = 15;
    };
    settings = {
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      remember_window_size = "no";
      initial_window_width = 950;
      initial_window_height = 500;
      cursor_blink_interval = 0.5;
      cursor_stop_blinking_after = 0;
      scrollback_lines = 10000;
      enable_audio_bell = "no";
      window_padding_width = 0;
      hide_window_decorations = "yes";
      confirm_os_window_close = 0;
      background_opacity = "0.9";
      foreground = "#a9b1d6";
      background = "#000000";
      color0 = "#414868";
      color8 = "#414868";
      color1 = "#f7768e";
      color9 = "#f7768e";
      color2 = "#73daca";
      color10 = "#73daca";
      color3 = "#e0af68";
      color11 = "#e0af68";
      color4 = "#7aa2f7";
      color12 = "#7aa2f7";
      color5 = "#bb9af7";
      color13 = "#bb9af7";
      color6 = "#7dcfff";
      color14 = "#7dcfff";
      color7 = "#c0caf5";
      color15 = "#c0caf5";
      cursor = "#c0caf5";
      cursor_text_color = "#1a1b26";
      selection_foreground = "none";
      selection_background = "#28344a";
      active_border_color = "#3d59a1";
      inactive_border_color = "#101014";
      bell_border_color = "#e0af68";
      tab_bar_style = "fade";
      tab_fade = 1;
      active_tab_foreground = "#3d59a1";
      active_tab_background = "#16161e";
      active_tab_font_style = "bold";
      inactive_tab_foreground = "#787c99";
      inactive_tab_background = "#16161e";
      inactive_tab_font_style = "bold";
      tab_bar_background = "#101014";
      url_color = "#007bff";
      url_style = "curly";
      open_url_with = "default";
      detect_urls = "yes";
      underline_hyperlinks = "hover";
    };
  };
}
