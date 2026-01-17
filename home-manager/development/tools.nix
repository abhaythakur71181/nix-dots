{ pkgs, ... }:

{
  # Development tools (user-level)
  home.packages = with pkgs; [
    mold
    gcc
    clang
    lld
    lldb
    musl
    jdk11
    dioxus-cli
    surrealdb
    surrealdb-migrations
    surrealist
    trunk
  ];

  # Enable direnv
  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;
}
