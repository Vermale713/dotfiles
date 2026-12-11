{ inputs, ... }: {
  flake.modules.nixos.hjem = { vars, ... }: {
    imports = [ inputs.hjem.nixosModules.default ];

    hjem = {
      clobberByDefault = true;
    };

    hjem.users.${vars.username}.enable = true;
  };
}
