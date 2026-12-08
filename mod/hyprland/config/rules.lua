-- Copyright: Banki <development@xbanki.me>
--            Licensed under the MIT License.
--            See LICENSE for details.

-- App: Discord
hl.window_rule({
  match = { class = "discord" },
  ["borders-plus-plus:no_borders"] = true,
  ["hyprbars:no_bar"] = "true",
  border_size = 0,
})

-- App: Zen Browser
hl.window_rule({
  match = { class = "app.zen_browser.zen", },
  ["borders-plus-plus:no_borders"] = true,
  ["hyprbars:no_bar"] = "true",
  border_size = 0,
  rounding = 8,
})

-- App: Obsidian
hl.window_rule({
  match = { class = "md.[Oo]bsidian.[Oo]bsidian", },
  ["borders-plus-plus:no_borders"] = true,
  ["hyprbars:no_bar"] = "true",
  border_size = 0,
})

-- App: Steam
hl.window_rule({
  match = { class = "^([Ss]team)$", },
  ["borders-plus-plus:no_borders"] = true,
  ["hyprbars:no_bar"] = "true",
  border_size = 0,
  rounding = 0,
})

hl.window_rule({
  match = { class = "^(steamwebhelper)$" },
  ["borders-plus-plus:no_borders"] = true,
  ["hyprbars:no_bar"] = "true",
  border_size = 0,
  rounding = 0,
})

hl.window_rule({
  match = { title = "^(Friends List)$" },
  ["borders-plus-plus:no_borders"] = true,
  ["hyprbars:no_bar"] = "true",
  border_size = 0,
  rounding = 0,
  float = true,
})

hl.window_rule({
  match = { title = "^(Steam Settings)$" },
  ["borders-plus-plus:no_borders"] = true,
  ["hyprbars:no_bar"] = "true",
  border_size = 0,
  rounding = 0,
  float = true,
})

-- Game: RuneScape
hl.on("window.open", function(window)
  if window.initial_title ~= "RuneScape" then return end

  local file = io.open("/proc/" .. tostring(window.pid) .. "/cmdline", "rb")
  if not file then return end

  local cmdline = file:read("*a")
  file:close()

  if not cmdline then return end

  if cmdline:gsub("%z", " "):find("RuneScape.exe", 1, true) then
    hl.dispatch(hl.dsp.window.tag({
      tag = "+runescape-launcher",
      window = window,
    }))
  end
end)

hl.window_rule({
  match = { tag = "runescape-launcher", },
  ["borders-plus-plus:no_borders"] = true,
  ["hyprbars:no_bar"] = "true",
  border_size = 0,
  center = true,
  float = true,
})
