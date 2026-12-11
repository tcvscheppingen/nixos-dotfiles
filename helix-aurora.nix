# Helix theme in the colours of norway-wallpaper.jpg, like st, dwm and dmenu.
# Every main syntax group gets its own hue, so keywords, functions, strings,
# types, constants and fields are easy to tell apart.
{
  palette = {
    bg = "#0d1b2e";
    bg1 = "#142640";
    bg2 = "#1b3454";
    bg3 = "#28496c";
    gutter = "#4b6385";
    comment = "#6f84a8";
    fg-dim = "#9aabc9";
    fg = "#cbd6ea";
    white = "#eef3fb";

    teal = "#3daeb1";
    green = "#64fed8";
    mint = "#5fd4a4";
    blue = "#6e9ecd";
    ice = "#8fb8e0";
    violet = "#a47fcb";
    lilac = "#c29be0";
    rose = "#e07a8f";
    pink = "#f094a6";
    gold = "#e6c88e";
  };

  # Syntax
  "comment" = { fg = "comment"; modifiers = [ "italic" ]; };
  "keyword" = "violet";
  "keyword.directive" = "lilac";
  "function" = "blue";
  "function.macro" = "lilac";
  "string" = "mint";
  "string.regexp" = "green";
  "string.special" = "green";
  "constant" = "rose";
  "constant.character.escape" = "green";
  "type" = "gold";
  "constructor" = "gold";
  "variable" = "fg";
  "variable.parameter" = { fg = "fg"; modifiers = [ "italic" ]; };
  "variable.builtin" = { fg = "lilac"; modifiers = [ "italic" ]; };
  "variable.other.member" = "teal";
  "namespace" = "ice";
  "attribute" = "teal";
  "label" = "teal";
  "special" = "green";
  "operator" = "ice";
  "punctuation" = "fg-dim";
  "tag" = "violet";

  "markup.heading" = { fg = "blue"; modifiers = [ "bold" ]; };
  "markup.bold" = { modifiers = [ "bold" ]; };
  "markup.italic" = { modifiers = [ "italic" ]; };
  "markup.strikethrough" = { modifiers = [ "crossed_out" ]; };
  "markup.link.url" = { fg = "teal"; underline.style = "line"; };
  "markup.link.text" = "ice";
  "markup.list" = "violet";
  "markup.quote" = { fg = "comment"; modifiers = [ "italic" ]; };
  "markup.raw" = "mint";

  "diff.plus" = "mint";
  "diff.minus" = "rose";
  "diff.delta" = "gold";

  # Editor
  "ui.background" = { bg = "bg"; };
  "ui.text" = "fg";
  "ui.text.focus" = { fg = "white"; modifiers = [ "bold" ]; };
  "ui.cursor" = { fg = "bg"; bg = "ice"; };
  "ui.cursor.primary" = { fg = "bg"; bg = "green"; };
  "ui.cursor.match" = { bg = "bg3"; modifiers = [ "bold" ]; };
  "ui.cursorline.primary" = { bg = "bg1"; };
  "ui.selection" = { bg = "bg2"; };
  "ui.selection.primary" = { bg = "bg3"; };
  "ui.linenr" = "gutter";
  "ui.linenr.selected" = "fg";
  "ui.statusline" = { fg = "fg"; bg = "bg2"; };
  "ui.statusline.inactive" = { fg = "comment"; bg = "bg1"; };
  "ui.statusline.normal" = { fg = "bg"; bg = "teal"; modifiers = [ "bold" ]; };
  "ui.statusline.insert" = { fg = "bg"; bg = "green"; modifiers = [ "bold" ]; };
  "ui.statusline.select" = { fg = "bg"; bg = "violet"; modifiers = [ "bold" ]; };
  "ui.popup" = { bg = "bg1"; };
  "ui.window" = "bg2";
  "ui.help" = { fg = "fg"; bg = "bg1"; };
  "ui.menu" = { fg = "fg"; bg = "bg1"; };
  "ui.menu.selected" = { fg = "bg"; bg = "teal"; };
  "ui.virtual.whitespace" = "bg3";
  "ui.virtual.indent-guide" = "bg2";
  "ui.virtual.ruler" = { bg = "bg1"; };
  "ui.virtual.inlay-hint" = "gutter";
  "ui.virtual.jump-label" = { fg = "green"; modifiers = [ "bold" ]; };

  "error" = "pink";
  "warning" = "gold";
  "info" = "blue";
  "hint" = "teal";
  "diagnostic.error" = { underline = { color = "pink"; style = "curl"; }; };
  "diagnostic.warning" = { underline = { color = "gold"; style = "curl"; }; };
  "diagnostic.info" = { underline = { color = "blue"; style = "curl"; }; };
  "diagnostic.hint" = { underline = { color = "teal"; style = "curl"; }; };
}
