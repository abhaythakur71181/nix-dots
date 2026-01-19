{ pkgs, ... }:

{
  # User applications
  home.packages = with pkgs; [
    spotify
    youtube-music
    discord.override
    {
      withOpenASAR = true;
      withTTS = true;
    }
    telegram-desktop
    vscodium
    brave
  ];
}
