{config,vars,...}: let 
    username = vars.username;
    home = config.users.users.${username}.home;
in {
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
    };
  };
}
