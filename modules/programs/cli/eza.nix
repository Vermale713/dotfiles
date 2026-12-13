{ aspects, ... }:
{
  flake.modules.nixos.eza = { ... }: {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ pkgs, ... }: {
        packages = [ pkgs.eza ];

        zsh.shellAliases = {
          ls = "eza --icons";
          ll = "eza -lah --icons";
          la = "eza -a --icons";
          tree = "eza --tree --icons";
        };
      })
    ];
  };
}
