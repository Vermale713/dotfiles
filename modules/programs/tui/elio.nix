{ aspects, ... }:
{
  flake.modules.nixos.elio =
    { config, inputs, ... }:
    let
      h = config.theme.hex;
    in
    {
      imports = [ aspects.hjem ];

      hjem.extraModules = [
        (
          { pkgs, ... }:
          {
            packages = [
              inputs.elio.packages.${pkgs.system}.default
              pkgs._7zz
              pkgs.poppler-utils
              pkgs.ffmpeg-headless
              pkgs.resvg
            ];

            xdg.config.files."elio/theme.toml" = {
              generator = (pkgs.formats.toml { }).generate "theme.toml";
              value = {
                palette = {
                  bg = h "base00";
                  chrome = h "base10";
                  chrome_alt = h "base11";
                  panel = h "base00";
                  panel_alt = h "base01";
                  surface = h "base02";
                  elevated = h "base02";
                  border = h "base02";
                  path_bg = h "base10";
                  text = h "base05";
                  muted = h "base04";
                  colored_names = false;
                  chip_text = h "base00";
                  accent = h "base0D";
                  accent_soft = h "base02";
                  accent_text = h "base00";
                  selected_bg = h "base02";
                  selected_border = h "base0D";
                  selection_bar = h "base0B";
                  yank_bar = h "base0D";
                  cut_bar = h "base08";
                  progress_bar = h "base0D";
                };

                focused_entry = {
                  bold = true;
                  reversed = false;
                };

                preview.code = {
                  bg = h "base00";
                  fg = h "base05";
                  line_number = h "base03";
                  line_highlight = h "base01";
                  comment = h "base03";
                  string = h "base0B";
                  keyword = h "base0E";
                  function = h "base0D";
                  invalid = h "base08";
                };

                classes = {
                  directory.color = h "base0D";
                  symlink_directory.color = h "base0C";
                  broken_symlink.color = h "base08";
                  code.color = h "base0B";
                  config.color = h "base0E";
                  document.color = h "base0A";
                  license.color = h "base09";
                  image.color = h "base0C";
                  audio.color = h "base0E";
                  video.color = h "base0F";
                  archive.color = h "base09";
                  font.color = h "base0A";
                  data.color = h "base0B";
                  file.color = h "base04";
                };
              };
            };
          }
        )
      ];
    };
}
