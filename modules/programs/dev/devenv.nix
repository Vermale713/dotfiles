{ aspects, ... }: {
  flake.modules.nixos.devenv = {
    imports = [
      aspects.hjem
      aspects.zsh
    ];

    hjem.extraModules = [
      (
        {
          pkgs,
          lib,
          ...
        }:
        {
          packages = [ pkgs.devenv ];

          zsh.initContent = lib.mkOrder 1250 ''
            eval "$(devenv hook zsh)"
          '';
        }
      )
    ];

    nix.settings.trusted-users = [
      "root"
      "@wheel"
    ];
  };
}
