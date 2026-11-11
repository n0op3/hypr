require("simple_mode")

local cfg = require("config")

-- Sharing
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd(cfg.screenshot_area))
hl.bind("SUPER + ALT + SHIFT + S", hl.dsp.exec_cmd(cfg.screenshot_edit))

-- Misc
hl.bind("SUPER + ALT + R", function()
    hl.dsp.exec_cmd("hyprctl reload")
    Notify("Config reloaded")
end)
hl.bind("SUPER + ALT + P", function()
    Toggle_simple_mode()
end)
hl.bind("SUPER + SHIFT + X", hl.dsp.exec_cmd("hyprpicker | tr -d '\n' | wl-copy"))
hl.bind("SUPER + ALT + SEMICOLON", hl.dsp.exec_cmd(cfg.screen_lock))
hl.bind("SUPER + SHIFT + SEMICOLON", hl.dsp.exec_cmd(cfg.logout_menu))
hl.bind("SUPER + RETURN", function()
    Terminal()
end)
hl.bind("SUPER + E", cfg.file_manager)
hl.bind("SUPER + CTRL + S", hl.dsp.exec_cmd("~/.config/hypr/scripts/anki_ss.sh"), { transparent = true })
hl.bind("SUPER + W", hl.dsp.exec_cmd(cfg.browser))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd(cfg.app_launcher))
hl.bind("SUPER + SHIFT + SPACE", hl.dsp.exec_cmd(cfg.config_switcher))
hl.bind("SUPER + SHIFT + P", hl.dsp.exec_cmd(cfg.pywal_switcher))
hl.bind("SUPER + SHIFT + U", hl.dsp.exec_cmd(cfg.layout_switcher))
hl.bind("SUPER + SHIFT + E", hl.dsp.exec_cmd(cfg.emoji_picker))
hl.bind("SUPER + PERIOD", hl.dsp.exec_cmd(cfg.symbol_picker))
hl.bind("SUPER + B", hl.dsp.exec_cmd(cfg.status_bar))
hl.bind("SUPER + ALT + N", function()
    Terminal("russ read", "floating")
end)
hl.bind("SUPER + SHIFT + T", function()
    Terminal("tuxedo ~/Documents/notes/todo.txt", "floating")
end)
hl.bind("CTRL + SUPER + V", cfg.clipboard)
hl.bind("SUPER + N", hl.dsp.exec_cmd(cfg.notification_center))
hl.bind("SUPER + F9", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_dnd.sh"))
hl.bind("SUPER + F10", hl.dsp.exec_cmd("~/.scripts/toggle_idle_inhibit.sh"))
hl.bind("SUPER + F11", hl.dsp.exec_cmd("~/.scripts/toggle_pywal.sh"))
hl.bind(
    "SUPER + F12",
    hl.dsp.exec_cmd(
        "systemctl is-active --quiet keyd.service && (systemctl stop keyd.service; notify-send keyd stopped) || (systemctl start keyd.service; notify-send keyd started)"
    )
)
hl.bind("SUPER + XF86Tools", hl.dsp.exec_cmd(cfg.toggle_bluelight_filter))
hl.bind("SUPER + ALT + W", hl.dsp.exec_cmd(cfg.widgets))

-- Zoom
hl.bind("SUPER + Z", Zoom)
hl.gesture({
    fingers = 2,
    direction = "pinch",
    mods = "SUPER",
    action = "cursor_zoom",
    mode = "live"
})
hl.bind("SUPER + mouse:276", function() Zoom(0.5) end)
hl.bind("SUPER + mouse:275", function() Zoom(-0.5) end)

-- Wallpaper keybinds
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("quickshell -c hyprquickpaper -n"))
hl.bind("SUPER + F5", hl.dsp.exec_cmd("~/.scripts/random_wallpaper.sh"))
hl.bind("SUPER + F6", hl.dsp.exec_cmd("~/.scripts/random_wallpaper_from_pic.re.sh"))
hl.bind("SUPER + F7", hl.dsp.exec_cmd("~/.scripts/toggle_wallpaper.sh"))
hl.bind("SUPER + F8", hl.dsp.exec_cmd("~/.scripts/save_wallpaper.sh"))

-- Focus
hl.bind("SUPER + H", hl.dsp.focus({ direction = "l" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "r" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "u" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "d" }))

hl.bind("SUPER + K", Layout_bind({ monocle = hl.dsp.layout("cycleprev") }))
hl.bind("SUPER + J", Layout_bind({ monocle = hl.dsp.layout("cyclenext") }))

-- Move
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "d" }))

-- Resize
hl.bind("SUPER + CTRL + H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + K", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + J", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })

-- Workspace toggles
hl.bind("SUPER + M", hl.dsp.workspace.toggle_special("special"))
hl.bind("SUPER + MINUS", hl.dsp.window.move({ workspace = "special", follow = false }))
hl.bind("SUPER + C", hl.dsp.window.center())

-- Workspaces
hl.bind("SUPER + R", hl.dsp.workspace.swap_monitors({ monitor1 = 0, monitor2 = 1 }))

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.gesture({
    fingers = 3,
    direction = "up",
    action = hl.plugin.gloview.toggle
})

hl.gesture({
    fingers = 3,
    direction = "down",
    action = hl.plugin.gloview.toggle
})

for i = 1, 10 do
    local bind = i
    if i == 10 then
        bind = 0
    end

    hl.bind("SUPER + " .. bind, hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. bind, hl.dsp.window.move({ workspace = i }))
    hl.bind("SUPER + ALT + " .. bind, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Windows
hl.bind("SUPER + T", hl.dsp.group.toggle())
hl.bind("SUPER + TAB", hl.dsp.group.next())
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("ALT + F4", hl.dsp.window.kill())
hl.bind("SUPER + SHIFT + Q", function()
    Shutdown()
end)
hl.bind("SUPER + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 2 }))
hl.bind("SUPER + ALT + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 0 }))
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("ALT + TAB", hl.dsp.exec_cmd(cfg.window_switcher))
hl.bind(
    "SUPER + S",
    Layout_bind({
        dwindle = hl.dsp.layout("togglesplit"),
        master = hl.dsp.layout("swapwithmaster")
    })
)
hl.bind(
    "SUPER + ALT + S",
    Layout_bind({
        dwindle = hl.dsp.layout("swapsplit"),
        master = hl.dsp.layout("orientationnext")
    })
)
hl.bind(
    "SUPER + TAB",
    Layout_bind({
        dwindle = hl.dsp.window.cycle_next(),
        monocle = hl.dsp.layout("cyclenext"),
        master = hl.dsp.layout("cyclenext")
    })
)
hl.bind("SUPER + P", function()
    if not hl.get_active_window().floating then
        Notify("Cannot pin a non-floating window")
        return
    end

    hl.dispatch(hl.dsp.window.pin())
    if hl.get_active_window().pinned then
        Notify("Window pinned")
    else
        Notify("Window unpinned")
    end
end)

-- Mouse
hl.bind("SUPER + mouse:272", hl.dsp.window.drag())
hl.bind("SUPER + mouse:273", hl.dsp.window.resize())

-- Media buttons
hl.bind(
    "XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%+"),
    { repeating = true, locked = true }
)
hl.bind(
    "XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),
    { repeating = true, locked = true }
)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true })

-- Discord passes
local vesktop = { window = "class:^(vesktop)$" }
hl.bind("CTRL + SHIFT + M", hl.dsp.pass(vesktop), { locked = true })
hl.bind("CTRL + SHIFT + D", hl.dsp.pass(vesktop), { locked = true })
