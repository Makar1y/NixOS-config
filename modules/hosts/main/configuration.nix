{ self, inputs, ... }: {

  flake.nixosModules.mainConfiguration = { pkgs, lib, vars, ... }: {
    imports = [
      self.nixosModules.mainHardware
      self.nixosModules.niri
      self.nixosModules.worklog
      self.nixosModules.nixRetention
      self.nixosModules.spawnTerminal
      inputs.niridm.nixosModules.niridm
    ];

    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = vars.hostName; # Define your hostname.
    # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

    # Configure network proxy if necessary
    # networking.proxy.default = "http://user:password@proxy:port/";
    # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

    # Enable networking
    networking.networkmanager.enable = true;
    services.tailscale.enable = true;
    virtualisation.docker.enable = true;

    # Set your time zone.
    time.timeZone = vars.timeZone;

    # Select internationalisation properties.
    i18n.defaultLocale = vars.locale;

    # Enable the X11 windowing system.
    services.xserver.enable = true;

    # Login screen (GDM). The GNOME desktop session/apps are not used; niri is the session.
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = false;

    # Essential services
    hardware.bluetooth.enable = true; # bluetooth
    services.upower.enable = true; # battery status
    services.udisks2.enable = true; # removable media
    services.gvfs.enable = true; # trash/mounts
    services.power-profiles-daemon.enable = true;
    services.colord.enable = true; # printing colour management

    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    # Enable CUPS to print documents.
    services.printing.enable = true;

    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # If you want to use JACK applications, uncomment this
      jack.enable = true;

      # use the example session manager (no others are packaged yet so this is enabled by default,
      # no need to redefine it in your config for now)
      #media-session.enable = true;
    };

    # Enable touchpad support (enabled default in most desktopManager).
    # services.xserver.libinput.enable = true;

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.${vars.username} = {
      isNormalUser = true;
      description = "Makariy";
      shell = pkgs.fish;
      extraGroups = [
        "networkmanager"
        "wheel"
        "docker"
      ];
      packages = with pkgs; [
        #
      ];
    };

    # Install firefox.
    programs.firefox.enable = true;

    # Default web browser = Firefox
    xdg.mime.defaultApplications = {
      "text/html" = [ "firefox.desktop" ];
      "application/xhtml+xml" = [ "firefox.desktop" ];
      "x-scheme-handler/http" = [ "firefox.desktop" ];
      "x-scheme-handler/https" = [ "firefox.desktop" ];
    };
    programs.kdeconnect.enable = true;

    # Aliases for all shells
    environment.shellAliases = {
      ls = "lsd";
      cat = "bat";
    };

    # Fish shell with zoxide (z), bat (cat) and lsd (ls)
    programs.fish = {
      enable = true;
      shellInit = ''
        set -U fish_greeting
        fastfetch --logo none --structure title,os,uptime
      '';
      shellAliases = {
        ls = "lsd";
        cat = "bat";
      };
    };
    programs.zoxide = {
      enable = true;
      enableFishIntegration = true;
      flags = [
        "--cmd"
        "cd"
      ];
    };

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

    # Fonts
    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only
    ];

    # Niri Display Manager: monitor layouts, hotplug popup, mirror routing
    programs.NiriDM = {
      enable = true;
      autoHotplug = true;
    };
    programs.NiriDM.popupTimeout = 60;

    # List packages installed in system profile. To search, run:
    # $ nix search wget
    ##environment.systemPackages = with pkgs; [
    #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    #  wget
    ##];

    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    # List services that you want to enable:

    # Enable the OpenSSH daemon.
    # services.openssh.enable = true;

    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
    # Or disable the firewall altogether.
    # networking.firewall.enable = false;

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "26.05"; # Did you read the comment?

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    environment.systemPackages = with pkgs; [
      # Browsers & messengers
      firefox
      telegram-desktop

      # Editors & IDEs
      vscode.fhs
      neovim
      opencode
      antigravity-cli
      androidStudioPackages.stable
      github-copilot-cli

      # Terminals & shell tooling
      alacritty
      git
      gh # Needed?
      zoxide
      bat
      lsd
      fastfetch

      # Utilities
      yazi
      qalculate-gtk
      xdg-user-dirs

      # System monitors
      btop
      bluetuith

      # Display mirroring & management
      wl-mirror

      # Media
      spotify

      # Containers
      docker-compose

      # Languages & toolchains
      python3
      uv
      gcc
      clang
      gdb
      ghc
      cabal-install
      stack
      haskell-language-server
      dotnet-sdk

      # NixOS
      nixfmt

      # Custom packages
      self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia-shell
      self.packages.${pkgs.stdenv.hostPlatform.system}.worklog
      eduvpn-client

      # Craft apps
      # Adobe
      self.packages.${pkgs.stdenv.hostPlatform.system}.photocraft
      self.packages.${pkgs.stdenv.hostPlatform.system}.filmcraft
      self.packages.${pkgs.stdenv.hostPlatform.system}.pdfcraft

      # Office
      self.packages.${pkgs.stdenv.hostPlatform.system}.wordcraft
      self.packages.${pkgs.stdenv.hostPlatform.system}.gridcraft
      self.packages.${pkgs.stdenv.hostPlatform.system}.deckcraft

      # Figma ?
      self.packages.${pkgs.stdenv.hostPlatform.system}.figcraft
    ];

    # Symlink configs into the user home
    systemd.tmpfiles.rules = [
      "L+ ${vars.home}/.config/alacritty/alacritty.toml - - - - ${./alacritty.toml}"
      "L+ ${vars.home}/.config/btop/btop.conf - - - - ${./btop.conf}"
      "d ${vars.home}/.config/nvim 0700 ${vars.username} users -"
      "L+ ${vars.home}/.config/nvim/init.lua - - - - ${./nvim-init.lua}"
      "L+ ${vars.home}/.config/opencode/tui.json - - - - ${./opencode-tui.json}"
      "L+ ${vars.home}/.config/niri/binds.txt - - - - ${
        pkgs.writeText "niri-binds.txt" (import ../../features/_binds-cheatsheet.nix)
      }"
      "d ${vars.home}/.config/worklog 0700 ${vars.username} users -"
    ];
  };

}
