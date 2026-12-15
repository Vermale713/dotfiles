{ aspects, ... }:
{
  flake.modules.nixos.claude-code =
    {
      inputs,
      lib,
      pkgs,
      ...
    }:
    let
      unstablePkgs = import inputs.nixpkgs-unstable {
        inherit (pkgs) system;
        config.allowUnfreePredicate = pkg: lib.getName pkg == "claude-code";
      };
    in
    {
      imports = [ aspects.hjem ];

      hjem.extraModules = [
        (_: {
          packages = [ unstablePkgs.claude-code ];
        })
      ];
    };
}
