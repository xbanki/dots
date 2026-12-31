# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{ pkgs, ... }:

{
  home.packages = with pkgs; [ claude-code ];
  programs.opencode = {
    enable = true;
    package = pkgs.opencode-desktop;
    agents = ../cfg/opencode/agents;
    skills = ../cfg/opencode/skills;
    context = ../cfg/opencode/AGENTS.md;
    commands = ../cfg/opencode/commands;
    settings = {
      "$schema" = "https://opencode.ai/config.json";
      websearch.provider = "claude-agent";
    };
  };
}
