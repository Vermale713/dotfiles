{ aspects, inputs, ... }:
let
  vars = import ./_vars.nix;
in
{
  flake.modules.nixos.desktop = {
    imports = with aspects; [
      base
      wsl
      dev

      ./_secrets
    ];

    networking.hostName = vars.hostname;
    time.timeZone = "Australia/Perth";
    nixpkgs.hostPlatform = vars.system;
    system.stateVersion = vars.stateVersion;
  };

  flake.nixosConfigurations.desktop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit vars inputs; };
    modules = [ aspects.desktop ];
  };
}
