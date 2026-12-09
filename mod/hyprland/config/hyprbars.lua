local theme = require "theme"
local util  = require "util"

if util.plugin_loaded("hyprbars") then
  hl.config({
    plugin = {
      hyprbars = {
        inactive_button_color = theme.decoration.buttons.inactive,
        col = { text = theme.decoration.foreground },
        bar_color = theme.decoration.background,
        bar_precedence_over_border = false,
        bar_part_of_window = true,
        bar_button_padding = 4,
        icon_on_hover = true,
        bar_text_size = 14,
        bar_padding = 8,
        bar_height = 28,
        bar_blur = true,
      }
    }
  })

  hl.plugin.hyprbars.add_button({
    action = "hyprctl dispatch 'hl.dsp.window.close()'",
    bg_color = theme.decoration.buttons.close.background,
    fg_color = theme.decoration.buttons.close.foreground,
    icon = " ",
    size = 14,
  })

  hl.plugin.hyprbars.add_button({
    action = "hyprctl eval 'hl.dispatch(require(\"monitors\").bind_window_hide())'",
    bg_color = theme.decoration.buttons.minimize.background,
    fg_color = theme.decoration.buttons.minimize.foreground,
    icon = "",
    size = 14,
  })

  hl.plugin.hyprbars.add_button({
    action = "hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = \"fullscreen\", action = \"set\" })'",
    bg_color = theme.decoration.buttons.maximize.background,
    fg_color = theme.decoration.buttons.maximize.foreground,
    icon = "󰘖",
    size = 14,
  })

  -- App: Discord
  hl.window_rule({
    match = { class = "discord" },
    ["hyprbars:no_bar"] = "true",
  })

  -- App: Zen Browser
  hl.window_rule({
    match = { class = "app.zen_browser.zen", },
    ["hyprbars:no_bar"] = "true",
  })

  -- App: Obsidian
  hl.window_rule({
    match = { class = "md.[Oo]bsidian.[Oo]bsidian", },
    ["hyprbars:no_bar"] = "true",
  })

  -- App: Steam
  hl.window_rule({
    match = { class = "^([Ss]team)$", },
    ["hyprbars:no_bar"] = "true",
  })

  hl.window_rule({
    match = { class = "^(steamwebhelper)$" },
    ["hyprbars:no_bar"] = "true",
  })

  hl.window_rule({
    match = { title = "^(Friends List)$" },
    ["hyprbars:no_bar"] = "true",
  })

  hl.window_rule({
    match = { title = "^(Steam Settings)$" },
    ["hyprbars:no_bar"] = "true",
  })

  hl.window_rule({
    match = { tag = "runescape-launcher", },
    ["hyprbars:no_bar"] = "true",
  })
end
