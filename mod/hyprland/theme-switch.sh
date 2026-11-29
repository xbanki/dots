#!/bin/bash

# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

set -euo pipefail

DIR="${XDG_CONFIG_HOME:-$HOME/.config}/hypr"

ln -sfn "$DIR/themes/$1.lua" "$DIR/theme.lua"
hyprctl reload
