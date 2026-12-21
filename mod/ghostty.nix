# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{ pkgs, ... }:

{
  programs.ghostty = (
    {
      enableZshIntegration = true;
      settings = {
        bell-features = "no-audio,no-attention,no-title,no-border,no-system";
        theme = "dark:Rose Pine Moon,light:Rose Pine Dawn";
      };

      package = null;
      enable = true;
    }
    // pkgs.lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
      package = pkgs.ghostty;
      systemd.enable = true;
    }
  );
}
