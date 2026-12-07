{
  lookout,
  pkgs,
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
          hiddenApps = ["com.abueammar.tinycast"];
          hosts = {
            nixos = {};
            box = {};
          };
        };
      };
    }
  ];
}
