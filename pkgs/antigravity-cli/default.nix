{antigravity-cli}: let
  version = "1.6.5";
  release = platform: hash: {
    url = "https://github.com/google-antigravity/antigravity-cli/releases/download/${version}/agy_cli_${platform}.tar.gz";
    inherit hash;
  };
in
  antigravity-cli.overrideAttrs {
    passthru.sources = {
      inherit version;
      platforms = {
        aarch64-darwin.libSystem = release "mac_arm64" "sha256-+QukNUryKQPOsJ+h/xNO2j7JZhNRCn/dZTkVUNccUx4=";
        x86_64-linux.glibc = release "linux_x64" "sha256-MI8ZIeMUjmvQo0FMAzsuEx7KUwAWxjO7OgKDx8LVEws=";
      };
    };
  }
