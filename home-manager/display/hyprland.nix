{ pkgs, ... }:

{
  # Hyprland user-level packages
  home.packages = with pkgs; [
    pyprland
    hyprpicker
    hyprcursor
    hyprlock
    hypridle
    hyprpaper
    kitty
    starship
    helix
  ];

  # Hyprland environment variables (user-level)
  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    WLR_NO_HARDWARE_CURSORS = "1";
  };
}
