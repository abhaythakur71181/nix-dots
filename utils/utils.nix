{ pkgs, ... }:

{
  # Note: Development tools have been moved to home-manager
  # This file can be used for system-wide development tools if needed
  environment.systemPackages = with pkgs; [
    libffi
    libxml2
    binutils
    llvm
  ];
}
