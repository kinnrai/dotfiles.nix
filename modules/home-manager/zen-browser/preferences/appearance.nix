let
  monospace = "Maple Mono NF CN";
in
{
  programs.zen-browser.profiles.default.settings = {
    "zen.theme.acrylic-sidebar" = true;

    # Briefly show the sidebar when switching tabs in compact mode.
    "zen.view.compact.toolbar-flash-popup" = true;
    "zen.view.compact.toolbar-flash-popup.duration" = 500;

    # Sans-serif
    "font.name.sans-serif.x-western" = "Inter";
    "font.name.sans-serif.zh-CN" = "Noto Sans CJK SC";

    # Serif
    "font.name.serif.x-western" = "Source Serif 4";
    "font.name.serif.zh-CN" = "Noto Serif CJK SC";

    # Monospace
    "font.name.monospace.x-western" = monospace;
    "font.name.monospace.zh-CN" = monospace;

    # Reader View
    "reader.font_type" = "serif";
  };
}
