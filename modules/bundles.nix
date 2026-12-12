{ aspects, ... }: {
  flake.modules.nixos = with aspects; {
    # all systems have these
    base.imports = [
      nix
      users
      cli-base
      hjem

      cli
      tui
      shell
    ];

    # all systems have these
    cli.imports = [
      git
    ];

    # all systems have these
    tui.imports = [
      nvim
      btop
      yazi
    ];

    shell.imports = [
      zsh
      starship
    ];
  };
}
