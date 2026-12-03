{ config, lib, pkgs, ... }:

let
  ghostty = config.programs.ghostty.package;
  # Wait for this editor window so Tridactyl reads the file after Neovim exits.
  editor =
    if pkgs.stdenv.hostPlatform.isDarwin then
      lib.concatStringsSep " " [
        "${ghostty}/Applications/Ghostty.app/Contents/MacOS/ghostty"
        "--title=TridactylEditor"
        "--quit-after-last-window-closed=true"
        "--window-save-state=never"
        "-e"
      ]
    else
      "${lib.getExe ghostty} -e";
in
{
  xdg.configFile."tridactyl/tridactylrc".text = ''
    set editorcmd ${editor} ${lib.getExe pkgs.neovim} -- "%f"
  '';
}
