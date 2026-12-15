{ aspects, ... }:
{
  flake.modules.nixos.git =
    { config, vars, ... }:
    let
      h = config.theme.hex;
    in
    {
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

            [color "status"]
              added = "${h "base0B"}"
              changed = "${h "base0A"}"
              untracked = "${h "base08"}"
              branch = "${h "base0D"}"
            [color "diff"]
              meta = "${h "base03"}"
              frag = "${h "base0E"}"
              old = "${h "base08"}"
              new = "${h "base0B"}"
              commit = "${h "base0A"}"
            [color "branch"]
              current = "${h "base0D"}"
              local = "${h "base05"}"
              remote = "${h "base0C"}"
            [color "decorate"]
              HEAD = "${h "base0D"}"
              branch = "${h "base0B"}"
              remoteBranch = "${h "base0C"}"
              tag = "${h "base0A"}"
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
