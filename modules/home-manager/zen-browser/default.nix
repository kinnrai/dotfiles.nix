{ inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    ./search
    ./tridactyl
  ];

  programs.zen-browser.enable = true;
}
