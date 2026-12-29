{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
  version,
}:
stdenvNoCC.mkDerivation {
  pname = "t3code";
  inherit version;

  src = fetchurl {
    url = "https://github.com/pingdotgg/t3code/releases/download/v${version}/T3-Code-${version}-arm64.dmg";
    hash = "sha256-rvGDdYBFdAmqEbHV/0/cFAKG5w8ChxFFEudefY0kKt8=";
  };

  nativeBuildInputs = [undmg];
  sourceRoot = ".";
  dontFixup = true;

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/Applications"
    cp -R ./*.app "$out/Applications/"

    runHook postInstall
  '';

  meta = {
    description = "Desktop control surface for coding agents";
    homepage = "https://t3.codes";
    license = lib.licenses.mit;
    platforms = ["aarch64-darwin"];
    sourceProvenance = [lib.sourceTypes.binaryNativeCode];
  };
}
