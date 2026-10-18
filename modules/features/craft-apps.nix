{ self, ... }:
let
  # ArtCraft "Crafting Apps" — prebuilt x86_64-linux release tarballs from
  # github.com/storytold/<app>. Each ships an FHS-style bin/ + share/ tree.
  apps = {
    photocraft = {
      version = "0.10.0";
      hash = "sha256-xdRVeF2cLq9pW/jmMnxNbSOjnduVamEU8MW2Qyb5hOE=";
    };
    filmcraft = {
      version = "0.9.0";
      hash = "sha256-6meVPMdUv9gnLg5fqUBRjhYGiulva3Ki3OVm7WmmFjI=";
      audio = true;
    };
    wordcraft = {
      version = "0.8.0";
      hash = "sha256-Ds4Hzz2RuSPf2A+QMQ4EmDveZvAnnGtg3c6JWW3eDd8=";
    };
    pdfcraft = {
      version = "0.9.0";
      hash = "sha256-/199o2oQiTQOP9umlrKGzDF6yPBwXMjETBxJ2cpMVOA=";
    };
    gridcraft = {
      version = "0.8.0";
      hash = "sha256-SgKeINqGutRnBjOc5FFqIERcExwNgvahFHciCMXYMbM=";
    };
    deckcraft = {
      version = "0.8.0";
      hash = "sha256-InuMnN0sBreGaAf5lf5dLQZ1UjphII+bwmzydg/dy48=";
      audio = true;
    };
    figcraft = {
      version = "0.7.0";
      hash = "sha256-8932GU0rvVI80xld+Q+izVeC05Rvx4M7f2v4j9o3kI0=";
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
