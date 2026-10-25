{ self, inputs, ... }:
let
  vars = import ../../vars.nix;
in
{

  flake.nixosModules.noctalia = { pkgs, lib, ... }: {
    # Noctalia v5 (native C++/OpenGL shell). The v4 JSON config and the
    # nix-wrapper-modules wrapper for it are gone; noctalia now reads TOML from
    # ~/.config/noctalia/ and keeps GUI changes in ~/.local/state/noctalia/.
    programs.noctalia.enable = true;

    # Keep the config portable: @HOME@ is filled in from vars.nix, matching the
    # old noctalia.json workflow.
    systemd.tmpfiles.rules =
      let
        configFile = pkgs.writeText "noctalia-config.toml" (
          builtins.replaceStrings [ "@HOME@" ] [ vars.home ] (builtins.readFile ./noctalia.toml)
        );
      in
      [
        # The config is read-only in the store, which v5 explicitly supports: runtime
        # overrides are written to the state dir instead of the config dir.
        "d ${vars.home}/.config/noctalia 0700 ${vars.username} users -"
        "L+ ${vars.home}/.config/noctalia/config.toml - - - - ${configFile}"
      ];
  };

}
