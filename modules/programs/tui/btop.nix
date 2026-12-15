{ aspects, ... }:
{
  flake.modules.nixos.btop =
    { config, ... }:
    let
      h = config.theme.hex;
      themeName = config.theme.name;
    in
    {
      imports = [ aspects.hjem ];

      hjem.extraModules = [
        (
          { pkgs, ... }:
          {
            packages = [ pkgs.btop ];

            xdg.config.files."btop/btop.conf".text = ''
              vim_keys = True
              color_theme = "${themeName}"
            '';

            xdg.config.files."btop/themes/${themeName}.theme".text = ''
              theme[main_bg]="${h "base00"}"
              theme[main_fg]="${h "base05"}"
              theme[title]="${h "base05"}"
              theme[hi_fg]="${h "base0D"}"
              theme[selected_bg]="${h "base02"}"
              theme[selected_fg]="${h "base05"}"
              theme[inactive_fg]="${h "base03"}"
              theme[graph_text]="${h "base04"}"
              theme[meter_bg]="${h "base02"}"
              theme[proc_misc]="${h "base0D"}"

              theme[cpu_box]="${h "base02"}"
              theme[mem_box]="${h "base02"}"
              theme[net_box]="${h "base02"}"
              theme[proc_box]="${h "base02"}"
              theme[div_line]="${h "base02"}"

              theme[temp_start]="${h "base0B"}"
              theme[temp_mid]="${h "base0A"}"
              theme[temp_end]="${h "base08"}"
              theme[cpu_start]="${h "base0B"}"
              theme[cpu_mid]="${h "base0A"}"
              theme[cpu_end]="${h "base08"}"

              theme[free_start]="${h "base0B"}"
              theme[free_mid]="${h "base0B"}"
              theme[free_end]="${h "base0B"}"
              theme[cached_start]="${h "base0D"}"
              theme[cached_mid]="${h "base0D"}"
              theme[cached_end]="${h "base0D"}"
              theme[available_start]="${h "base0A"}"
              theme[available_mid]="${h "base0A"}"
              theme[available_end]="${h "base0A"}"
              theme[used_start]="${h "base09"}"
              theme[used_mid]="${h "base09"}"
              theme[used_end]="${h "base08"}"

              theme[download_start]="${h "base0D"}"
              theme[download_mid]="${h "base0D"}"
              theme[download_end]="${h "base0C"}"
              theme[upload_start]="${h "base0F"}"
              theme[upload_mid]="${h "base0F"}"
              theme[upload_end]="${h "base0E"}"
            '';
          }
        )
      ];
    };
}
