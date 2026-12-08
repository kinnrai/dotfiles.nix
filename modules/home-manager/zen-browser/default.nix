{ inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    ./search.nix
    ./tridactyl
  ];

  programs.zen-browser = {
    enable = true;

    darwin.packageMode = "signed";
  };
}
