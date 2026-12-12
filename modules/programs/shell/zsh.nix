{ aspects, ... }:
{
  flake.modules.nixos.zsh = { pkgs, vars, ... }: {
    imports = [ aspects.hjem ];

    programs.zsh.enable = true;
    users.users.${vars.username}.shell = pkgs.zsh;

    hjem.extraModules = [
      {
        files.".zshrc".text = ''
          HISTSIZE=10000
          SAVEHIST=10000
          alias ll='ls -lah'
          alias ..='cd ..'
        '';
      }
    ];
  };
}
