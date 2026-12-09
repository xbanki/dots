-- Copyright: Banki <development@xbanki.me>
--            Licensed under the MIT License.
--            See LICENSE for details.

local M = {}

M.SUPER_KEY = "SUPER"

-- Concatenates a variable number of "segments" into a single Hyprland keybind.
--
---@param  ... any    Any type segment, that must resolve to a string.
---@return     string
function M.b(...)
  local sep = " + "
  return M.SUPER_KEY .. sep .. table.concat({ ... }, sep)
end

-- Prepends a hash on a string. Intended for recovering HEX colors from hashless strings.
--
---@param  color string String, or color, which to prepend the hash character to.
---@return       string
function M.h(color)
  return "#" .. color
end

-- Searches the loaded Hyprland plugins list to check if plugin with `name` exists.
--
---@param  name string  Name of the plugin which to check.
---@return      boolean
function M.plugin_loaded(name)
  for _, v in pairs(hl.get_loaded_plugins()) do
    if v.name == name then return true end
  end

  return false
end

return M
