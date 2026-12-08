-- Copyright: Banki <development@xbanki.me>
--            Licensed under the MIT License.
--            See LICENSE for details.

local palette = require "palette"

local M = {}

M.decoration = {
  borders = {
    inactive = palette.neutral[950],
    active   = palette.neutral[900],
  },

  buttons = {
    minimize = {
      background = "#F29B38",
      foreground = "#795632",
    },

    maximize = {
      background = "#24A148",
      foreground = "#376B48",
    },

    close = {
      background = "#E5484D",
      foreground = "#79413D",
    },

    inactive = palette.neutral[900],
  },

  foreground = palette.neutral[300],
  background = palette.neutral[950],
}

return M
