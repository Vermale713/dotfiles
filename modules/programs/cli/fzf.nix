{ aspects, ... }:
{
  flake.modules.nixos.fzf = { ... }: {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ lib, pkgs, ... }: {
        packages = [ pkgs.fzf ];

        environment.sessionVariables = {
          FZF_DEFAULT_COMMAND = "fd --type f --hidden --exclude .git";
          FZF_DEFAULT_OPTS = "--height 40% --layout=reverse --border";
        };

        # zsh-vi-mode resets keybindings on init, so register fzf's
        # bindings (Ctrl-T, Ctrl-R, Alt-C) to run after it
        zsh.initContent = lib.mkOrder 1050 ''
          zvm_after_init_commands+=('source <(${pkgs.fzf}/bin/fzf --zsh)')
        '';
      })
    ];
  };
}
