{ self, inputs, ... }:
let
  vars = import ../../../vars.nix;
in
{

  flake.nixosConfigurations.main = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit vars; };
    modules = [
      self.nixosModules.mainConfiguration
    ];
  };
}
