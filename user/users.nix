{ pkgs, ... }:

{
  # Define user accounts
  users.users.tuf = {
    isNormalUser = true;
    description = "TUF User";
    extraGroups = [
      "networkmanager"
      "input"
      "wheel"
      "video"
      "audio"
      "docker"
    ];
    shell = pkgs.fish;
  };

  users.users.pc = {
    isNormalUser = true;
    description = "PC User";
    extraGroups = [
      "networkmanager"
      "input"
      "wheel"
      "video"
      "audio"
      "docker"
    ];
    shell = pkgs.fish;
  };

  # Change runtime directory size (works in modern NixOS)
  services.logind.settings.Login = {
    RuntimeDirectorySize = "8G";
  };
}
