{
  inputs,
  config,
  lib,
  ...
}:
{
  imports = [ inputs.flake-parts.flakeModules.modules ];

  systems = [ "x86_64-linux" ];

  # Deduplicated shorthand for config.flake.modules.nixos
  _module.args.aspects = lib.mapAttrs (name: module: {
    key = "dotfiles#aspects.${name}";
    imports = [ module ];
  }) config.flake.modules.nixos;
}
