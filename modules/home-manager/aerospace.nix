{ config, lib, osConfig, pkgs, ... }:

let
  aerospace = lib.getExe config.programs.aerospace.package;
  hs = lib.escapeShellArg "${osConfig.homebrew.prefix}/bin/hs";

  centerFloatingWindow = pkgs.writeShellScript "center-floating-window" ''
    set -eu

    # Only the window detection callback supplies a window ID.
    if [[ $# -gt 0 ]]; then
      id=$1
    else
      read -r id layout < <(
        ${aerospace} list-windows --focused \
          --format '%{window-id} %{window-layout}'
      )
      [[ "$layout" == floating ]] || exit 0
    fi

    [[ "$id" =~ ^[0-9]+$ ]] || exit 1
    exec ${hs} -c "windows.center($id)"
  '';
in
{
  programs.aerospace = {
    enable = true;

    launchd.enable = true;

    settings = {
      config-version = 2;

      on-focused-monitor-changed = [ "move-mouse monitor-lazy-center" ];

      enable-normalization-flatten-containers = false;

      persistent-workspaces = [
        "1"
        "2"
        "3"
        "4"
        "5"
        "6"
        "7"
        "8"
        "9"
        "10"
      ];

      gaps = {
        inner.horizontal = 10;
        inner.vertical = 10;
        outer.left = 8;
        outer.bottom = 8;
        outer.top = 8;
        outer.right = 8;
      };

      mode = {
        main.binding = {
          alt-slash = "layout tiles horizontal vertical";
          alt-comma = "layout accordion horizontal vertical";

          alt-h = "focus left";
          alt-j = "focus down";
          alt-k = "focus up";
          alt-l = "focus right";

          alt-shift-h = "move left";
          alt-shift-j = "move down";
          alt-shift-k = "move up";
          alt-shift-l = "move right";

          alt-shift-backslash = "split horizontal";
          alt-shift-minus = "split vertical";

          alt-shift-f = "fullscreen";

          alt-1 = "workspace 1";
          alt-2 = "workspace 2";
          alt-3 = "workspace 3";
          alt-4 = "workspace 4";
          alt-5 = "workspace 5";
          alt-6 = "workspace 6";
          alt-7 = "workspace 7";
          alt-8 = "workspace 8";
          alt-9 = "workspace 9";
          alt-0 = "workspace 10";

          alt-shift-1 = "move-node-to-workspace --focus-follows-window 1";
          alt-shift-2 = "move-node-to-workspace --focus-follows-window 2";
          alt-shift-3 = "move-node-to-workspace --focus-follows-window 3";
          alt-shift-4 = "move-node-to-workspace --focus-follows-window 4";
          alt-shift-5 = "move-node-to-workspace --focus-follows-window 5";
          alt-shift-6 = "move-node-to-workspace --focus-follows-window 6";
          alt-shift-7 = "move-node-to-workspace --focus-follows-window 7";
          alt-shift-8 = "move-node-to-workspace --focus-follows-window 8";
          alt-shift-9 = "move-node-to-workspace --focus-follows-window 9";
          alt-shift-0 = "move-node-to-workspace --focus-follows-window 10";

          alt-tab = "workspace-back-and-forth";
          alt-shift-tab = "move-workspace-to-monitor --wrap-around next";

          alt-shift-semicolon = "mode service";
          alt-shift-r = "mode resize";
        };

        resize.binding = {
          esc = [
            "reload-config"
            "mode main"
          ];
          enter = [
            "reload-config"
            "mode main"
          ];

          minus = "resize smart -50";
          equal = "resize smart +50";

          h = "resize width -25";
          j = "resize height +25";
          k = "resize height -25";
          l = "resize width +25";
        };

        service.binding = {
          esc = [
            "reload-config"
            "mode main"
          ];
          enter = [
            "reload-config"
            "mode main"
          ];

          r = [
            "flatten-workspace-tree"
            "mode main"
          ];
          f = [
            "layout floating tiling"
            "exec-and-forget ${centerFloatingWindow}"
            "mode main"
          ];
          backspace = [
            "close-all-windows-but-current"
            "mode main"
          ];

          alt-shift-h = [
            "join-with left"
            "mode main"
          ];
          alt-shift-j = [
            "join-with down"
            "mode main"
          ];
          alt-shift-k = [
            "join-with up"
            "mode main"
          ];
          alt-shift-l = [
            "join-with right"
            "mode main"
          ];
        };
      };

      on-window-detected = [
        {
          "if" = {
            app-id = "com.mitchellh.ghostty";
            window-title-regex-substring = "^TridactylEditor$";
          };
          run = [
            "layout floating"
            ''exec-and-forget ${centerFloatingWindow} "$AEROSPACE_WINDOW_ID"''
          ];
        }
        {
          "if".app-id = "com.parallels.desktop.console";
          run = "move-node-to-workspace 10";
        }
      ];
    };
  };
}
