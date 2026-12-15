{ aspects, ... }:
{
  flake.modules.nixos.starship =
    { config, ... }:
    let
      h = config.theme.hex;
    in
    {
      imports = [ aspects.hjem ];

      hjem.extraModules = [
        (
          { lib, pkgs, ... }:
          {
            packages = [ pkgs.starship ];

            xdg.config.files."starship.toml" = {
              generator = (pkgs.formats.toml { }).generate "starship.toml";
              value = {
                scan_timeout = 200;
                add_newline = true;

                palette = "global";
                palettes.global = {
                  accent = h "base0D";
                  err = h "base08";
                  info = h "base0C";
                  dim = h "base03";
                  mod = h "base0F";
                };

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
                  style = "accent";
                };

                character = {
                  success_symbol = "[❯](accent)";
                  error_symbol = "[❯](err)";
                  vimcmd_symbol = "[❮](info)";
                };

                nix_shell = {
                  format = "[$symbol]($style) ";
                  symbol = "🐚";
                  style = "";
                };

                # .envrc in the directory: gear, plus a red mark while it is blocked or denied
                direnv = {
                  disabled = false;
                  format = "[$symbol]($style)[$allowed](err) ";
                  symbol = "󰫧";
                  style = "";
                  allowed_msg = "";
                  not_allowed_msg = "!";
                  denied_msg = "✗";
                };

                git_branch = {
                  symbol = "";
                  style = "fg:accent";
                  format = "on [$symbol$branch]($style) ";
                };

                git_status = {
                  format = "[[(*$conflicted$untracked$modified$staged$renamed$deleted)](mod)($ahead_behind$stashed)]($style)";
                  style = "info";
                  conflicted = "";
                  renamed = "";
                  deleted = "";
                  stashed = "≡";
                };

                git_state = {
                  format = "([$state( $progress_current/$progress_total)]($style)) ";
                  style = "dim";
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
