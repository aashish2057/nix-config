nixpkgs: final: prev: let
  version = "0.1.18";
  upstream = prev.callPackage (nixpkgs + "/pkgs/by-name/t3/t3code/package.nix") {};
in {
  t3code =
    if prev.stdenv.hostPlatform.isDarwin
    then final.callPackage ./darwin.nix {inherit version;}
    else
      upstream.override {
        enableCodex = false;
        enableGit = false;
        enableGitHub = false;
        t3code-unwrapped = upstream.unwrapped.overrideAttrs (old: {
          inherit version;
          src = old.src.overrideAttrs {
            outputHash = "sha256-XZCFcfX3hXEYxmWjqo+18tLf/pGuvkUye1K8WXK9L04=";
          };
          pnpmDeps = old.pnpmDeps.overrideAttrs {
            outputHash = "sha256-17nEz52MVS4lZkP5sPaOuLJAxJvj8AUhn0M5lm3eUZA=";
          };
          pnpmInstallFlags = ["--frozen-store"];
        });
      };
}
