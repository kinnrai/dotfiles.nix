{ pkgs, ... }:

{
  imports = [
    ./themes.nix
    ./editor.nix
    ./settings.nix
    ./bindings.nix
  ];

  programs.zen-browser.nativeMessagingHosts = [ pkgs.tridactyl-native ];
}
