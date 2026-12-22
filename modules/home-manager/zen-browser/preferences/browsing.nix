{
  programs.zen-browser.profiles.default.settings = {
    # Address bar
    "zen.urlbar.open-on-startup" = false;
    "browser.urlbar.suggest.clipboard" = false;
    "browser.urlbar.suggest.recentsearches" = false;
    "browser.urlbar.suggest.trending" = false;
    "browser.urlbar.suggest.weather" = false;

    # Tab behavior
    "zen.tabs.close-on-back-with-no-history" = false;
    "zen.tabs.close-window-with-empty" = false;
    "zen.tabs.select-recently-used-on-close" = false;
    "browser.tabs.insertAfterCurrent" = true;

    # Only prompt on quit when multiple tabs are open.
    "browser.tabs.warnOnClose" = true;
    "browser.warnOnQuitShortcut" = false;

    "browser.tabs.fadeOutUnloadedTabs" = true;

    # Keep files opened in external apps out of Downloads.
    "browser.download.start_downloads_in_tmp_dir" = true;

    # Glance
    "zen.glance.open-essential-external-links" = false;
  };
}
