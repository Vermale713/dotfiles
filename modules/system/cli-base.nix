{
  flake.modules.nixos.cli-base = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      git
      curl
      wget
      jq
      ripgrep
      fd
      tree
      htop
      bc
      file
      gnupg
      openssl
      zip
      unzip
      p7zip
    ];
  };
}
