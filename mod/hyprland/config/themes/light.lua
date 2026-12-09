-- Copyright: Banki <development@xbanki.me>
--            Licensed under the MIT License.
--            See LICENSE for details.

local palette = require "palette"
local util    = require "util"

local M       = {}

M.decoration  = {
  borders = {
    inactive = util.h(palette.neutral[200]),
    active = util.h(palette.neutral[300]),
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

    inactive = util.h(palette.neutral[300]),
  },

  foreground = util.h(palette.neutral[700]),
  background = util.h(palette.neutral[200]),
}

return M
