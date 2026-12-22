-- hl.layer_rule({
--     name         = "okshell-blur",
--     match        = { namespace = [[\bokshell(?!-screenshot)\b[\w-]*]] },
--     blur         = true,
--     ignore_alpha = 0,
-- })

hl.layer_rule({
    name         = "okshell-blur2",
    match        = { namespace = "okshell-frame" },
    blur         = true,
    blur_popups  = true,
    xray         = true,
    ignore_alpha = 0.2,
}):set_enabled(true)
