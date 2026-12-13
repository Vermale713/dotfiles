{ aspects, ... }:
{
  flake.modules.nixos.ripgrep = { ... }: {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ pkgs, ... }: {
        packages = [ pkgs.ripgrep ];
      })
    ];
  };
}
