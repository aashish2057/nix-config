{
  lib,
  stdenvNoCC,
  fetchurl,
  autoPatchelfHook,
  libxcb,
  makeBinaryWrapper,
  ripgrep,
  fd,
  versionCheckHook,
  writableTmpDirAsHomeHook,
}: let
  version = "1.12.0";
  sources = {
    aarch64-darwin = {
      platform = "darwin-arm64";
      hash = "sha256-+/SouvVF0/Agx19pvEpCIsytXDClJsF9VHFtfHBp8gg=";
    };
    x86_64-linux = {
      platform = "linux-x64";
      hash = "sha256-mT5Tnvi0mguQ5uor80NSGvHzQJF+S77vZsMLcXEaCWY=";
    };
  };
  source = sources.${stdenvNoCC.hostPlatform.system};
in
  stdenvNoCC.mkDerivation {
    pname = "pi-coding-agent";
    inherit version;

    src = fetchurl {
      url = "https://github.com/earendil-works/pi/releases/download/v${version}/pi-${source.platform}.tar.gz";
      inherit (source) hash;
    };

    nativeBuildInputs = [makeBinaryWrapper] ++ lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
    buildInputs = lib.optional stdenvNoCC.hostPlatform.isLinux libxcb;

    dontBuild = true;
    dontStrip = true;

    installPhase = ''
      runHook preInstall

      mkdir -p $out/lib/pi
      cp -r . $out/lib/pi/
      makeWrapper $out/lib/pi/pi $out/bin/pi \
        --prefix PATH : ${lib.makeBinPath [ripgrep fd]} \
        --set-default PI_SKIP_VERSION_CHECK 1

      runHook postInstall
    '';

    doInstallCheck = true;
    nativeInstallCheckInputs = [writableTmpDirAsHomeHook versionCheckHook];
    versionCheckKeepEnvironment = ["HOME"];
    versionCheckProgramArg = "--version";

    meta = {
      description = "Terminal coding agent with extensible tools and session management";
      homepage = "https://pi.dev";
      changelog = "https://github.com/earendil-works/pi/releases/tag/v${version}";
      license = lib.licenses.mit;
      sourceProvenance = [lib.sourceTypes.binaryNativeCode];
      platforms = builtins.attrNames sources;
      mainProgram = "pi";
    };
  }
