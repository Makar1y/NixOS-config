{ self, ... }:
let
  # ArtCraft "Crafting Apps" — prebuilt x86_64-linux release tarballs from
  # github.com/storytold/<app>. Each ships an FHS-style bin/ + share/ tree.
  apps = {
    photocraft = {
      version = "0.23.1";
      hash = "sha256-Q4Ou9noHzDcK0lCm7WABUgXT5sRj+vP/Sw9nuBeMz8g=";
    };
    filmcraft = {
      version = "0.21.0";
      hash = "sha256-QCP4yGTuK/m2YxnNW25xnmbF9JuJJyCueL9iJTr4050=";
      audio = true;
    };
    wordcraft = {
      version = "0.20.1";
      hash = "sha256-NG7zlE8jh4Ovuv9etPSM2hoBokKVBbO0EEpbQO64z7I=";
    };
    pdfcraft = {
      version = "0.23.2";
      hash = "sha256-gihdRb2cpFCsRTEyjUW7JfGmBjzpqO8+gMp2V46khX4=";
    };
    gridcraft = {
      version = "0.20.0";
      hash = "sha256-yZC7gRaNUDgqxRlLCcuT20zTeiHM1RfBkPVVf1cjMWU=";
    };
    deckcraft = {
      version = "0.20.0";
      hash = "sha256-O6J2y5lLWYqiDfw9MqqjmgJd7qxZrquixVwSCwfZIMg=";
      audio = true;
    };
    figcraft = {
      version = "0.19.0";
      hash = "sha256-/WQOezr4GlqGYcgI81POTwkC0uBa8RH2Gvno1gNDO2A=";
    };
  };

  descriptions = {
    photocraft = "PhotoCraft: photo editor";
    filmcraft = "FilmCraft: nonlinear video editor";
    wordcraft = "WordCraft: word processor";
    pdfcraft = "PdfCraft: PDF reader and editor";
    gridcraft = "GridCraft: spreadsheet";
    deckcraft = "DeckCraft: presentation editor";
    figcraft = "FigCraft: interface design and prototyping";
  };

  mkCraft =
    pkgs: name:
    {
      version,
      hash,
      audio ? false,
    }:
    pkgs.stdenv.mkDerivation {
      pname = name;
      inherit version;

      src = pkgs.fetchurl {
        url = "https://github.com/storytold/${name}/releases/download/v${version}/${name}-${version}-linux-x86_64.tar.gz";
        inherit hash;
      };

      sourceRoot = "${name}-${version}-linux-x86_64";

      nativeBuildInputs = [ pkgs.autoPatchelfHook ];
      buildInputs = [ pkgs.stdenv.cc.cc.lib ] ++ pkgs.lib.optionals audio [ pkgs.alsa-lib ];

      dontConfigure = true;
      dontBuild = true;

      installPhase = ''
        runHook preInstall
        mkdir -p $out
        cp -r bin share $out/
        find $out/bin -type f -exec chmod +x {} +
        runHook postInstall
      '';

      meta = with pkgs.lib; {
        description = descriptions.${name} or "${name} (ArtCraft Craft App)";
        homepage = "https://github.com/storytold/${name}";
        license = [
          licenses.mit
          licenses.asl20
        ];
        platforms = [ "x86_64-linux" ];
        mainProgram = name;
      };
    };
in
{
  perSystem = { pkgs, lib, ... }: {
    packages = lib.mapAttrs (mkCraft pkgs) apps;
  };
}
