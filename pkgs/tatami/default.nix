{
  lib,
  stdenv,
  fetchFromGitHub,
  zig_0_17,
  apple-sdk,
}:
stdenv.mkDerivation {
  pname = "tatami";
  version = "0-unstable-2026-11-25";

  src = fetchFromGitHub {
    owner = "gakonst";
    repo = "tatami";
    rev = "5a510c75b22921e293e8c1e17e92d2d5e7e7021d";
    hash = "sha256-tFmlL5HvimTiWAqNXzIqPGefBGr/z8BGNK0FUqoGdW0=";
  };

  patches = [
    ./mouse-follows-focus.patch
    ./fullscreen-not-a-tab.patch
  ];

  nativeBuildInputs = [zig_0_17.hook];

  buildInputs = [apple-sdk];

  zigBuildFlags = ["-Doptimize=ReleaseSafe"];

  postPatch = ''
    substituteInPlace build.zig \
      --replace-fail 'exe_module.linkSystemLibrary("objc", .{});' '
        exe_module.addSystemFrameworkPath(.{ .cwd_relative = "'"$SDKROOT"'/System/Library/Frameworks" });
        exe_module.addLibraryPath(.{ .cwd_relative = "'"$SDKROOT"'/usr/lib" });
        exe_module.linkSystemLibrary("objc", .{});'
  '';

  postInstall = ''
    rm -f $out/bin/tatami-sim
  '';

  meta = {
    description = "Tiling window manager for macOS";
    homepage = "https://github.com/gakonst/tatami";
    license = with lib.licenses; [mit asl20];
    mainProgram = "tatami";
    platforms = ["aarch64-darwin"];
  };
}
