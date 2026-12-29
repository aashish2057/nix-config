{
  config,
  self,
  lib,
  ...
}: {
  nixpkgs.overlays = [self.overlays.t3code];

  home-manager.sharedModules = [
    {
      programs.t3code.enable = lib.mkDefault config.profiles.desktop.enable;
    }
  ];
}
