{ inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    ./preferences/appearance.nix
    ./preferences/browsing.nix
    ./preferences/privacy.nix
    ./search
    ./tridactyl
  ];

  programs.zen-browser.enable = true;
}
