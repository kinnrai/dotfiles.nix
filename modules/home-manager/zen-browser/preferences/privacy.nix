{
  programs.zen-browser.profiles.default.settings = {
    # Tracking protection and site permissions
    "browser.contentblocking.category" = "strict";
    "permissions.default.desktop-notification" = 2;

    # Use the system resolver so Clash can handle DNS when active.
    "network.trr.mode" = 5;

    # Disable DNS prefetching and link prefetching.
    "network.dns.disablePrefetch" = true;
    "network.prefetch-next" = false;
  };
}
