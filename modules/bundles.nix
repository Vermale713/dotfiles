{ aspects, ... }: {
  flake.modules.nixos = with aspects; {
    base.imports = [
      nix
      users
    ];
  };
}
