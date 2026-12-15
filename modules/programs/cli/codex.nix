{ aspects, ... }:
{
  flake.modules.nixos.codex =
    { inputs, pkgs, ... }:
    let
      unstablePkgs = import inputs.nixpkgs-unstable {
        inherit (pkgs) system;
      };
    in
    {
      imports = [ aspects.hjem ];

      hjem.extraModules = [
        (_: {
          packages = [ unstablePkgs.codex ];
        })
      ];
    };
}
