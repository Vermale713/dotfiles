{ aspects, ... }:
{
  flake.modules.nixos.eza =
    { config, ... }:
    let
      c = name: "38;2;${config.theme.rgb name}";
    in
    {
      imports = [ aspects.hjem ];

      hjem.extraModules = [
        (
          { pkgs, ... }:
          {
            packages = [ pkgs.eza ];

            environment.sessionVariables.EZA_COLORS = builtins.concatStringsSep ":" [
              "di=${c "base0D"}" # directories
              "ln=${c "base0C"}" # symlinks
              "ex=${c "base0B"}" # executables
              "da=${c "base03"}" # dates
              "sn=${c "base04"}" # size numbers
              "sb=${c "base03"}" # size units
              "uu=${c "base04"}" # user
              "gu=${c "base04"}" # group
              "ur=${c "base0A"}" # permissions: read
              "uw=${c "base08"}" # permissions: write
              "ux=${c "base0B"}" # permissions: execute
              "ga=${c "base0B"}" # git added
              "gm=${c "base0A"}" # git modified
              "gd=${c "base08"}" # git deleted
              "xx=${c "base03"}" # punctuation
            ];

            zsh.shellAliases = {
              ls = "eza --icons";
              ll = "eza -lah --icons";
              la = "eza -a --icons";
              tree = "eza --tree --icons";
            };
          }
        )
      ];
    };
}
