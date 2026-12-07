{ stdenv, lib, ... }:

stdenv.mkDerivation {
  pname = "sf-mono-font";
  version = "system";

  # No external source: we copy from macOS system
  src = null;

  buildInputs = [ ];

  phases = [ "installPhase" ];

  # Copy the SF Mono OTF files from Terminal.app
  installPhase = ''
    mkdir -p $out/share/fonts/opentype
    cp /System/Applications/Utilities/Terminal.app/Contents/Resources/Fonts/SF-Mono-*.otf $out/share/fonts/opentype/

    mkdir -p $out/share/fonts/truetype
    cp /System/Applications/Utilities/Terminal.app/Contents/Resources/Fonts/SFMono*.ttf $out/share/fonts/truetype/
  '';

  meta = with lib; {
    description = "Apple SF Mono font (from macOS system)";
    license = licenses.unfree; # Proprietary Apple font
    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
  };
}
