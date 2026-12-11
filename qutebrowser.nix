# qutebrowser in the aurora colours, with the same site theme as Brave.
# ,a turns the site theme off and on. Run :adblock-update once after the first
# rebuild, and now and then to refresh the block lists.
{ pkgs, ... }:

let
  bg = "#0d1b2e";
  bg1 = "#142640";
  bg2 = "#1b3454";
  bg3 = "#28496c";
  fg = "#cbd6ea";
  fg-dim = "#9aabc9";
  teal = "#3daeb1";
  green = "#64fed8";
  mint = "#5fd4a4";
  violet = "#a47fcb";
  rose = "#e07a8f";
  gold = "#e6c88e";

  # qutebrowser adds stylesheets as part of the page, where the site's own
  # !important rules win. Nesting the theme in this selector lifts it above
  # them. @namespace has to stay outside, at the top.
  namespace = "@namespace svg url(http://www.w3.org/2000/svg);";
  siteTheme = pkgs.writeText "aurora-qutebrowser.css" ''
    ${namespace}
    html:not(#_):not(#_) {
    ${builtins.replaceStrings [ ":root {" "html, body {" namespace ] [ "& {" "&, body {" "" ]
        (builtins.readFile ./brave/sites/base.css + builtins.readFile ./brave/sites/colours.css)}
    }
  '';

  ddg = "https://noai.duckduckgo.com/";
in
{
  programs.qutebrowser = {
    enable = true;

    searchEngines.DEFAULT = "${ddg}?q={}";

    keyBindings.normal.",a" = ''config-cycle content.user_stylesheets ${siteTheme} ""'';

    # A dict option, which settings would split into tabs.padding.top etc.
    extraConfig = ''
      c.tabs.padding = {"top": 4, "bottom": 4, "left": 8, "right": 8}
    '';

    settings = {
      url.start_pages = [ ddg ];
      url.default_page = ddg;

      # A plain path, not a list: ,a cycles between exactly this value and ""
      content.user_stylesheets = "${siteTheme}";

      # Brave's adblock engine with these lists, plus the default host lists
      content.blocking.method = "both";
      content.blocking.adblock.lists = [
        "https://easylist.to/easylist/easylist.txt"
        "https://easylist.to/easylist/easyprivacy.txt"
        "https://ublockorigin.github.io/uAssets/filters/filters.txt"
        "https://ublockorigin.github.io/uAssets/filters/privacy.txt"
        "https://ublockorigin.github.io/uAssets/filters/badware.txt"
      ];

      fonts.default_family = "JetBrainsMono Nerd Font";
      fonts.default_size = "10pt";
      hints.radius = 0;
      tabs.indicator.width = 0;

      colors = {
        webpage.bg = bg;
        webpage.preferred_color_scheme = "dark";

        tabs = {
          bar.bg = bg;
          odd = { fg = fg-dim; bg = bg; };
          even = { fg = fg-dim; bg = bg; };
          selected.odd = { fg = bg; bg = teal; };
          selected.even = { fg = bg; bg = teal; };
          pinned.odd = { fg = fg-dim; bg = bg1; };
          pinned.even = { fg = fg-dim; bg = bg1; };
          pinned.selected.odd = { fg = bg; bg = teal; };
          pinned.selected.even = { fg = bg; bg = teal; };
        };

        statusbar = {
          normal = { fg = fg; bg = bg; };
          insert = { fg = bg; bg = green; };
          passthrough = { fg = bg; bg = violet; };
          private = { fg = fg; bg = bg2; };
          command = { fg = fg; bg = bg1; };
          caret = { fg = bg; bg = violet; };
          progress.bg = teal;
          url = {
            fg = fg;
            hover.fg = teal;
            success.http.fg = fg;
            success.https.fg = mint;
            warn.fg = gold;
            error.fg = rose;
          };
        };

        completion = {
          fg = fg;
          odd.bg = bg1;
          even.bg = bg1;
          match.fg = teal;
          category = { fg = teal; bg = bg; border.top = bg; border.bottom = bg; };
          item.selected = { fg = bg; bg = teal; border.top = teal; border.bottom = teal; match.fg = bg; };
          scrollbar = { fg = bg3; bg = bg1; };
        };

        hints = { fg = bg; bg = gold; match.fg = rose; };
        keyhint = { fg = fg; bg = bg1; suffix.fg = teal; };
        prompts = { fg = fg; bg = bg1; border = "1px solid ${bg3}"; selected = { fg = bg; bg = teal; }; };
        contextmenu = {
          menu = { fg = fg; bg = bg1; };
          selected = { fg = bg; bg = teal; };
          disabled = { fg = fg-dim; bg = bg1; };
        };
        downloads = {
          bar.bg = bg;
          start = { fg = bg; bg = teal; };
          stop = { fg = bg; bg = mint; };
          error = { fg = bg; bg = rose; };
        };
        messages = {
          info = { fg = fg; bg = bg1; border = bg1; };
          warning = { fg = bg; bg = gold; border = gold; };
          error = { fg = bg; bg = rose; border = rose; };
        };
      };
    };
  };
}
