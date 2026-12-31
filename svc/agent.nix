# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{
  version,
  config,
  props,
  pkgs,
  ...
}:

with props;
let
  hosts = builtins.concatStringsSep "" (
    builtins.concatMap (h: builtins.map (n: "${n} ${h.publicKey}\n") h.hostNames) ssh.known_hosts
  );

  command = "/run/wrappers/bin/sudo -u ${agent.name} -H";
  key = "${home}/.ssh/id_${agent.name}_ed25519";
  environment = "/etc/opencode-agent.env";
  home = "/var/lib/${agent.name}";
  port = "4096";

  packages = with pkgs; [
    claude-code
    openssh
    ripgrep
    curl
    git
    gh
    jq
  ];

in
with pkgs;

{
  environment.systemPackages = [
    (writeShellApplication {
      name = "bootstrap-opencode";
      runtimeInputs = [
        wl-clipboard
        coreutils
        gnugrep
        systemd
      ];

      text = ''
        repo="''${1:-}"
        if [ "$#" -gt 1 ]; then
          echo "Usage: bootstrap-opencode [owner/repo]" >&2
          exit 1
        fi

        cd /
        if ! systemctl is-active --quiet opencode-agent; then
          echo "opencode-agent is not running. Try: journalctl -u opencode-agent" >&2
          exit 1
        fi

        # Copies the one-time code that `gh` prints to the primary user's clipboard.
        copy_code() {
          if [ -n "''${WAYLAND_DISPLAY:-}" ]; then
            sed -n '/one-time code/ s/.*\([0-9A-F]\{4\}-[0-9A-F]\{4\}\).*/\1/p' | head -n1 | wl-copy
          else
            cat >/dev/null
          fi
        }

        if ! ${command} ${lib.getExe gh} auth status >/dev/null 2>&1; then
          ${command} env GH_BROWSER=${coreutils}/bin/true ${lib.getExe gh} auth login \
            --hostname github.com --git-protocol ssh --web --skip-ssh-key \
            --scopes repo,read:org,admin:public_key,admin:ssh_signing_key \
            2> >(grep --line-buffered -v -e 'Failed to copy one-time code' -e 'No clipboard utilities' | tee >(copy_code) >&2)
        fi

        keys="$(${command} ${lib.getExe gh} ssh-key list)"
        if ! grep -q "${agent.name}_authentication" <<<"$keys"; then
          ${command} ${lib.getExe gh} ssh-key add "${key}.pub" --type authentication --title ${agent.name}_authentication
        fi

        out="$(${command} ${openssh}/bin/ssh -T git@github.com 2>&1 || true)"
        if ! grep -q "successfully authenticated" <<<"$out"; then
          echo "SSH authentication to GitHub failed: $out" >&2
          exit 1
        fi

        if ! grep -q "${agent.name}_signing" <<<"$keys"; then
          ${command} ${lib.getExe gh} ssh-key add "${key}.pub" --type signing --title ${agent.name}_signing
        fi

        if [ -n "$repo" ]; then
          name="''${repo#*/}"
          if ! ${command} test -d "${home}/$name"; then
            ${command} ${git}/bin/git clone "git@github.com:$repo.git" "${home}/$name"
          fi
        fi

        password="$(grep '^OPENCODE_PASSWORD=' ${environment} | cut -d= -f2-)"
        echo
        echo "Server:   http://127.0.0.1:${port}"
        echo "Password: $password"
        if [ -n "''${WAYLAND_DISPLAY:-}" ]; then
          wl-copy "$password"
          echo "(password copied to the clipboard)"
        fi
      '';
    })
  ];

  users.groups.${agent.name} = { };
  users.users.${agent.name} = {
    shell = bashInteractive;
    group = agent.name;
    isNormalUser = true;
    createHome = true;
    inherit home;
  };

  home-manager.users.${agent.name} = {
    home = {
      file.".ssh/known_hosts".text = hosts;
      stateVersion = version;
      username = agent.name;
      homeDirectory = home;
      inherit packages;
    };

    programs.git = {
      enable = true;
      settings = {
        init.defaultBranch = props.git.branch;
        commit.gpgsign = true;
        gpg.format = "ssh";
        user = {
          signingkey = key;
          email = agent.git.email;
          name = agent.git.name;
        };
      };
    };

    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings."github.com" = {
        IdentityFile = key;
        StrictHostKeyChecking = "yes";
        HostName = "github.com";
        IdentitiesOnly = "yes";
        IdentityAgent = "none";
        User = "git";
      };
    };

    programs.opencode = {
      settings."$schema" = "https://opencode.ai/config.json";
      commands = ../cfg/opencode/commands;
      context = ../cfg/opencode/AGENTS.md;
      agents = ../cfg/opencode/agents;
      skills = ../cfg/opencode/skills;
      package = null;
      enable = true;
    };
  };

  systemd.services.opencode-agent-password = {
    description = "Generate the password of the OpenCode agent server";
    requiredBy = [ "opencode-agent.service" ];
    before = [ "opencode-agent.service" ];
    serviceConfig = {
      RemainAfterExit = true;
      Type = "oneshot";
    };

    script = ''
      [ -e ${environment} ] && exit 0
      umask 077
      printf 'OPENCODE_PASSWORD=%s\n' "$(${lib.getExe openssl} rand -hex 24)" > ${environment}
      chown ${user.name} ${environment}
    '';
  };

  systemd.services.opencode-agent = {
    wantedBy = [ "multi-user.target" ];
    description = "OpenCode server for the sandboxed agent ${agent.name}";
    after = [
      "home-manager-${agent.name}.service"
      "network-online.target"
    ];

    wants = [
      "home-manager-${agent.name}.service"
      "network-online.target"
    ];

    preStart = ''
      install -d -m 700 "$HOME/.ssh"
      [ -e "${key}" ] || ssh-keygen -q -t ed25519 -N "" -C "${agent.name}" -f "${key}"
    '';

    path = packages ++ [
      config.nix.package
    ];

    serviceConfig = {
      ExecStart = "${lib.getExe opencode} serve --hostname 127.0.0.1 --port ${port}";
      EnvironmentFile = environment;
      ReadWritePaths = [ home ];
      ProtectSystem = "strict";
      NoNewPrivileges = true;
      WorkingDirectory = home;
      Restart = "on-failure";
      ProtectHome = true;
      Group = agent.name;
      User = agent.name;
      PrivateTmp = true;
    };
  };
}
