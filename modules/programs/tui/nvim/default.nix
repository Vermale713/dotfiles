{ inputs, ... }:
let
  mkNvim =
    pkgs:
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
      ];
    }).neovim;
in
{
  flake.modules.nixos.nvim = { pkgs, ... }: {
    environment = {
      systemPackages = [ (mkNvim pkgs) ];
      variables = {
        EDITOR = "nvim";
        VISUAL = "nvim";
      };
    };
  };
}
