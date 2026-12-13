{...}: {
  flake.modules.nixos.ssh = {...}: {
    programs.ssh.extraConfig = ''
      Host github.com
        IdentityFile ~/.ssh/github
        IdentitiesOnly yes
    '';
  };
}
