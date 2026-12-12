{ aspects, ... }:
{
  flake.modules.nixos.btop = {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ pkgs, ... }: {
        packages = [ pkgs.btop ];

        xdg.config.files."btop/btop.conf".text = ''
          vim_keys = True
        '';
      })
    ];
  };
}
