{ pkgs, ... }:

{
  # Theme packages (user-level)
  # Note: Package overrides are defined at system level in display/theme.nix
  home.packages = with pkgs; [
    numix-icon-theme-circle
    colloid-icon-theme
    catppuccin-gtk
    catppuccin-kvantum
    catppuccin-cursors.macchiatoTeal
  ];

  # Theme environment variables (user-level)
  home.sessionVariables = {
    GTK_THEME = "catppuccin-macchiato-teal-standard";
    XCURSOR_THEME = "Catppuccin-Macchiato-Teal";
    XCURSOR_SIZE = "24";
    HYPRCURSOR_THEME = "Catppuccin-Macchiato-Teal";
    HYPRCURSOR_SIZE = "24";
  };

  # GTK configuration
  gtk = {
    enable = true;
    theme = {
      name = "catppuccin-macchiato-teal-standard";
      package = pkgs.catppuccin-gtk.override {
        accents = [ "teal" ];
        size = "standard";
        variant = "macchiato";
      };
    };
    iconTheme = {
      name = "Colloid-teal";
      package = pkgs.colloid-icon-theme.override { colorVariants = ["teal"]; };
    };
    cursorTheme = {
      name = "Catppuccin-Macchiato-Teal";
      package = pkgs.catppuccin-cursors.macchiatoTeal;
      size = 24;
    };
  };

  # Qt configuration
  qt = {
    enable = true;
    platformTheme = "gtk2";
    style = {
      name = "gtk2";
      package = pkgs.qt6Packages.qtstyleplugins;
    };
  };
}
