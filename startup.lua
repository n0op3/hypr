require("utils")

local cfg = require("config")

hl.on("hyprland.start", function()
    -- WARNING: VERY IMPORTANT! Without this, no env vars will be set.
    hl.exec_cmd("dbus-update-activation-environment --all --systemd")

    -- Misc
    hl.exec_cmd("rfkill unblock all")
    hl.exec_cmd(cfg.polkit_agent)
    hl.exec_cmd("echo pl > /tmp/kb_layout")
    hl.exec_cmd(cfg.bluelight_filter)
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")

    -- Daemons
    hl.exec_cmd(os.getenv("HOME") .. "/.scripts/notify_when_battery_reaches.sh 20")
    hl.exec_cmd(cfg.notification_daemon)
    hl.exec_cmd(cfg.status_bar)
    hl.exec_cmd(cfg.osd)
    hl.exec_cmd("kdeconnect-indicator")
    hl.exec_cmd("kdeconnectd")
    hl.exec_cmd("xsettingsd")
    hl.exec_cmd("xembedsniproxy")
    hl.exec_cmd("clipse -listen")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("otd-daemon")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("fcitx5")
    hl.exec_cmd("wpctl set-volume -l 1.0")
    hl.exec_cmd(
        "pywalfox install --manifest-path ~/.mozilla/native-messaging-hosts \
                 --profile-path  ~/.config/librewolf/librewolf; pywalfox start"
    )
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("bluetooth off")
    hl.exec_cmd("qs -c launcher")
    hl.exec_cmd("sleep 2; aw-qt")
    hl.exec_cmd("sleep 2; awatcher")

    -- Messengers
    hl.exec_cmd("signal-desktop --start-in-tray")
    hl.exec_cmd("sleep 2; vesktop --start-minimized")
    hl.exec_cmd("flatpak run com.github.vladimiry.ElectronMail")
    hl.exec_cmd("element-desktop --hidden")
end)
