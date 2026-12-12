{ aspects, ... }:
{
  flake.modules.nixos.git = {
    imports = [ aspects.hjem ];

    programs.git.enable = true;

    hjem.extraModules = [
      {
        xdg.config.files."git/config".text = ''
          [user]
            name = Your Name
            email = you@example.com
          [init]
            defaultBranch = main
          [pull]
            rebase = true
        '';
      }
    ];
  };
}
