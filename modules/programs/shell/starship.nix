{ aspects, ... }:
{
  flake.modules.nixos.starship = {
    imports = [ aspects.hjem ];

    programs.starship.enable = true;

    hjem.extraModules = [
      {
        xdg.config.files."starship.toml".text = ''
          scan_timeout = 200
        '';
      }
    ];
  };
}
