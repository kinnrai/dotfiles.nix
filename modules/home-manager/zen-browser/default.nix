{ inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    ./preferences/privacy.nix
    ./search
    ./tridactyl
  ];

  programs.zen-browser.enable = true;
}
