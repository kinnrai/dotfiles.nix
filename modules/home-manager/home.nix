{ primaryUser, userHome, ... }:

{
  imports = [
    ./1password.nix
    ./aerospace.nix
    ./atuin.nix
    ./bat.nix
    ./direnv.nix
    ./environment.nix
    ./eza.nix
    ./fish.nix
    ./fzf
    ./ghostty.nix
    ./git.nix
    ./hammerspoon
    ./lazygit.nix
    ./mise.nix
    ./neovim.nix
    ./nix-index.nix
    ./packages.nix
    ./paneru.nix
    ./starship.nix
    ./tmux
    ./yazi
    ./toolchains.nix
    ./xdg.nix
    ./zellij
    ./zen-browser.nix
    ./zoxide.nix
    ./zsh
  ];

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
