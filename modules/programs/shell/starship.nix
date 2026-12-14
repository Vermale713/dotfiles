{ aspects, ... }:
{
  flake.modules.nixos.starship = { ... }: {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      (
        { lib, pkgs, ... }:
        let
          accent = "blue";
        in
        {
          packages = [ pkgs.starship ];

          xdg.config.files."starship.toml" = {
            generator = (pkgs.formats.toml { }).generate "starship.toml";
            value = {
              scan_timeout = 200;
              add_newline = true;

              format = lib.concatStrings [
                "$nix_shell"
                "$direnv"
                "$hostname"
                "$directory"
                "$git_branch"
                "$git_state"
                "$git_status"
                "$character"
              ];

              directory = {
                style = accent;
              };

              character = {
                success_symbol = "[❯](${accent})";
                error_symbol = "[❯](red)";
                vimcmd_symbol = "[❮](cyan)";
              };

              nix_shell = {
                format = "[$symbol]($style) ";
                symbol = "🐚";
                style = "";
              };

              # .envrc in the directory: gear, plus a red mark while it is blocked or denied
              direnv = {
                disabled = false;
                format = "[$symbol]($style)[$allowed](red) ";
                symbol = "󰫧";
                style = "";
                allowed_msg = "";
                not_allowed_msg = "!";
                denied_msg = "✗";
              };

              git_branch = {
                symbol = "";
                style = "fg:${accent}";
                format = "on [$symbol$branch]($style) ";
              };

              git_status = {
                format = "[[(*$conflicted$untracked$modified$staged$renamed$deleted)](218)($ahead_behind$stashed)]($style)";
                style = "cyan";
                conflicted = "";
                renamed = "";
                deleted = "";
                stashed = "≡";
              };

              git_state = {
                format = "([$state( $progress_current/$progress_total)]($style)) ";
                style = "bright-black";
              };
            };
          };

          zsh.initContent = lib.mkOrder 1150 ''
            if [[ $TERM != "dumb" ]]; then
              eval "$(${pkgs.starship}/bin/starship init zsh)"
            fi
          '';
        }
      )
    ];
  };
}
