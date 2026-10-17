# Global values shared by every host.
# Consumed by:
#   - NixOS modules as `vars` (merged over/under host vars; see modules/hosts/main/default.nix)
#   - wrapper modules directly (e.g. modules/features/noctalia.nix)
rec {
  username = "m1y";
  hostName = "m1y";
  home = "/home/${username}";
  timeZone = "Europe/Vilnius";
  locale = "en_US.UTF-8";
}
