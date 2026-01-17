{ pkgs, ... }:

{
  # Wayland utilities and tools (shared)
  home.packages = with pkgs; [
    # Wayland compositor utilities
    grim
    slurp
    swappy
    wl-clipboard
    wl-clip-persist
    cliphist
    xdg-utils
    wtype
    wlrctl
    
    # Desktop environment tools
    waybar
    rofi-wayland
    dunst
    avizo
    wlogout
    
    # Media and image tools
    imagemagick
    ffmpeg_6-full
    wl-screenrec
    gifsicle
    
    # System utilities
    at-spi2-atk
    qt6.qtwayland
    psi-notify
    poweralertd
    playerctl
    psmisc
  ];
}
