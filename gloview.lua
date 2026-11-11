hl.config({
    plugin = {
        gloview = {
            layout                    = "rows",
            strip_all_card            = true,
            scroll_switches_workspace = false,

            duration                  = 150,
            switch_duration           = 150,
            move_duration             = 150,

            key_left                  = "h",
            key_right                 = "l",
            key_up                    = "k",
            key_down                  = "j",

            show_special              = true,

            select_border_size        = 2,
            hover_border_size         = 2,
            strip_active_border_size  = 2,
            strip_hover_border_size   = 2,
            strip_band_color          = 0x00000000,
            blur                      = 0.9,
        },
    },
})
