{ aspects, ... }:
{
  flake.modules.nixos.zsh =
    {
      config,
      pkgs,
      vars,
      ...
    }:
    let
      h = config.theme.hex; # theme
    in
    {
      imports = [ aspects.hjem ];

      programs.zsh.enable = true;
      users.users.${vars.username}.shell = pkgs.zsh;

      # Zsh completions of system packages (systemd, ...)
      environment.pathsToLink = [ "/share/zsh" ];

      hjem.extraModules = [
        (
          {
            config,
            lib,
            pkgs,
            ...
          }:
          let
            cfg = config.zsh;
            historyFile = "${config.directory}/.zsh_history";
          in
          {
            options.zsh = {
              shellAliases = lib.mkOption {
                type = lib.types.attrsOf lib.types.str;
                default = { };
              };
              initContent = lib.mkOption {
                type = lib.types.lines;
                default = "";
              };
            };

            config = {
              packages = with pkgs; [
                nix-zsh-completions
              ];

              environment.sessionVariables = {
                COLORTERM = "truecolor";
                MANPAGER = "bat -l man -p";
              };

              files.".zshenv".text = ''
                # Environment variables (hjem environment.sessionVariables)
                if [[ -z "''${__HJEM_SESS_VARS_SOURCED-}" ]]; then
                  export __HJEM_SESS_VARS_SOURCED=1
                  . ${config.environment.loadEnv}
                fi
              '';

              files.".zshrc".text = cfg.initContent;

              zsh.shellAliases = {
                # Change default
                vim = "nvim";
                vi = "nvim";
                mkdir = "mkdir -p";
                nix-shell = "nix-shell --command zsh";
                diff = "diff --color=auto";
                df = "df -h";

                # Shortcuts
                open = "${pkgs.xdg-utils}/bin/xdg-open";
                ".." = "cd ..";

                # git
                ga = "git add";
                gc = "git commit";
                gp = "git push";
                gpl = "git pull";
                gs = "git status --short";
                gsl = "git status";
                gd = "git diff";
                gco = "git checkout";
                gcb = "git checkout -b";
                gbr = "git branch";
                grs = "git reset HEAD~1";
                grh = "git reset --hard HEAD~1";
                gaa = "git add .";
                gcm = "git commit -m";

                # Original binaries
                ols = "/run/current-system/sw/bin/ls";
                ocd = "builtin cd";

                # Typo
                clera = "clear";
                celar = "clear";
                claer = "clear";
                sl = "ls";
              };

              zsh.initContent = lib.mkMerge [
                (lib.mkOrder 100 ''
                  typeset -U path cdpath fpath manpath
                  for profile in ''${(z)NIX_PROFILES}; do
                    fpath+=($profile/share/zsh/site-functions $profile/share/zsh/$ZSH_VERSION/functions $profile/share/zsh/vendor-completions)
                  done

                  HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"
                '')

                (lib.mkOrder 550 ''
                  function zvm_config() {
                    ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BEAM
                    ZVM_NORMAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK
                    ZVM_VISUAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK

                    ZVM_VI_HIGHLIGHT_BACKGROUND=none
                    ZVM_VI_HIGHLIGHT_FOREGROUND=none
                    ZVM_VI_HIGHLIGHT_EXTRASTYLE=none
                  }
                '')

                (lib.mkOrder 570 ''
                  source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
                  ZSH_AUTOSUGGEST_STRATEGY=(history)
                  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=${h "base03"}" # theme

                  source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
                '')

                (lib.mkOrder 600 ''
                  HISTSIZE="10000"
                  SAVEHIST="10000"

                  HISTFILE="${historyFile}"
                  mkdir -p "$(dirname "$HISTFILE")"

                  setopt NOBEEP AUTOCD NUMERIC_GLOB_SORT HIST_FCNTL_LOCK APPEND_HISTORY \
                    HIST_EXPIRE_DUPS_FIRST HIST_FIND_NO_DUPS HIST_IGNORE_DUPS HIST_IGNORE_SPACE \
                    SHARE_HISTORY NO_EXTENDED_HISTORY NO_HIST_IGNORE_ALL_DUPS NO_HIST_SAVE_NO_DUPS
                '')

                ''
                  # Suffix aliases
                  alias -s {nix,md,txt,yml,yaml,go}=nvim
                  alias -s {png,jpg,jpeg,gif,pdf}=xdg-open

                  # Global aliases
                  alias -g G="| rg"
                  alias -g L="| less"
                  alias -g V="| nvim"
                  alias -g H="| head"
                  alias -g T="| tail"
                  alias -g JQ="| jq"
                  alias -g NE="2>/dev/null"
                  alias -g ND=">/dev/null"
                  alias -g NUL=">/dev/null 2>&1"

                  autoload zmv # Mv for multiple files

                  zstyle ':completion:*' menu select
                  zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

                  zvm_after_init() {
                    bindkey '^[[1;5C' forward-word
                    bindkey '^[[1;5D' backward-word
                    bindkey '^[[A' history-substring-search-up
                    bindkey '^[[B' history-substring-search-down
                  }
                ''

                (lib.mkOrder 1200 (
                  lib.concatStringsSep "\n" (
                    lib.mapAttrsToList (k: v: "alias -- ${k}=${lib.escapeShellArg v}") cfg.shellAliases
                  )
                ))

                (lib.mkOrder 1300 ''
                  source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
                  ZSH_HIGHLIGHT_HIGHLIGHTERS=(main)

                  # theme
                  ZSH_HIGHLIGHT_STYLES[default]="fg=${h "base05"}"
                  ZSH_HIGHLIGHT_STYLES[command]="fg=${h "base0B"}"
                  ZSH_HIGHLIGHT_STYLES[builtin]="fg=${h "base0B"}"
                  ZSH_HIGHLIGHT_STYLES[alias]="fg=${h "base0B"}"
                  ZSH_HIGHLIGHT_STYLES[function]="fg=${h "base0B"}"
                  ZSH_HIGHLIGHT_STYLES[precommand]="fg=${h "base0B"},italic"
                  ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${h "base0E"}"
                  ZSH_HIGHLIGHT_STYLES[path]="fg=${h "base05"},underline"
                  ZSH_HIGHLIGHT_STYLES[globbing]="fg=${h "base09"}"
                  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${h "base0A"}"
                  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${h "base0A"}"
                  ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]="fg=${h "base0A"}"
                  ZSH_HIGHLIGHT_STYLES[commandseparator]="fg=${h "base04"}"
                  ZSH_HIGHLIGHT_STYLES[redirection]="fg=${h "base04"}"
                  ZSH_HIGHLIGHT_STYLES[comment]="fg=${h "base03"}"
                  ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${h "base08"}"

                  source ${pkgs.zsh-history-substring-search}/share/zsh-history-substring-search/zsh-history-substring-search.zsh
                  bindkey "^[[A" history-substring-search-up
                  bindkey "^[[B" history-substring-search-down
                '')

                (lib.mkOrder 1400 ''
                  # Keep WezTerm's working directory in sync with the shell
                  function __wezterm_osc7() {
                    if hash wezterm 2>/dev/null; then
                      wezterm set-working-directory 2>/dev/null && return
                    fi

                    printf "\033]7;file://%s%s\033\\" "''${HOSTNAME}" "''${PWD}"
                  }

                  precmd_functions+=(__wezterm_osc7)
                '')
              ];
            };
          }
        )
      ];
    };
}
