# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{ pkgs, ... }:

{
  home.packages = with pkgs; [ claude-code ];
  programs.opencode = {
    enable = true;
    package = pkgs.opencode-desktop;
    settings = {
      "$schema" = "https://opencode.ai/config.json";
      websearch.provider = "claude-agent";
    };
  };
}
