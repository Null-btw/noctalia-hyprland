-- Monochrome, terminal-style look for Hyprland 0.55+
-- Save as ~/.config/hypr/appearance.lua and add this to hyprland.lua:
--   require("appearance")
-- (or paste it into hyprland.lua, replacing your existing general/decoration/animations blocks)

hl.config({
    general = {
        gaps_in     = 2,
        gaps_out    = 0,
        border_size = 1,
        col = {
            active_border   = "rgba(ffffffff)", -- white
            inactive_border = "rgba(404040ff)", -- dark grey
        },
        resize_on_border = true,
    },

    decoration = {
        rounding       = 0,     -- square corners
        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        shadow = { enabled = false },
        blur   = { enabled = false },
    },

    -- No animations: windows snap instantly like a terminal
    animations = {
        enabled =true,        
    },

    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        background_color         = 0xff000000, -- black
    },
})
-- ~/.config/hypr/hyprland.lua  (Hyprland >= 0.55)
-- "Shark" rice: light #f3f3f3 surfaces, charcoal #333 text, pink #d9698b accent

local home     = os.getenv("HOME")
local mainMod  = "SUPER"
local terminal = "kitty"
local launcher = "fuzzel"

local pink     = "rgba(d9698bff)"
local mauve    = "rgba(a0687aff)"
local charcoal = "rgba(333333ff)"

