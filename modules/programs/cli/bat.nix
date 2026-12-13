# modules/programs/cli/bat.nix
{ aspects, ... }:
{
  flake.modules.nixos.bat = { ... }: {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ pkgs, ... }: {
        packages = [ pkgs.bat ];

        xdg.config.files."bat/config".text = ''
          --theme=base16
          --style=plain
          --paging=never
        '';

        zsh.shellAliases = {
          cat = "bat";
          ocat = "/run/current-system/sw/bin/cat";
        };
      })
    ];
  };
}
