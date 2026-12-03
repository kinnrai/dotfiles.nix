{ inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    ./tridactyl.nix
  ];

  programs.zen-browser = {
    enable = true;

    darwin.packageMode = "signed";
  };
}
