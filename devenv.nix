{ pkgs, ... }:
{
  packages = with pkgs; [
    nixfmt
    statix
    deadnix
    sops
    age
  ];

  env.NVIM_DEVENV = builtins.toJSON {
    formatters.nix = [ "nixfmt" ];
  };

  git-hooks.hooks = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;
  };
}
