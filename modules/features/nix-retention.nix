{ self, ... }: {

  # System-generation retention: keep at most one generation per calendar day
  # and at most `maxGenerations` in total. Also caps the systemd-boot menu.
  #
  # Manual equivalents:
  #   sudo nix-env -p /nix/var/nix/profiles/system --list-generations
  #   sudo nix-env -p /nix/var/nix/profiles/system --delete-generations +15
  #   sudo nix-env -p /nix/var/nix/profiles/system --delete-generations old
  #   sudo nix-collect-garbage -d
  flake.nixosModules.nixRetention = { pkgs, ... }:
    let
      keepPerDay = 1;
      maxGenerations = 15;

      prune = pkgs.writeShellScriptBin "nixos-prune-generations" ''
        set -euo pipefail

        profile=/nix/var/nix/profiles/system
        keep_per_day=${toString keepPerDay}
        max_gens=${toString maxGenerations}

        declare -A ts
        gens=()
        for link in "$profile"-*-link; do
          if [ ! -e "$link" ]; then
            continue
          fi
          name=''${link##*/}
          n=''${name#system-}
          n=''${n%-link}
          gens+=("$n")
          ts["$n"]=$(stat -c %Y "$link")
        done

        if [ ''${#gens[@]} -eq 0 ]; then
          echo "No system generations found."
          exit 0
        fi

        mapfile -t gens < <(printf '%s\n' "''${gens[@]}" | sort -n)

        # Walk newest -> oldest, keeping at most `keep_per_day` per date.
        declare -A keep
        declare -A seen
        for ((i=''${#gens[@]}-1; i>=0; i--)); do
          n=''${gens[i]}
          day=$(date -d "@''${ts[$n]}" +%F)
          count=''${seen[$day]:-0}
          if [ "$count" -lt "$keep_per_day" ]; then
            keep[$n]=1
            seen[$day]=$((count + 1))
          fi
        done

        # Enforce the global cap by dropping the oldest kept generations.
        kept=()
        for n in "''${!keep[@]}"; do
          kept+=("$n")
        done
        mapfile -t kept < <(printf '%s\n' "''${kept[@]}" | sort -n)

        excess=$(( ''${#kept[@]} - max_gens ))
        if [ "$excess" -gt 0 ]; then
          for ((i=0; i<excess; i++)); do
            unset "keep[''${kept[i]}]"
          done
        fi

        to_delete=()
        for n in "''${gens[@]}"; do
          if [ -z "''${keep[$n]:-}" ]; then
            to_delete+=("$n")
          fi
        done

        if [ ''${#to_delete[@]} -eq 0 ]; then
          echo "Nothing to prune."
          exit 0
        fi

        echo "Deleting system generations: ''${to_delete[*]}"
        nix-env -p "$profile" --delete-generations "''${to_delete[@]}"
        nix-collect-garbage >/dev/null
        echo "Pruned."
      '';
    in
    {
      systemd.services.nixos-prune-generations = {
        description = "Prune old NixOS system generations (one per day, max ${toString maxGenerations})";
        serviceConfig = {
          Type = "oneshot";
          ExecStart = "${prune}/bin/nixos-prune-generations";
          TimeoutStartSec = "infinity";
        };
        path = [
          pkgs.nix
          pkgs.coreutils
        ];
      };

      systemd.timers.nixos-prune-generations = {
        description = "Daily NixOS system-generation prune";
        wantedBy = [ "timers.target" ];
        timerConfig = {
          OnCalendar = "daily";
          Persistent = true;
        };
      };

      boot.loader.systemd-boot.configurationLimit = maxGenerations;
    };
}
