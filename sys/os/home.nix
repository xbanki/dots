# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{
  inputs,
  system,
  props,
  ...
}:

let
  pkgs = import inputs.nixpkgs {
    config.allowUnfree = true;
    inherit system;
  };

  extraSpecialArgs = {
    inherit
      flatpaks
      inputs
      system
      props
      pkgs
      ;
  };

  flatpaks = [
    "com.github.Matoking.protontricks"
    "com.github.tchx84.Flatseal"
    "com.usebottles.bottles"
    "net.davidotek.pupgui2"
    "app.zen_browser.zen"
    "com.spotify.Client"
    "com.adamcake.Bolt"
  ];

in
with props;
{
  environment = {
    pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];

    sessionVariables.XKB_DEFAULT_LAYOUT = os.keyboard.layout;
  };

  environment.etc."timezone".text = pkgs.lib.mkDefault os.timezone;
  time.timeZone = pkgs.lib.mkDefault os.timezone;
  i18n.defaultLocale = os.locale;
  console.useXkbConfig = true;
  services.xserver = {
    xkb.layout = os.keyboard.layout;
    exportConfiguration = true;
  };

  users.users.${user.name} = {
    extraGroups = user.groups;
    isNormalUser = true;
  };

  home-manager = {
    inherit extraSpecialArgs;
    users.${user.name} = {
      xdg = {
        mime.enable = true;
        mimeApps.enable = true;
        userDirs = {
          createDirectories = true;
          enable = true;
        };
      };

      imports =
        with inputs;
        pkgs.lib.flatten [
          nixpkgs-nixvim.homeModules.nixvim
          nixpkgs-nixcord.homeModules.nixcord
          nixpkgs-nix-flatpak.homeManagerModules.nix-flatpak
          nixpkgs-lightbridge-cursor.homeModules.lightbridge-cursor
          (builtins.map (m: ../../mod + "/${m}") [
            "figma-agent.nix"
            "lightbridge.nix"
            "fastfetch.nix"
            "hyprlock.nix"
            "hypridle.nix"
            "obsidian.nix"
            "opencode.nix"
            "darkman.nix"
            "discord.nix"
            "flatpak.nix"
            "ghostty.nix"
            "direnv.nix"
            "oh-my-posh"
            "quickshell"
            "prism.nix"
            "awww.nix"
            "hyprland"
            "git.nix"
            "gpg.nix"
            "ssh.nix"
            "zsh.nix"
            "neovim"
          ])
        ];
    };
  };

  imports = builtins.map (m: ../../mod + "/${m}") [
    "dolphin.nix"
    "fonts.nix"
    "steam.nix"
  ];
}
