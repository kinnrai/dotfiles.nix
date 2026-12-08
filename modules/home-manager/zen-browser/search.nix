{
  programs.zen-browser.profiles.default.settings = {
    "browser.search.separatePrivateDefault.featureGate" = true;
    "browser.search.separatePrivateDefault.enabled" = true;
    "browser.search.suggest.enabled" = true;
    "browser.search.suggest.enabled.private" = false;
    "browser.urlbar.suggest.searches" = true;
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

    engines = {
      # Zen identifies built-in engines by ID, regardless of the UI language.
      baidu.metaData.hidden = true;
      bing.metaData.hidden = true;
      ddg.metaData.hidden = true;
      google.metaData.hidden = true;
      perplexity.metaData.hidden = true;
      wikipedia-zh-CN.metaData.hidden = true;

      "Baidu Search" = {
        definedAliases = [ "@baidu" ];
        metaData.alias = "@bd";
        description = "Search the web with Baidu";
        icon = "https://www.baidu.com/favicon.ico";
        urls = [
          { template = "https://www.baidu.com/s?wd={searchTerms}"; }
          {
            type = "application/x-suggestions+json";
            template = "https://suggestion.baidu.com/su?action=opensearch&ie=utf-8&oe=utf-8&wd={searchTerms}";
          }
        ];
      };

      "Bilibili" = {
        definedAliases = [ "@bilibili" ];
        metaData.alias = "@bi";
        description = "Search Bilibili";
        icon = "https://www.bilibili.com/favicon.ico";
        urls = [ { template = "https://search.bilibili.com/all?keyword={searchTerms}"; } ];
      };

      "Bing Search" = {
        definedAliases = [ "@bing" ];
        metaData.alias = "@b";
        description = "Search the web with Bing";
        icon = "https://www.bing.com/favicon.ico";
        urls = [
          { template = "https://www.bing.com/search?q={searchTerms}"; }
          {
            type = "application/x-suggestions+json";
            template = "https://www.bing.com/osjson.aspx?query={searchTerms}";
          }
        ];
      };

      "DuckDuckGo Search" = {
        definedAliases = [ "@duckduckgo" ];
        metaData.alias = "@d";
        description = "Search the web with DuckDuckGo";
        icon = "https://duckduckgo.com/favicon.ico";
        urls = [
          { template = "https://duckduckgo.com/?q={searchTerms}"; }
          {
            type = "application/x-suggestions+json";
            template = "https://duckduckgo.com/ac/?q={searchTerms}&type=list";
          }
        ];
      };

      "GitHub" = {
        definedAliases = [ "@github" ];
        metaData.alias = "@gh";
        description = "Search GitHub";
        icon = "https://github.com/favicon.ico";
        urls = [ { template = "https://github.com/search?q={searchTerms}"; } ];
      };

      "Google Search" = {
        definedAliases = [ "@google" ];
        metaData.alias = "@g";
        description = "Search the web with Google";
        icon = "https://www.google.com/favicon.ico";
        urls = [
          { template = "https://www.google.com/search?q={searchTerms}"; }
          {
            type = "application/x-suggestions+json";
            template = "https://suggestqueries.google.com/complete/search?client=firefox&q={searchTerms}";
          }
        ];
      };

      "Homebrew" = {
        definedAliases = [ "@homebrew" ];
        metaData.alias = "@brew";
        description = "Search Homebrew formulae and casks";
        icon = "https://brew.sh/assets/img/favicon.ico";
        urls = [ { template = "https://formulae.brew.sh/?search={searchTerms}"; } ];
      };

      "Nixpkgs" = {
        definedAliases = [ "@nixpkgs" ];
        metaData.alias = "@np";
        description = "Search packages in Nixpkgs";
        icon = "https://search.nixos.org/images/nixos-logomark-default-gradient-none.svg";
        urls = [ { template = "https://search.nixos.org/packages?query={searchTerms}"; } ];
      };

      "NodeSeek" = {
        definedAliases = [ "@nodeseek" ];
        metaData.alias = "@ns";
        description = "Search NodeSeek";
        icon = "https://www.nodeseek.com/static/image/favicon/favicon-32x32.png";
        urls = [ { template = "https://www.nodeseek.com/search?q={searchTerms}"; } ];
      };

      "TikTok" = {
        definedAliases = [ "@tiktok" ];
        metaData.alias = "@tt";
        description = "Search TikTok";
        icon = "https://www.tiktok.com/favicon.ico";
        urls = [ { template = "https://www.tiktok.com/search?q={searchTerms}"; } ];
      };

      "Twitter" = {
        definedAliases = [ "@twitter" ];
        metaData.alias = "@x";
        description = "Search X (Twitter)";
        icon = "https://x.com/favicon.ico";
        urls = [ { template = "https://x.com/search?q={searchTerms}"; } ];
      };

      "V2EX" = {
        definedAliases = [ "@v2ex" ];
        metaData.alias = "@v2";
        description = "Search V2EX via SOV2EX";
        icon = "https://www.v2ex.com/favicon.ico";
        urls = [ { template = "https://www.sov2ex.com/?q={searchTerms}"; } ];
      };

      "Xiaohongshu" = {
        definedAliases = [ "@xiaohongshu" ];
        metaData.alias = "@xhs";
        description = "Search Xiaohongshu";
        icon = "https://www.xiaohongshu.com/favicon.ico";
        urls = [ { template = "https://www.xiaohongshu.com/search_result?keyword={searchTerms}"; } ];
      };

      "YouTube" = {
        definedAliases = [ "@youtube" ];
        metaData.alias = "@yt";
        description = "Search YouTube";
        icon = "https://www.youtube.com/favicon.ico";
        urls = [
          { template = "https://www.youtube.com/results?search_query={searchTerms}"; }
          {
            type = "application/x-suggestions+json";
            template = "https://suggestqueries.google.com/complete/search?client=firefox&ds=yt&q={searchTerms}";
          }
        ];
      };

      "Zhihu" = {
        definedAliases = [ "@zhihu" ];
        metaData.alias = "@zh";
        description = "Search Zhihu";
        icon = "https://www.zhihu.com/favicon.ico";
        urls = [ { template = "https://www.zhihu.com/search?type=content&q={searchTerms}"; } ];
      };
    };
  };
}
