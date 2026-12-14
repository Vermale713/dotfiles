{ aspects, ... }:
{
  flake.modules.nixos.git = { vars, ... }: {
    imports = [ aspects.hjem ];

    programs.git.enable = true;

    hjem.extraModules = [
      {
        xdg.config.files."git/config".text = ''
          [user]
            name = ${vars.git.name}
            email = ${vars.git.email}
          [init]
            defaultBranch = main
          [pull]
            rebase = true
          [gpg]
            format = ssh
          [user]
            signingkey = ~/.ssh/signing
          [commit]
            gpgsign = true
        '';
        xdg.config.files."git/ignore".text = ''
          devenv / direnv
          .devenv/
          .direnv/
          .devenv.flake.nix
          devenv.local.nix
          devenv.local.yaml
          .pre-commit-config.yaml
        '';
      }
    ];
  };
}
