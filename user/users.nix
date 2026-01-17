{ pkgs, ... }:

{
  # Define user accounts. Don't forget to set passwords with 'passwd'.
  # User packages are managed by home-manager

  users.users.tuf = {
    isNormalUser = true;
    description = "TUF User";
    extraGroups = [ "networkmanager" "input" "wheel" "video" "audio" ];
    shell = pkgs.fish;
  };

  users.users.pc = {
    isNormalUser = true;
    description = "PC User";
    extraGroups = [ "networkmanager" "input" "wheel" "video" "audio" "docker" ];
    shell = pkgs.fish;
  };

  # Change runtime directory size
  services.logind.extraConfig = "RuntimeDirectorySize=8G";
}
