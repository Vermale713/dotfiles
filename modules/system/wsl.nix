{ inputs, ... }:
{
  flake.modules.nixos.wsl = { vars, ... }: {
    imports = [ inputs.nixos-wsl.nixosModules.default ];

    wsl.enable = true;
    wsl.defaultUser = vars.username;
  };
}
