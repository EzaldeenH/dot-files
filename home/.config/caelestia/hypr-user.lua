-- Monitors
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "preferred",
    position = "auto-left",
    scale    = 1,
})

-- LG FHD (24", 120Hz, VRR 48-120Hz). Matched by description, not port, so
-- other monitors plugged into HDMI-A-1 keep the generic 60Hz/no-VRR rule above.
hl.monitor({
    output   = "desc:LG Electronics LG FHD 509BNCT27443",
    mode     = "1920x1080@120",
    position = "auto-right",
    scale    = 1,
    vrr      = 1,
})

hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "0x0",
    scale    = 1,
})

-- Keyboard: English + Arabic, Alt+Shift to switch
hl.config({
    input = {
        kb_layout  = "us,ara",
        kb_options = "grp:alt_shift_toggle",
    },
})
