{ pkgs, ... }:

{
  home.packages = with pkgs; [
    act
    asciinema
    bruno
    bruno-cli
    # Re-enable once the pinned nixpkgs includes the Darwin fixes for Jolt and Blender.
    # https://github.com/NixOS/nixpkgs/pull/605177
    # https://github.com/NixOS/nixpkgs/pull/605195
    # blender
    btop
    chafa
    chezmoi
    cocoapods
    codex
    codexbar
    discord
    drawio
    dust
    fastfetch
    gh
    github-copilot-cli
    git-xet
    gitleaks
    google-chrome
    gnupg
    httpie
    iina
    imhex
    # Re-enable once nixpkgs ships CLion 2026.3.0.1 or later.
    # https://github.com/NixOS/nixpkgs/issues/590447
    # jetbrains.clion
    jetbrains.goland
    jetbrains.idea
    jetbrains.pycharm
    jetbrains.webstorm
    keka
    kubernetes-helm
    lazydocker
    localsend
    mas
    mihomo
    mkvtoolnix-cli
    rayburst
    nh
    nixpkgs-review
    nmap
    obsidian
    orbstack
    pandoc
    payload-dumper-go
    pinentry_mac
    python3Packages.huggingface-hub
    qlmarkdown
    qq
    rsync
    shell-gpt
    shellcheck
    smartmontools
    socat
    stats
    syntax-highlight
    texliveFull
    tree
    wechat
    wget
    xdg-ninja
    zed-editor
    zsign
  ];
}
