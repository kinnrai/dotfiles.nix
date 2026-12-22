{ pkgs, ... }:

{
  imports = [
    ./themes.nix
    ./editor.nix
    ./settings.nix
    ./bindings.nix
    ./pagination.nix
  ];

  programs.zen-browser.nativeMessagingHosts = [ pkgs.tridactyl-native ];
}
