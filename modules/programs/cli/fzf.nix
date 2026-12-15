{ aspects, ... }:
{
  flake.modules.nixos.fzf =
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
            packages = [ pkgs.fzf ];

            environment.sessionVariables = {
              FZF_DEFAULT_COMMAND = "fd --type f --hidden --exclude .git";
              FZF_DEFAULT_OPTS = lib.concatStringsSep " " [
                "--height 40% --layout=reverse --border"
                "--color=bg:-1,bg+:${h "base01"},fg:${h "base04"},fg+:${h "base05"}"
                "--color=hl:${h "base0D"},hl+:${h "base0D"},info:${h "base03"}"
                "--color=prompt:${h "base0D"},pointer:${h "base0D"},marker:${h "base0B"}"
                "--color=spinner:${h "base03"},header:${h "base03"},border:${h "base02"},gutter:-1"
              ];
            };

            # Install fzf's key bindings after selecting the Emacs keymap.
            zsh.initContent = lib.mkOrder 1050 ''
              source <(${pkgs.fzf}/bin/fzf --zsh)
            '';
          }
        )
      ];
    };
}
