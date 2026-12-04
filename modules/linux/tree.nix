{
  pkgs,
  lib,
  username,
  ...
}: let
  checkout = "Dev/tree";
  vault = "Dev/obsidian";
in {
  users.users.${username}.linger = true;

  home-manager.sharedModules = [
    {
      systemd.user.services.tree = {
        Unit = {
          Description = "Skill tree for ~/${vault}";
          ConditionPathExists = [
            "%h/${checkout}/server.ts"
            "%h/${vault}"
          ];
          StartLimitIntervalSec = 300;
          StartLimitBurst = 5;
        };
        Service = {
          Type = "simple";
          WorkingDirectory = "%h/${checkout}";
          StateDirectory = "tree";
          Environment = [
            "VAULT_DIR=%h/${vault}"
            "LAYOUT_FILE=%S/tree/layout.json"
          ];
          ExecStart = "${lib.getExe pkgs.bun} server.ts";
          Restart = "always";
          RestartSec = 5;
        };
        Install.WantedBy = ["default.target"];
      };
    }
  ];
}
