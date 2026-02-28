{ inputs, pkgs, ... }:

let
  # Define the nightly toolchain from your file
  nightlyRust = pkgs.rust-bin.fromRustupToolchainFile ../rust-toolchain.toml;
in
{
  # Override packages
  # nixpkgs.config.packageOverrides = pkgs: {
  #   nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
  #     inherit pkgs;
  #   };
  # };
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    net-tools
    glib
  ];
}
