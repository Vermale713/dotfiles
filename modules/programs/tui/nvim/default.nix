{ inputs, ... }:
let
  mkNvim =
    { pkgs, colors }:
    (inputs.nvf.lib.neovimConfiguration {
      inherit pkgs;
      modules = [
        ./_options.nix
        ./_keymaps.nix
        ./_diagnostics.nix
        ./_languages.nix
        ./_plugins.nix
        ./_plugins-keymaps.nix
        ./_devenv.nix
        (import ./_theme.nix {
          inherit (pkgs) lib;
          inherit colors;
        })
      ];
    }).neovim;
in
{
  flake.modules.nixos.nvim =
    { config, pkgs, ... }:
    {
      environment = {
        systemPackages = [
          (mkNvim {
            inherit pkgs;
            inherit (config.theme) colors;
          })
        ];
        variables = {
          EDITOR = "nvim";
          VISUAL = "nvim";
        };
      };
    };
}
