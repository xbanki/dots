-- Copyright: Banki <development@xbanki.me>
--            Licensed under the MIT License.
--            See LICENSE for details.

local palette = require "palette"
local util    = require "util"

local M       = {}

M.decoration  = {
  borders = {
    inactive = util.h(palette.neutral[950]),
    active   = util.h(palette.neutral[900]),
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

    inactive = util.h(palette.neutral[900]),
  },

  foreground = util.h(palette.neutral[300]),
  background = util.h(palette.neutral[950]),
}

return M
