{ aspects, ... }:
{
  flake.modules.nixos.yazi = {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ pkgs, ... }: {
        packages = with pkgs; [
          yazi
          _7zz
          poppler-utils
          ffmpeg-headless
          resvg
        ];
      })
    ];
  };
}
