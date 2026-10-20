{ self, ... }: {

  # Open a new terminal in the directory of the currently focused terminal.
  # alacritty's own cwd isn't the shell's, so find the focused alacritty
  # window's child shell and read /proc/<pid>/cwd from it.
  perSystem = { pkgs, ... }: {
    packages.spawn-terminal = pkgs.writeShellApplication {
      name = "spawn-terminal";
      runtimeInputs = with pkgs; [ alacritty niri jq procps ];
      text = ''
        set -euo pipefail

        fallback="$HOME"
        dir=""

        win=$(niri msg --json focused-window 2>/dev/null || true)
        if [ -n "$win" ]; then
          app=$(printf '%s' "$win" | jq -r '.app_id // ""')
          pid=$(printf '%s' "$win" | jq -r '.pid // ""')
          if [ "''${app,,}" = "alacritty" ] && [ -n "$pid" ]; then
            shell_pid=""
            while read -r cpid ccomm; do
              case "$ccomm" in
                bash|zsh|fish|sh|dash|ksh)
                  shell_pid="$cpid"
                  break
                  ;;
              esac
            done < <(ps -o pid=,comm= --ppid "$pid" 2>/dev/null || true)
            if [ -z "$shell_pid" ]; then
              shell_pid="$pid"
            fi
            dir=$(readlink "/proc/$shell_pid/cwd" 2>/dev/null || true)
          fi
        fi

        if [ -z "$dir" ] || [ ! -d "$dir" ]; then
          dir="$fallback"
        fi

        exec alacritty --working-directory "$dir" "$@"
      '';
    };
  };

  flake.nixosModules.spawnTerminal = { pkgs, ... }: {
    environment.systemPackages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.spawn-terminal
    ];
  };
}
