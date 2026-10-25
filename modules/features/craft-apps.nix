{ self, ... }:
let
  # ArtCraft "Crafting Apps" — prebuilt x86_64-linux release tarballs from
  # github.com/storytold/<app>. Each ships an FHS-style bin/ + share/ tree.
  apps = {
    photocraft = {
      version = "0.16.0";
      hash = "sha256-fBfzYz6/favydiji0mN9kYx8KlsWO4uQNHp4rN32Ngg=";
    };
    filmcraft = {
      version = "0.13.0";
      hash = "sha256-QOnWhfs+0bCiHJwCIR8ahJngmkfFUSRM5+6A8lhNOps=";
      audio = true;
    };
    wordcraft = {
      version = "0.11.0";
      hash = "sha256-A0wke/basXKi7fsHZ96QZRJbhXgmxpFffvObn0OVHVo=";
    };
    pdfcraft = {
      version = "0.14.0";
      hash = "sha256-qT9RHof2MDbKX1MAsaehijzSKFIF3qsVOUyqbug8bx8=";
    };
    gridcraft = {
      version = "0.12.1";
      hash = "sha256-HBdQ3W0mN2z4yK8itG3A7T2NXLsRXlVfD8fQz3qa6po=";
    };
    deckcraft = {
      version = "0.11.1";
      hash = "sha256-e/V6EKT892c+y2abZODlRUdXgO8+Tua/YDrrAPVE5pw=";
      audio = true;
    };
    figcraft = {
      version = "0.11.2";
      hash = "sha256-adIdDTcXc4+dp50EvIbBUum4+RnmOVrpexy1azbN4rk=";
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
