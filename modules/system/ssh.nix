_: {
  flake.modules.nixos.ssh = _: {
    programs.ssh.extraConfig = ''
      Host github.com
        IdentityFile ~/.ssh/github
        IdentitiesOnly yes

      Host servatron 192.168.0.86
        HostName 192.168.0.86
        User servatron
        IdentityFile ~/.ssh/servatron
        IdentitiesOnly yes
    '';
  };
}
