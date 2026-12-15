{ lib, colors }:
let
  h = name: "#${colors.${name}}";
  base16Names = map (n: "base0${n}") [
    "0"
    "1"
    "2"
    "3"
    "4"
    "5"
    "6"
    "7"
    "8"
    "9"
    "A"
    "B"
    "C"
    "D"
    "E"
    "F"
  ];
in
{
  vim.theme = {
    enable = true;
    name = "base16";
    base16-colors = lib.genAttrs base16Names h;
  };

  vim.highlight = {
    NormalFloat = {
      fg = h "base05";
      bg = h "base10";
    };
    FloatBorder = {
      fg = h "base02";
      bg = h "base10";
    };
    StatusLine = {
      fg = h "base04";
      bg = h "base10";
    };
    StatusLineNC = {
      fg = h "base03";
      bg = h "base10";
    };
    WinSeparator = {
      fg = h "base02";
    };

    DiagnosticUnnecessary = {
      fg = h "base03";
      italic = true;
    };
  };
}
