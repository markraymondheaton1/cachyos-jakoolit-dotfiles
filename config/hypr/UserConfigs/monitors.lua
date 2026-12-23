hl.monitor({
    output = "HDMI-A-1",
    mode = "3840x2160@60",
    position = "0x0",
    scale = 1.5,
})

hl.monitor({
    output = "HDMI-A-2",
    mode = "3840x2160@60",
    position = "0x0",
    scale = 1.5,
    mirror = "HDMI-A-1",
})

hl.monitor({
    output = "DP-3",
    mode = "3840x2160@60",
    position = "0x1440",
    scale = 1.5,
    bitdepth = 10,
    supports_hdr = 1,
    cm = "hdr",
    sdr_eotf = "srgb",
    sdrbrightness = 1.35,
    sdrsaturation = 1.35,
})
