{ config, vars, ... }:
let
  inherit (vars) username;
  home = config.users.users.${username}.home;
in
{
  sops = {
    defaultSopsFile = ./secrets.yaml;
    secrets = {
      ssh-github-key = {
        owner = "vermale";
        mode = "0600";
        path = "${home}/.ssh/github";
      };
      ssh-signing-key = {
        owner = "vermale";
        mode = "0600";
        path = "${home}/.ssh/signing";
      };
      ssh-servatron-key = {
        owner = username;
        mode = "0600";
        path = "${home}/.ssh/servatron";
      };
      nix-deployment-key = {
        owner = "root";
        mode = "0400";
      };
    };
  };
}
