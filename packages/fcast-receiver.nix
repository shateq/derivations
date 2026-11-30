{
  lib,
  stdenvNoCC,
  fetchurl,
  _7zz,
  makeBinaryWrapper,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "fcast-receiver-bin";
  version = "3.0.4";

  src = fetchurl {
    url = "https://dl.fcast.org/receiver/desktop/macos-aarch64/fcast-receiver-${finalAttrs.version}-macos-aarch64.dmg";
    hash = "sha256-AfZofmWWJi1N8lagp0Uj/3fXCrstBiMm9c/Xc6ksZTk=";
  };

  unpackCmd = "7zz x -snld $curSrc";
  sourceRoot = ".";
  dontFixup = true;

  nativeBuildInputs = [ _7zz makeBinaryWrapper ];

  installPhase = ''
    mkdir -p $out/Applications $out/bin
    mv "FCast Receiver.app" $out/Applications/
    makeWrapper "$out/Applications/FCast Receiver.app/Contents/MacOS/fcast-receiver" $out/bin/fcast-receiver
  '';

  meta = {
    description = "FCast Receiver, an open-source media streaming receiver";
    homepage = "https://fcast.org";
    license = lib.licenses.gpl3;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    mainProgram = "fcast-receiver";
    platforms = lib.platforms.darwin;
  };
})
