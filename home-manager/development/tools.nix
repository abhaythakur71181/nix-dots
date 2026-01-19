{ pkgs, ... }:

{
  # Development tools (user-level)
  home.packages = with pkgs; [
    mold
    clang
    lld
    lldb
    musl
    jdk11
    dioxus-cli
    trunk
  ];

  # Enable direnv
  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;
}
