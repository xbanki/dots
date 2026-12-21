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
        theme = "Dayfox";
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
