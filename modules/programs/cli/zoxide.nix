{ aspects, ... }:
{
  flake.modules.nixos.zoxide = { ... }: {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ lib, pkgs, ... }: {
        packages = [ pkgs.zoxide ];

        zsh.initContent = lib.mkOrder 1100 ''
          eval "$(${pkgs.zoxide}/bin/zoxide init zsh --cmd cd)"
        '';
      })
    ];
  };
}
