_: {
  flake.modules.nixos.ssh =
    { pkgs, ... }:
    let
      tailscale = "100.123.220.10";
      lan = "192.168.0.86";
    in
    {
      programs.ssh.extraConfig = ''
        Host github.com
          IdentityFile ~/.ssh/github
          IdentitiesOnly yes

        Host servatron servatron-lan ${tailscale} ${lan}
          User servatron
          IdentityFile ~/.ssh/servatron
          IdentitiesOnly yes
          StrictHostKeyChecking yes
          ConnectTimeout 10

        # OpenSSH keeps the first matching HostName. Only probe for the automatic alias.
        Match originalhost servatron exec "${pkgs.netcat-openbsd}/bin/nc -z -w 3 ${tailscale} 22"
          HostName ${tailscale}

        Host servatron servatron-lan
          HostName ${lan}
      '';
    };
}
