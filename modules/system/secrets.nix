{ inputs, ... }: {
  flake.modules.nixos.secrets =
    {
      config,
      pkgs,
      vars,
      ...
    }:
    let
      home = config.users.users.${vars.username}.home;
    in
    {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      sops.age.keyFile = "${home}/.config/sops/age/keys.txt";

      environment.systemPackages = [
        pkgs.sops
        pkgs.age
      ];
    };
}
