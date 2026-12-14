{ pkgs, ... }: {
  packages = with pkgs; [
    nixfmt
    statix
    deadnix
    sops
    age
  ];

  git-hooks.hooks = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;
  };
}
