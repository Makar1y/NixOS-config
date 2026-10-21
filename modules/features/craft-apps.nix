{ self, ... }:
let
  # ArtCraft "Crafting Apps" — prebuilt x86_64-linux release tarballs from
  # github.com/storytold/<app>. Each ships an FHS-style bin/ + share/ tree.
  apps = {
    photocraft = {
      version = "0.11.1";
      hash = "sha256-DhSZtJm4vYCpY44xXA8ckn0GBqxc1Yv72kNPUCXICkk=";
    };
    filmcraft = {
      version = "0.10.0";
      hash = "sha256-ldehr8ueICHTNxoBFwCvbOL/4a8OHP6ZxvuYs6oyD4A=";
      audio = true;
    };
    wordcraft = {
      version = "0.9.0";
      hash = "sha256-j1B4AulxsWr6G23FZTF+swiF/7Kuwul206HdqkfFKdQ=";
    };
    pdfcraft = {
      version = "0.10.1";
      hash = "sha256-dGQWjSpV2s2ZWbOMRhnjSG9EO0Wc77iBooomDnr52ak=";
    };
    gridcraft = {
      version = "0.9.0";
      hash = "sha256-gRSC8uS7ZvjDXVm3nlMuHQgS02K6wk5j/W3cCETWa8k=";
    };
    deckcraft = {
      version = "0.9.0";
      hash = "sha256-UxtMjNQ0ynZ+8h2g1E4JlmSvXV2WiwOLyPkncX+PqPE=";
      audio = true;
    };
    figcraft = {
      version = "0.8.0";
      hash = "sha256-w1DcWufjDIWgY1epTP32BPKybzpOtje0Tw94v/fDSYU=";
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
