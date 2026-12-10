{ self, inputs, ... }: {

  flake.wrappers.niri = { pkgs, wlib, ... }: {
    imports = [ wlib.wrapperModules.niri ];
    settings = {
      prefer-no-csd = _: { };
      workspaces = {
        "1" = _: { };
        "2" = _: { };
        "3" = _: { };
        "4" = _: { };
        "5" = _: { };
        "6" = _: { };
        "7" = _: { };
        "8" = _: { };
        "9" = _: { };
      };
      input.focus-follows-mouse = _: { };
      input.keyboard = {
        xkb = {
          layout = "us,lt,ru";
          options = "grp:alt_shift_toggle";
        };
        # Turn Num Lock on when niri starts.
        numlock = _: { };
      };
      input.touchpad = {
        tap = _: { };
      };
      layout = {
        gaps = 10;
        always-center-single-column = _: { };
        # Let the single backdrop wallpaper show through instead of each
        # workspace drawing its own opaque background (see layer-rules below).
        background-color = "transparent";
        focus-ring = {
          width = 2;
        };
      };
      # In the overview, workspaces zoom out and would each show their own copy
      # of the wallpaper. Put noctalia's wallpaper surface in the backdrop
      # instead, so it stays as one stationary full-screen image.
      layer-rules = [
        {
          matches = [ { namespace = "^noctalia-wallpaper"; } ];
          place-within-backdrop = true;
        }
      ];
      window-rules = [
        {
          draw-border-with-background = false;
          geometry-corner-radius = 12;
          clip-to-geometry = true;
        }
        # Firefox and VS Code open full width; everything else keeps the default (half width).
        {
          matches = [ { app-id = "(?i)^firefox$"; } ];
          default-column-width = { proportion = 1.0; };
        }
        {
          matches = [ { app-id = "(?i)^code$"; } ];
          default-column-width = { proportion = 1.0; };
        }
        # btop (Ctrl+Shift+Escape) opens as a centered, half-width/half-height floating window.
        {
          matches = [ { app-id = "^btop$"; } ];
          open-floating = true;
          default-column-width = { proportion = 0.5; };
          default-window-height = { proportion = 0.5; };
        }
        # Noctalia's settings window is a regular toplevel; float it (upstream recommendation).
        {
          matches = [ { app-id = "^dev\\.noctalia\\.Noctalia$"; } ];
          open-floating = true;
          default-column-width = { fixed = 1080; };
          default-window-height = { fixed = 920; };
        }
      ];
      cursor = {
        "xcursor-size" = 12;
      };
      gestures.hot-corners = {
        off = _: { };
      };
      hotkey-overlay = {
        skip-at-startup = _: { };
      };
      spawn-at-startup = [
        "noctalia"
      ];
      # Allows notification actions and window activation requests from Noctalia.
      debug."honor-xdg-activation-with-invalid-serial" = _: { };
      binds = import ./_binds.nix;
    };
    extraSettings = [
      {
        include = [
          { optional = true; }
          "~/.config/NiriDM/monitors.kdl"
        ];
      }
    ];
  };

  flake.nixosModules.niri = { pkgs, lib, ... }: {
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
    };
  };
}
