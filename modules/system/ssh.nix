_: {
  flake.modules.nixos.ssh = _: {
    programs.ssh.extraConfig = ''
      Host github.com
        IdentityFile ~/.ssh/github
        IdentitiesOnly yes
    '';
  };
}
