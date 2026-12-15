{ aspects, ... }: {
  flake.modules.nixos = with aspects; {
    # all systems have these
    base.imports = [
      nix
      users
      ssh
      ssh
      secrets
      cli-base
      hjem
      theme

      cli
      tui
      shell
    ];

    # all systems have these
    cli.imports = [
      bat
      eza
      fzf
      git
      just
      ripgrep
      zoxide
    ];

    # all systems have these
    tui.imports = [
      nvim
      btop
      yazi
    ];

    # all system have these
    shell.imports = [
      zsh
      starship
    ];

    dev.imports = [
      devenv
    ];
  };
}
