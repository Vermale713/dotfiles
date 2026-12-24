{ inputs, ... }:
let
  mkNvim =
    { pkgs, colors }:
    (inputs.nvf.lib.neovimConfiguration {
      inherit pkgs;
      modules = [
        { vim.package = inputs.neovim-nightly.packages.${pkgs.stdenv.hostPlatform.system}.neovim; }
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
          pkgs.inotify-tools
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
