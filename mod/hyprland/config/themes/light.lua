-- Copyright: Banki <development@xbanki.me>
--            Licensed under the MIT License.
--            See LICENSE for details.

local palette = require "palette"

local M = {}

M.decoration = {
  borders = {
    inactive = palette.neutral[200],
    active = palette.neutral[300],
  },

  buttons = {
    minimize = {
      background = "#F29B38",
      foreground = "#914F13",
    },

    maximize = {
      background = "#24A148",
      foreground = "#176B36",
    },

    close = {
      background = "#E5484D",
      foreground = "#A5282D",
    },

    inactive = palette.neutral[300],
  },

  foreground = palette.neutral[700],
  background = palette.neutral[200],
}

return M
