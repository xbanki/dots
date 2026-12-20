# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{ props, ... }:

with props;
{
  programs.nixcord = {
    discord.phoenix.enable = true;
    user = user.name;
    enable = true;
  };
}
