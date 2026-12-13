{ aspects, ... }:
{
  flake.modules.nixos.just = { ... }: {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ lib, pkgs, ... }: {
        packages = [ pkgs.just ];

        zsh.initContent = lib.mkOrder 1000 ''
          source <(${pkgs.just}/bin/just --completions zsh)
        '';
      })
    ];
  };
}
