-- Hyprland (Lua) config -- restored setup

local terminal = "foot"

-- software rendering for apps (VirtualBox). Delete this line on real hardware.
hl.env("LIBGL_ALWAYS_SOFTWARE", "1")

hl.config({
    input = {
        kb_layout = "it",
    },
    general = {
        gaps_in = 0,
        gaps_out = 0,
        border_size = 1,
    },
    decoration = {
        rounding = 10,
        -- blur is heavy on software rendering; set enabled = true to try it
        blur = { enabled = false, size = 6, passes = 2 },
    },
})

-- follows the VM window size (needs VBoxDRMClient running in the guest)
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

hl.layer_rule({ match = { namespace = "waybar" }, name = "waybar-blur", blur = true, ignore_alpha = 0 })
hl.layer_rule({ match = { namespace = "rofi" },   name = "rofi-blur",   blur = true, ignore_alpha = 0 })

-- autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("systemctl --user start mpd")
    hl.exec_cmd("/home/dev/.config/hypr/wallpaper-start.sh")
    hl.exec_cmd("VBoxClient --clipboard")
    hl.exec_cmd("VBoxClient --draganddrop")
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-- same binds on SUPER and ALT (the Windows key often never reaches a VM)
for _, mod in ipairs({ "SUPER", "ALT" }) do
    -- core
    hl.bind(mod .. " + Q", hl.dsp.exec_cmd(terminal))
    hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(terminal))
    hl.bind(mod .. " + C", hl.dsp.window.close())
    hl.bind(mod .. " + M", hl.dsp.exit())
    hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
    hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
    hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

    -- apps
    hl.bind(mod .. " + R", hl.dsp.exec_cmd("rofi -show drun"))
    hl.bind(mod .. " + E", hl.dsp.exec_cmd("foot yazi"))
    hl.bind(mod .. " + B", hl.dsp.exec_cmd("brave"))
    hl.bind(mod .. " + P", hl.dsp.exec_cmd("foot rmpc"))
    hl.bind(mod .. " + K", hl.dsp.exec_cmd("antigravity-ide --ozone-platform-hint=auto --disable-gpu"))

    -- utilities
    hl.bind(mod .. " + V", hl.dsp.exec_cmd("/home/dev/.config/hypr/clipboard.sh"))
    hl.bind(mod .. " + N", hl.dsp.exec_cmd("swaync-client -t -sw"))
    hl.bind(mod .. " + L", hl.dsp.exec_cmd("hyprlock"))
    hl.bind(mod .. " + S", hl.dsp.exec_cmd("hyprshot -m region"))
    hl.bind(mod .. " + T", hl.dsp.exec_cmd("/home/dev/.config/hypr/theme-menu.sh"))

    -- workspaces
    for i = 1, 10 do
        local key = i % 10
        hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
        hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    end
    hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
end

-- load active theme overrides (teal, dragon, dinosaur)
pcall(dofile, "/home/dev/.config/hypr/theme.lua")
