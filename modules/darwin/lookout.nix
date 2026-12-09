{
  lookout,
  tree,
  pkgs,
  lib,
  homedir,
  system,
  ...
}: {
  home-manager.sharedModules = [
    lookout.homeModules.default
    {
      services.lookout = {
        enable = true;
        windowManager.package = pkgs.callPackage ../../pkgs/tatami {};
        settings = {
          thisHost = "mac";
          hiddenApps = ["com.abueammar.tinycast" "anomaly.hex"];
          hosts = {
            nixos = {};
            box = {};
          };
          tree = {
            executable = lib.getExe tree.packages.${system}.default;
            vault = "${homedir}/Dev/My Vault";
          };
        };
      };
    }
  ];
}
