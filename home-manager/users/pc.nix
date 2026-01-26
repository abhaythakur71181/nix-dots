{ inputs, pkgs, ... }:

{
  imports = [
    ../modules/shared/hyprland.nix
    ../modules/shared/theme.nix
    ../modules/shared/wayland-utils.nix
  ];

  home.username = "pc";
  home.homeDirectory = "/home/pc";
  home.stateVersion = "24.05";

  programs.home-manager.enable = true;

  # PC-specific packages
  # Add packages specific to the PC user here
  home.packages = with pkgs; [
    # Terminal and editor (different from tuf)
    kitty
    vim

    # PC-specific applications
    chromium
    vlc
    gimp
    inkscape
    firefox
    gsettings-desktop-schemas
    glib

    # Development tools (different set for PC)
    rustc
    cargo
    nodejs_20
    python311
    docker
    docker-compose

    # Starship for prompt
    starship
  ];

  # PC-specific programs
  programs.git.enable = true;
  programs.vim.enable = true;

  # Fish shell - enable for plugin support only
  programs.fish = {
    enable = true;

    # Fish plugins
    plugins = [
      {
        name = "nix-env";
        src = pkgs.fetchFromGitHub {
          owner = "lilyball";
          repo = "nix-env.fish";
          rev = "master";
          sha256 = "sha256-RG/0rfhgq6aEKNZ0XwIqOaZ6K5S4+/Y5EEMnIdtfPhk=";
        };
      }
    ];
  };

  # Fish configuration files (Option 2: xdg.configFile)
  xdg.configFile."fish/config.fish" = {
    source = ../files/pc/config.fish;
  };

  # FZF key bindings for fish
  xdg.configFile."fish/conf.d/key-bindings.fish" = {
    source = ../files/key-bindings.fish;
  };

  # Rustup completions (conf.d)
  xdg.configFile."fish/conf.d/rustup.fish" = {
    source = ../files/completions/rustup.fish;
  };

  # Bun completions
  xdg.configFile."fish/completions/bun.fish" = {
    source = ../files/completions/bun.fish;
  };

  # Starship configuration (Option 2: xdg.configFile)
  xdg.configFile."starship.toml" = {
    source = ../files/pc/starship.toml;
  };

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
