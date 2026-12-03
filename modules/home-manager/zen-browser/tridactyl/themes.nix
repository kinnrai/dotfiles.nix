{ inputs, lib, pkgs, ... }:

let
  darkFlavor = "macchiato";
  themes = {
    catppuccin-cli = "mauve";
    catppuccin-vimium = "vimium-mauve";
    catppuccin-legacy = "legacy";
    catppuccin-vimium-legacy = "vimium-legacy";
  };
  themeDir = "${inputs.catppuccin-tridactyl}/themes";
  themeFiles = lib.mapAttrs' (name: variant:
    lib.nameValuePair "tridactyl/themes/${name}.css" {
      source = pkgs.runCommand "${name}.css" { } ''
        {
          cat ${themeDir}/catppuccin-latte-${variant}.css
          echo '@media (prefers-color-scheme: dark) {'
          cat ${themeDir}/catppuccin-${darkFlavor}-${variant}.css
          echo '}'
        } > "$out"
      '';
    }
  ) themes;
in
{
  xdg.configFile = themeFiles // {
    "tridactyl/tridactylrc".text = lib.mkBefore (
      lib.concatMapStringsSep "\n" (name: "loadtheme ${name}") (builtins.attrNames themes)
    );
  };
}
