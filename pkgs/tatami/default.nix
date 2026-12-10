{
  lib,
  stdenv,
  fetchFromGitHub,
  zig_0_17,
  apple-sdk,
}:
stdenv.mkDerivation {
  pname = "tatami";
  version = "0-unstable-2026-12-10";

  src = fetchFromGitHub {
    owner = "aashish2057";
    repo = "tatami";
    rev = "7f8a01fe33531620b3f45af87e4625919f4f9e93";
    hash = "sha256-g8pnLl6vXQLmwp6bqGtEYRjQN5cDkKesnSnP8wiS0g4=";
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
