{ inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    ./preferences/browsing.nix
    ./preferences/privacy.nix
    ./search
    ./tridactyl
  ];

  programs.zen-browser.enable = true;
}
