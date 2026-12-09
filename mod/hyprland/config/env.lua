-- Copyright: Banki <development@xbanki.me>
--            Licensed under the MIT License.
--            See LICENSE for details.

local config = require "config"
local theme  = require "theme"

-- Global configuration
hl.config({
  decoration = {
    rounding_power = 4.0,
    rounding = 6,
  },

  -- Disable default background in favor of our own.
  misc = {
    disable_splash_rendering = true,
    disable_hyprland_logo = true,
    middle_click_paste = false,
  },

  -- Popups.
  ecosystem = {
    no_donation_nag = true,
    no_update_news = true,
  },

  general = {
    extend_border_grab_area = 16,
    resize_on_border = true,
    allow_tearing = true,
    border_size = 2,
    gaps_out = 8,
    gaps_in = 4,
  },

  -- Mouse & keyboard.
  input = {
    accel_profile = config.MOUSE.ACCELERATION_PROFILE,
    sensitivity = config.MOUSE.SENSITIVITY,
    kb_options = config.KEYBOARD.OPTIONS,
    kb_variant = config.KEYBOARD.VARIANT,
    kb_layout = config.KEYBOARD.LAYOUT,
  },

  -- XWayland
  xwayland = {
    force_zero_scaling = true,
  },
})

-- Monitors.
hl.monitor({
  output = "desc:BNQ BenQ GW2470 K9H02321SL0",
  mode = "preferred",
  position = "1920x0",
  scale = 1,
})

hl.monitor({
  output = "desc:Lenovo Group Limited R25f-30 URW12Z0R",
  position = "0x0",
  mode = "preferred",
  scale = 1,
})

-- Hyprbars functionality
if hl.plugin.hyprbars ~= nil then
  hl.config({
    plugin = {
      hyprbars = {
        on_double_click = "hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = \"maximized\", })'",
      },
    },
  })
end

-- Gaming rules.
if hl.plugin.csgo_vulkan_fix ~= nil then
  hl.config({
    plugin = {
      csgo_vulkan_fix = {
        fix_mouse = false,
      },
    },
  })

  hl.plugin.csgo_vulkan_fix.vkfix_app({ app = "cs2", w = 1440, h = 1080, })
end

hl.window_rule({
  name = "tearing-steam",
  match = { class = "^(steam_app_.*)$", },
  workspace = "name:primary",
  immediate = true,
})

hl.window_rule({
  name = "tearing-proton",
  match = { title = ".*\\.exe$", },
  workspace = "name:primary",
  immediate = true,
})

hl.window_rule({
  name = "tearing-gamescope",
  match = { class = "^(gamescope)$", },
  workspace = "name:primary",
  immediate = true,
})

-- Theming.
hl.config({
  general = {
    col = {
      inactive_border = theme.decoration.borders.inactive,
      active_border = theme.decoration.borders.active,
    },
  }
})
