{
  lib,
  stdenv,
  fetchFromGitHub,
  zig_0_17,
  apple-sdk,
}:
stdenv.mkDerivation {
  pname = "tatami";
  version = "0-unstable-2026-12-11";

  src = fetchFromGitHub {
    owner = "aashish2057";
    repo = "tatami";
    rev = "8f5d43824b5193d2195aad6fda65b336400214ca";
    hash = "sha256-Qm26gd+Hk6JuXZg1Uw+PAJqHkH08NhdtO4RZkIjbBzs=";
  };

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
    homepage = "https://github.com/aashish2057/tatami";
    license = with lib.licenses; [mit asl20];
    mainProgram = "tatami";
    platforms = ["aarch64-darwin"];
  };
}
