-- Hyprland config entry point (Lua).
--
-- Only three things happen here: package.path/scheme setup, merging the user
-- variables, and loading the modules under hyprland/.
--
-- Colours  -> hypr/scheme/current.lua (generated)
-- Params   -> hypr/variables.lua or caelestia/hypr-vars.lua
-- Keys     -> hypr/hyprland/keybinds.lua
-- Monitors -> caelestia/monitors/ or the hl.monitor call below

local home   = os.getenv("HOME")
local hypr   = home .. "/.config/hypr"
package.path = package.path .. ";" .. home .. "/.config/caelestia/?.lua"

-- Create the file if it does not exist yet (optionally with initial content)
local function maybe_create(file, content)
    local f = io.open(file)

    if f then
        f:close()
        return
    end

    f = io.open(file, "w")
    if f then
        if content then f:write(content) end
        f:close()
    end
end

-- Copy src to dst, but only if dst does not exist yet
local function maybe_copy(src, dst)
    local out = io.open(dst)
    if out then
        out:close()
        return
    end

    local input = io.open(src, "r")
    if not input then return end

    out = io.open(dst, "w")
    if out then
        out:write(input:read("*a"))
        out:close()
    end
    input:close()
end

-- Fall back to the default scheme when current.lua is missing
maybe_copy(hypr .. "/scheme/default.lua", hypr .. "/scheme/current.lua")

-- User variables: keys in hypr-vars.lua override the ones from variables.lua
maybe_create(home .. "/.config/caelestia/hypr-vars.lua", "return {}\n")
local overrides = require("hypr-vars")
if type(overrides) == "table" then
    local vars = require("variables")
    for k, v in pairs(overrides) do
        vars[k] = v
    end
end

-- Default monitor (per-monitor setup lives in ~/.config/caelestia/monitors/<output>/)
hl.monitor({
    output   = "DP-1",
    mode     = "1920x1080@165.00Hz",
    position = "auto",
    scale    = 1,
})

-- Modules; keybinds comes last so it can override bindings of the other modules
require("hyprland.env")
require("hyprland.general")
require("hyprland.input")
require("hyprland.misc")
require("hyprland.animations")
require("hyprland.decoration")
require("hyprland.group")
require("hyprland.execs")
require("hyprland.rules")
require("hyprland.gestures")
require("hyprland.keybinds")

-- User overrides: ~/.config/caelestia/hypr-user.lua is loaded last and may override anything above
require("hypr-user")
