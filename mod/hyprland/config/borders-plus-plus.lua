-- Copyright: Banki <development@xbanki.me>
--            Licensed under the MIT License.
--            See LICENSE for details.

local theme = require "theme"
local util = require "util"

if util.plugin_loaded("borders-plus-plus") then
  hl.config({
    plugin = {
      borders_plus_plus = {
        col = { border_1 = theme.decoration.borders.inactive, },
        natural_rounding = false,
        border_size_1 = 1,
        add_borders = 1,
      }
    }
  })

  -- App: Discord
  hl.window_rule({
    match = { class = "discord" },
    ["borders-plus-plus:no_borders"] = true,
  })

  -- App: Zen Browser
  hl.window_rule({
    match = { class = "app.zen_browser.zen", },
    ["borders-plus-plus:no_borders"] = true,
  })

  -- App: Obsidian
  hl.window_rule({
    match = { class = "md.[Oo]bsidian.[Oo]bsidian", },
    ["borders-plus-plus:no_borders"] = true,
  })

  -- App: Steam
  hl.window_rule({
    match = { class = "^([Ss]team)$", },
    ["borders-plus-plus:no_borders"] = true,
  })

  hl.window_rule({
    match = { class = "^(steamwebhelper)$" },
    ["borders-plus-plus:no_borders"] = true,
  })

  hl.window_rule({
    match = { title = "^(Friends List)$" },
    ["borders-plus-plus:no_borders"] = true,
  })

  hl.window_rule({
    match = { title = "^(Steam Settings)$" },
    ["borders-plus-plus:no_borders"] = true,
  })

  -- Game: RuneScape
  hl.window_rule({
    match = { tag = "runescape-launcher", },
    ["borders-plus-plus:no_borders"] = true,
  })

  -- Game: THE FINALS
  hl.window_rule({
    match = { class = "^(steam_app_2073850)$" },
    ["borders-plus-plus:no_borders"] = true,
  })
end
