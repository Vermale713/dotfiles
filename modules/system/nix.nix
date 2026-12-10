{ ... }: {
  flake.modules.nixos.nix = {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    # programs.nh = {
    #   enable = true;
    #   flake = config.nixy.configDirectory;
    #   clean = {
    #     enable = lib.mkDefault true;
    #     dates = "weekly";
    #     extraArgs = "--keep-since 7d --keep 3";
    #   };
    # };
  };
}
