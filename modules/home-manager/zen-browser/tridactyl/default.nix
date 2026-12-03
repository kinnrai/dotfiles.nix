{ pkgs, ... }:

{
  imports = [
    ./themes.nix
    ./editor.nix
  ];

  programs.zen-browser.nativeMessagingHosts = [ pkgs.tridactyl-native ];
}
