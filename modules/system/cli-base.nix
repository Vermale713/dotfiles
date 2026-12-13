{ aspects, ... }:
{
  flake.modules.nixos.cli-base = { ... }: {
    imports = [ aspects.hjem ];

    hjem.extraModules = [
      ({ pkgs, ... }: {
        packages = with pkgs; [
          curl
          wget
          jq
          fd
          bc
          file
          gnupg
          openssl
          zip
          unzip
          p7zip
        ];
      })
    ];
  };
}
