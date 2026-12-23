_: {
  flake.modules.nixos.nix = {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    nix.gc = {
      automatic = true;
      dates = "Sun 03:00";
      options = "--delete-older-than 30d";
      persistent = true;
    };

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
