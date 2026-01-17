{ inputs, pkgs, ... }:

{
  # Enable Hyprland (system-level service)
  # User-level packages and environment variables are in home-manager
  programs.hyprland.enable = true;
}
