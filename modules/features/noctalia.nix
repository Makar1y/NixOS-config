{ self, inputs, ... }:
let
  vars = import ../../vars.nix;
in
{

  flake.wrappers.noctalia-shell = { pkgs, wlib, ... }: {
    imports = [ wlib.wrapperModules.noctalia-shell ];
    package = pkgs.noctalia;
    settings = (builtins.fromJSON (
      builtins.replaceStrings [ "@HOME@" ] [ vars.home ] (builtins.readFile ./noctalia.json)
    )).settings;
  };

}
