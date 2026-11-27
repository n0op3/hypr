hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

hl.config({
    render = {
        cm_auto_hdr = false,
        direct_scanout = 0
    }
})
