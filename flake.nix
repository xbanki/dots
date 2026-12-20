# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{
  description = "Banki (xbanki) Dotfiles";
  inputs = {
    nixpkgs-lightbridge-cursor = {
      url = "github:xbanki/lightbridge-cursor";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs-hyprland-plugins = {
      inputs.hyprland.follows = "nixpkgs-hyprland";
      url = "github:xbanki/hyprland-plugins?ref=compat";
    };

    nixpkgs-homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };

    nixpkgs-homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };

    nixpkgs-home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs-quickshell = {
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs-nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs-hyprland = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:hyprwm/Hyprland?ref=v0.57.2";
    };

    nixpkgs-nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs-determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";
    nixpkgs-qml-language-server.url = "github:cushycush/qml-language-server";
    nixpkgs-nix-flatpak.url = "github:gmodena/nix-flatpak";
    nixpkgs-homebrew.url = "github:zhaofengli/nix-homebrew";
    nixpkgs-nixcord.url = "github:4evy/nixcord";
    nixpkgs-awww.url = "git+https://codeberg.org/LGFae/awww";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs:
    let
      version = "26.05";
      props = {

        # Local user settings.
        user = {

          # Groups that the user should belong in. Not applied on MacOS.
          groups = [
            "adbusers"
            "libvirtd"
            "wheel"
            "kvm"
          ];

          # Local user name.
          name = "xbanki";
        };

        # System settings, which only apply to standalone NixOS (`#os`).
        os = {
          primarymonitor = "Lenovo Group Limited R25f-30 URW12Z0R";

          # System keyboard settings.
          keyboard.layout = "fi";

          # System mouse settings.
          mouse = {

            # Hyprland acceleration profile.
            accelerationprofile = "flat";

            # Hyprland mouse sensitivity. 0 means raw input.
            sensitivity = "0";
          };

          # System name, as it appears on the network.
          hostname = "Banki-NIX";

          # Default timezone, if it cannot be automatically set by `tzupdate`.
          timezone = "Europe/Helsinki";

          # System language.
          locale = "en_US.UTF-8";
        };

        # Git configuration.
        git = {

          # GPG signature key fingerprint.
          fingerprint = "D39EA92315C19775";

          # Git user name.
          name = "xbanki";

          # Git user email.
          email = "development@xbanki.me";

          # Main branch name.
          branch = "main";
        };

        # Sandboxed AI agent account settings.
        agent = {

          # Local agent account name.
          name = "agent";

          # Agent Git identity.
          git = {

            # Machine account email.
            email = "370776238+watson-mmxxvi@users.noreply.github.com";

            # Machine account name.
            name = "watson-mmxxvi";
          };
        };

        # SSH host settings, which allows us to attach SSH keys to domains.
        ssh = {
          known_hosts = [
            {
              publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";
              identifier = "github.com-ed25519";
              hostNames = [ "github.com" ];
            }
            {
              publicKey = "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBEmKSENjQEezOmxkZMy7opKgwFB9nkt5YRrYMjNuG5N87uRgg6CLrbo5wAdT/y6v0mKV0U2w0WZ2YB/++Tpockg=";
              identifier = "github.com-ecdsa";
              hostNames = [ "github.com" ];
            }
            {
              publicKey = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQCj7ndNxQowgcQnjshcLrqPEiiphnt+VTTvDP6mHBL9j1aNUkY4Ue1gvwnGLVlOhGeYrnZaMgRK6+PKCUXaDbC7qtbW8gIkhL7aGCsOr/C56SJMy/BCZfxd1nWzAOxSDPgVsmerOBYfNqltV9/hWCqBywINIR+5dIg6JTJ72pcEpEjcYgXkE2YEFXV1JHnsKgbLWNlhScqb2UmyRkQyytRLtL+38TGxkxCflmO+5Z8CSSNY7GidjMIZ7Q4zMjA2n1nGrlTDkzwDCsw+wqFPGQA179cnfGWOWRVruj16z6XyvxvjJwbz0wQZ75XK5tKSb7FNyeIEs4TT4jk+S4dhPeAUC5y+bDYirYgM4GC7uEnztnZyaVWQ7B381AK4Qdrwt51ZqExKbQpTUNn+EjqoTwvqNj4kqx5QUCI0ThS/YkOxJCXmPUWZbhjpCg56i+2aB6CmK2JGhn57K5mj0MNdBXA4/WnwH6XoPWJzK5Nyu2zB3nAZp+S5hpQs+p1vN1/wsjk=";
              identifier = "github.com-rsa";
              hostNames = [ "github.com" ];
            }
          ];

          hosts = [
            {
              identityFile = "~/.ssh/id_ed25519_xbanki";
              identifier = "xbanki.github.com";
              hostname = "github.com";
              user = "git";
            }
          ];
        };
      };

    in
    {
      nixosConfigurations = {
        os = import ./sys/os { inherit version inputs props; };
      };

      darwinConfigurations = {
        pro = import ./sys/pro { inherit version inputs props; };
      };
    };
}
