{ aspects, ... }:
{
  flake.modules.nixos.codex =
    {
      inputs,
      pkgs,
      vars,
      ...
    }:
    let
      unstablePkgs = import inputs.nixpkgs-unstable {
        inherit (pkgs) system;
      };
    in
    {
      imports = [ aspects.hjem ];
      environment.etc."codex/config.toml".source = ./_workspace/config.toml;

      systemd.services.ai-workspace = {
        description = "Initialize missing AI workspace files on D";
        wantedBy = [ "multi-user.target" ];
        after = [ "local-fs.target" ];
        path = [
          pkgs.coreutils
          pkgs.util-linux
        ];
        serviceConfig = {
          Type = "oneshot";
          User = vars.username;
          RemainAfterExit = true;
        };
        script = builtins.readFile ./_workspace/bootstrap.sh;
      };

      hjem.extraModules = [
        (_: {
          packages = [ unstablePkgs.codex ];
          files.".codex/AGENTS.md".text = ''
            For every task, read /mnt/d/dev/ai/_system/instructions/start.md first.
            Use /mnt/d/dev/ai exclusively for assistant-maintained memory and workflows.
            Never modify /mnt/d/dev/vermale. If the workspace is unavailable, report it
            and do not create substitute memory elsewhere.
          '';
        })
      ];
    };
}
