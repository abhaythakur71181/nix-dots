{ pkgs, ... }:

{
  fonts.packages =
    with pkgs;
    [
      jetbrains-mono
      noto-fonts-color-emoji
      # This installs the entire Nerd Fonts collection
      nerd-fonts.symbols-only # Great for icons in any font
      nerd-fonts._0xproto
    ]
    ++ (builtins.filter lib.isDerivation (builtins.attrValues pkgs.nerd-fonts));
}
