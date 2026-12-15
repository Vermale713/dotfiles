{ lib, ... }:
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
    {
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
    };
}
