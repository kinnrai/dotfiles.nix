{
  programs.zen-browser.profiles.default.settings = {
    "browser.search.separatePrivateDefault.featureGate" = true;
    "browser.search.separatePrivateDefault.enabled" = true;
    "browser.search.suggest.enabled" = true;
  };

  programs.zen-browser.profiles.default.search = {
    force = true;
    default = "Google Search";
    privateDefault = "DuckDuckGo Search";

    order = [
      # General
      "Google Search"
      "Bing Search"
      "Baidu Search"
      "DuckDuckGo Search"

      # Development
      "GitHub"
      "Nixpkgs"
      "Homebrew"

      # Communities
      "Xiaohongshu"
      "Zhihu"
      "V2EX"
      "NodeSeek"
      "Twitter"

      # Video
      "Bilibili"
      "YouTube"
      "TikTok"
    ];

    engines = import ./engines.nix;
  };
}
