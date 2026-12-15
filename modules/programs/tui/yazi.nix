{ aspects, ... }:
{
  flake.modules.nixos.yazi =
    { config, ... }:
    let
      h = config.theme.hex;
    in
    {
      imports = [ aspects.hjem ];

      hjem.extraModules = [
        (
          { pkgs, ... }:
          {
            packages = with pkgs; [
              yazi
              _7zz
              poppler-utils
              ffmpeg-headless
              resvg
            ];

            xdg.config.files."yazi/theme.toml" = {
              generator = (pkgs.formats.toml { }).generate "theme.toml";
              value = {
                mgr = {
                  cwd.fg = h "base0D";
                  hovered = {
                    fg = h "base05";
                    bg = h "base02";
                  };
                  preview_hovered.bg = h "base01";
                  find_keyword = {
                    fg = h "base0A";
                    bold = true;
                  };
                  find_position.fg = h "base0E";
                  marker_selected = {
                    fg = h "base0B";
                    bg = h "base0B";
                  };
                  marker_copied = {
                    fg = h "base0D";
                    bg = h "base0D";
                  };
                  marker_cut = {
                    fg = h "base08";
                    bg = h "base08";
                  };
                  tab_active = {
                    fg = h "base00";
                    bg = h "base0D";
                  };
                  tab_inactive = {
                    fg = h "base04";
                    bg = h "base02";
                  };
                  border_style.fg = h "base02";
                };

                status = {
                  mode_normal = {
                    fg = h "base00";
                    bg = h "base0D";
                    bold = true;
                  };
                  mode_select = {
                    fg = h "base00";
                    bg = h "base0B";
                    bold = true;
                  };
                  mode_unset = {
                    fg = h "base00";
                    bg = h "base08";
                    bold = true;
                  };
                  progress_normal = {
                    fg = h "base0D";
                    bg = h "base02";
                  };
                  progress_error = {
                    fg = h "base08";
                    bg = h "base02";
                  };
                  perm_read.fg = h "base0A";
                  perm_write.fg = h "base08";
                  perm_exec.fg = h "base0B";
                  perm_type.fg = h "base0D";
                  perm_sep.fg = h "base03";
                };
              };
            };
          }
        )
      ];
    };
}
