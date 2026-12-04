{
  description = "My Darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs, home-manager }:
  let
    # Third-party Homebrew taps whose formulae we install. Homebrew 7 refuses to
    # load formulae from an untrusted tap, so trust is declared here, in review,
    # and applied before `brew bundle` runs. Add a tap here when you add formulae
    # from it. (FelixKratz/formulae is tapped but provides no formulae we use.)
    trustedTaps = [
      "fluxcd/tap"
      "hashicorp/tap"
      "infisical/get-cli"
      "siderolabs/tap"
      "stripe/stripe-cli"
    ];

    mkSystem = { username, determinate ? true }: nix-darwin.lib.darwinSystem {
      system = "aarch64-darwin";
      specialArgs = { inherit username determinate; };
      modules = [
        configuration
        home-manager.darwinModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit username; };
          home-manager.users.${username} = import ./home/home.nix;
        }
      ];
    };

    configuration = { pkgs, config, lib, username, determinate, ... }: {
      # Runs as root before the Homebrew step. Invoked the same way nix-darwin
      # invokes `brew bundle` (sudo --user --set-home), so trust lands in the same
      # ~/.homebrew/trust.json that bundle reads; a trust file written from an
      # interactive shell with XDG_CONFIG_HOME set goes to a different place.
      system.activationScripts.preActivation.text = ''
        if [ -x "${config.homebrew.prefix}/bin/brew" ]; then
          sudo --user=${username} --set-home \
            ${config.homebrew.prefix}/bin/brew trust --tap ${lib.concatStringsSep " " trustedTaps} \
            || echo >&2 "warning: could not record Homebrew tap trust"
        fi
      '';

      environment.systemPackages = with pkgs;
        [
          sshs
          nushell
          carapace
          go
          python3
          age
          dive
          nodejs
          sops
          talosctl
          talhelper
          terraform
          trivy
          sketchybar
          awscli2
          go-task
          nil # Nix language server, used by Zed's Nix extension
        ];

      # Determinate Nix runs its own daemon (flakes already on), so nix-darwin must not manage Nix there.
      nix.enable = !determinate;
      nix.settings = lib.mkIf (!determinate) {
        experimental-features = "nix-command flakes";
        trusted-users = [ "root" username ];
      };
      environment.etc."nix/nix.custom.conf" = lib.mkIf determinate {
        text = ''
          trusted-users = root ${username}
        '';
      };
      programs.zsh.enable = true;
      system.configurationRevision = self.rev or self.dirtyRev or null;
      system.stateVersion = 4;
      nixpkgs.hostPlatform = "aarch64-darwin";

      users.users.${username}.home = "/Users/${username}";
      home-manager.backupFileExtension = "backup";
      system.primaryUser = username;

      nixpkgs.config.allowUnfree = true;

      system.defaults = {
        dock.autohide = true;
        dock.mru-spaces = false;
        finder.AppleShowAllExtensions = true;
        finder.FXPreferredViewStyle = "clmv";
        dock.persistent-apps = [
          "/System/Applications/Apps.app"
          "/Applications/Spotify.app"
          "/Applications/Slack.app"
          "/Applications/Linear.app"
          "/Applications/Firefox.app"
          "/Applications/Brave Browser.app"
          "/Applications/Google Chrome.app"
          "/Applications/Gather.app"
          "/Applications/Obsidian.app"
          "/Applications/Roam.app"
          "/Applications/Visual Studio Code.app"
          "/Applications/Zed.app"
          "/Applications/Logic Pro.app"
          "/System/Applications/Mail.app"
          "/System/Applications/Calendar.app"
          "/Applications/Universal Audio/UAD Console.app"
          "/Applications/Emby.app"
        ];
        screencapture.location = "~/Pictures/screenshots";
        NSGlobalDomain."com.apple.swipescrolldirection" = false;
      };


      homebrew = {
        enable = true;
        casks = [
          "firefox"
          "bitwarden"
          "brave-browser"
          "font-fira-code"
          "font-fira-code-nerd-font"
          "font-sketchybar-app-font"
          "font-victor-mono-nerd-font"
          "font-roboto-mono-nerd-font"
          "gather"
          "google-chrome"
          "google-drive"
          "obsidian"
          "slack"
          "spotify"
          "sf-symbols"
          "zoom"
          "appgate-sdp-client"
          "visual-studio-code"
          "claude-code"
          "docker-desktop"
          "zed"
        ];
        brews = [
          "mas"
          "atuin"
          "asdf"
          "cloudflared"
          "infisical"
          "bat"
          "bitwarden-cli"
          "bash"
          "curl"
          "direnv"
          "eza"
          "fzf"
          "git"
          "gh"
          "glab"
          "glow"
          "jq"
          "k9s"
          "mpv"
          "neofetch"
          "nnn"
          "pastel"
          "poppler"
          "ripgrep"
          "gitleaks"
          "spotify_player"
          "starship"
          "tmux"
          "tmuxinator"
          "trash-cli"
          "zsh"
          "nvim"
          "helm"
          "helmfile"
          "fluxcd/tap/flux"
          "krew"
          "kubernetes-cli"
          "kubelogin"
          "pulumi"
          "wget"
          "kustomize"
          "hashicorp/tap/vault"
          "siderolabs/tap/omnictl"
          "sshpass"
          "stripe/stripe-cli/stripe"
        ];
        taps = [
          "FelixKratz/formulae"
          "hashicorp/tap"
          "fluxcd/tap"
          "infisical/get-cli"
          "siderolabs/tap"
          "stripe/stripe-cli"
        ];

        masApps = {
          "Logic Pro" = 634148309;
          "Emby" = 992180193;
          "Magnet" = 441258766;
          "OnSong 2024" = 1330350343;
          "Parallels Desktop" = 1085114709;
          "PDF Reader Pro" = 919472673;
          "PDFgear" = 6469021132;
          "StuffIt Expander" = 919269455;
          "The Unarchiver" = 425424353;
        };

        # TODO: restore cleanup = "zap" once nix-darwin uses `brew bundle cleanup` instead of
        # the deprecated `--cleanup` flag. Until then, run manually: brew bundle cleanup --zap
        onActivation.cleanup = "none";
        # Paused so a rebuild only applies config changes. Upgrade deliberately with
        # `brew update && brew upgrade`, then consider turning these back on.
        onActivation.autoUpdate = false;
        onActivation.upgrade = false;
      };
    };
  in
  {
    darwinConfigurations = {
      "Christians-MacBook-Pro" = mkSystem { username = "christianrolland"; determinate = false; };
      "Chriss-MacBook-Pro" = mkSystem { username = "chrisrolland"; };
      # Must match `scutil --get LocalHostName` on the Mac Studio.
      "Chriss-Mac-Studio" = mkSystem { username = "chrisrolland"; };
    };
  };
}
