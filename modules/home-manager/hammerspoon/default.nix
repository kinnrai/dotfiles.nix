{ config, inputs, lib, osConfig, ... }:

let
  hs = lib.escapeShellArg "${osConfig.homebrew.prefix}/bin/hs";

  spoons = {
    FnMate = { };
    MiddleClickDragScroll.start = true;
  };

  spoonFiles = lib.mapAttrs' (name: _: lib.nameValuePair "hammerspoon/Spoons/${name}.spoon" {
    source = "${inputs.hammerspoon-spoons}/Source/${name}.spoon";
    recursive = true;
  }) spoons;

  loadSpoon = name: options:
    let
      start = lib.optionalString (options.start or false) ":start()";
    in
    ''hs.loadSpoon("${name}")${start}'';
in
{
  targets.darwin.defaults."org.hammerspoon.Hammerspoon".MJConfigFile =
    "${config.xdg.configHome}/hammerspoon/init.lua";

  xdg.configFile = spoonFiles // {
    "hammerspoon/init.lua".source = ./init.lua;
    "hammerspoon/windows.lua".source = ./windows.lua;
    "hammerspoon/spoons.lua".text = lib.concatMapAttrsStringSep "\n" loadSpoon spoons;
  };

  home.activation.reloadHammerspoon = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    # Delay reload so the IPC client can disconnect before its port closes.
    if /usr/bin/pgrep -x -u "$UID" Hammerspoon >/dev/null; then
      run ${hs} \
        -c '_G.homeManagerReload = hs.timer.doAfter(0.5, hs.reload)' </dev/null ||
        echo "Hammerspoon: reload the configuration manually." >&2
    fi
  '';
}
