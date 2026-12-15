{ aspects, lib, ... }:
let
  dir = ./_palettes;

  palettes =
    lib.mapAttrs'
      (file: _: {
        name = lib.removeSuffix ".nix" file;
        value = import (dir + "/${file}");
      })
      (
        lib.filterAttrs (file: type: type == "regular" && lib.hasSuffix ".nix" file) (builtins.readDir dir)
      );

  # the global theme
  default = "minimal";
in
{
  flake.modules.nixos.theme =
    { config, ... }:
    let
      h = config.theme.hex;
    in
    {
      imports = [ aspects.hjem ];

      options.theme = {
        name = lib.mkOption {
          type = lib.types.enum (builtins.attrNames palettes);
          inherit default;
          description = "Active palette, one of the files in _palettes/.";
        };
        colors = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = palettes.${config.theme.name};
          description = "Active palette as hex strings without the leading #.";
        };
        hex = lib.mkOption {
          type = lib.types.functionTo lib.types.str;
          readOnly = true;
          description = "Colour as #rrggbb.";
          default = name: "#${config.theme.colors.${name}}";
        };
        rgb = lib.mkOption {
          type = lib.types.functionTo lib.types.str;
          readOnly = true;
          description = "Colour as r;g;b for ANSI truecolor escape codes.";
          default =
            name:
            let
              hex = config.theme.colors.${name};
              part = i: toString (lib.fromHexString (builtins.substring i 2 hex));
            in
            "${part 0};${part 2};${part 4}";
        };
      };

      config.hjem.extraModules = [
        (
          { pkgs, ... }:
          {
            xdg.config.files."theme/wezterm.lua" = {
              type = "copy";
              source = pkgs.writeText "wezterm.lua" ''
                return {
                  foreground = "${h "base05"}",
                  background = "${h "base00"}",
                  cursor_bg = "${h "base05"}",
                  cursor_border = "${h "base05"}",
                  cursor_fg = "${h "base00"}",
                  selection_bg = "${h "base02"}",
                  selection_fg = "${h "base05"}",
                  scrollbar_thumb = "${h "base03"}",
                  split = "${h "base02"}",

                  ansi = {
                    "${h "base00"}",
                    "${h "base08"}",
                    "${h "base0B"}",
                    "${h "base0A"}",
                    "${h "base0D"}",
                    "${h "base0E"}",
                    "${h "base0C"}",
                    "${h "base05"}",
                  },
                  brights = {
                    "${h "base03"}",
                    "${h "base12"}",
                    "${h "base14"}",
                    "${h "base13"}",
                    "${h "base16"}",
                    "${h "base17"}",
                    "${h "base15"}",
                    "${h "base07"}",
                  },

                  tab_bar = {
                    background = "${h "base10"}",
                    active_tab = {
                      bg_color = "${h "base02"}",
                      fg_color = "${h "base05"}",
                      intensity = "Bold",
                    },
                    inactive_tab = {
                      bg_color = "${h "base01"}",
                      fg_color = "${h "base04"}",
                    },
                    inactive_tab_hover = {
                      bg_color = "${h "base02"}",
                      fg_color = "${h "base05"}",
                      italic = true,
                    },
                    new_tab = {
                      bg_color = "${h "base01"}",
                      fg_color = "${h "base04"}",
                    },
                    new_tab_hover = {
                      bg_color = "${h "base02"}",
                      fg_color = "${h "base05"}",
                    },
                  },
                }
              '';
            };
          }
        )
      ];
    };
}
