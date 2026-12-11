{ aspects, ... }: {
  flake.modules.nixos = with aspects; {
    # all systems have these
    base.imports = [
      nix
      users
      cli-base
      hjem
    ];

    # all systems have these
    tui.imports = [
      nvim
    ];
  };
}
