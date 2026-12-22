{ pkgs, ... }:

{
  fonts.packages = [
    # Sans-serif
    pkgs.inter
    pkgs.noto-fonts-cjk-sans

    # Serif
    pkgs.noto-fonts-cjk-serif
    pkgs.source-serif

    # Monospace
    pkgs.maple-mono.NF-CN
    pkgs.nerd-fonts.jetbrains-mono
  ];
}
