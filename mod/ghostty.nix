# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{ ... }:

{
  programs.ghostty = {
    enableZshIntegration = true;
    systemd.enable = true;
    settings = {
      bell-features = "no-audio,no-attention,no-title,no-border,no-system";
      theme = "dark:Rose Pine Moon,light:Rose Pine Dawn";
    };

    enable = true;
  };
}
