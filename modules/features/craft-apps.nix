{ self, ... }:
let
  # ArtCraft "Crafting Apps" — prebuilt x86_64-linux release tarballs from
  # github.com/storytold/<app>. Each ships an FHS-style bin/ + share/ tree.
  apps = {
    photocraft = {
      version = "0.9.0";
      hash = "sha256-kTAMFIWtcQg5YEsIVTHJDnesfr2yowJZMJrXSvz9uQ0=";
    };
    filmcraft = {
      version = "0.8.0";
      hash = "sha256-sWaHeQWuihtVBQZtbd5g184Fgxz7MJus1deXD0uwF+E=";
      audio = true;
    };
    wordcraft = {
      version = "0.7.0";
      hash = "sha256-YwCfiOPbrqcKwTePq8hVWuFHddMoKRdcXaJVGr4Dky8=";
    };
    pdfcraft = {
      version = "0.8.0";
      hash = "sha256-P0/V3dmYAqPTSUdMYc89q9H7cZjqDfANJMwxBRa9HCo=";
    };
    gridcraft = {
      version = "0.7.0";
      hash = "sha256-wBvC3EKVVW9TgQ3+1KhaP1g4hVLBV6ED4QYmwGmznhw=";
    };
    deckcraft = {
      version = "0.7.0";
      hash = "sha256-Mwovsu+IkNre2RCE5b/SnfpBHjOisnwBrDueUg/5jZ8=";
      audio = true;
    };
    figcraft = {
      version = "0.6.0";
      hash = "sha256-tm36aPpe5U4nX5JwFol01Uzb6LH0Mciw6WLLe2uqBmA=";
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
