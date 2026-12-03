{...}: {
  home-manager.sharedModules = [
    {
      programs.ssh = {
        enable = true;
        enableDefaultConfig = false;

        settings = {
          "*" = {
            KexAlgorithms = [
              "^mlkem768x25519-sha256"
              "sntrup761x25519-sha512"
            ];
          };

          pve01 = {
            hostname = "pve01";
            user = "root";
          };
        };
      };
    }
  ];
}
