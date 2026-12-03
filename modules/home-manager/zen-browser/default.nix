{ inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    ./tridactyl
  ];

  programs.zen-browser = {
    enable = true;

    darwin.packageMode = "signed";
  };
}
