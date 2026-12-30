local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

print("Window rules carregadas!")

-- Janelas utilitárias flutuam
for _, r in ipairs({
    { "float-pavucontrol", "^(org.pulseaudio.pavucontrol|pavucontrol)$", 760, 520 },
    { "float-sysmon",      "^sysmon$",                                    1100, 700 },
    { "float-nm-editor",   "^(nm-connection-editor|blueman-manager)$",    700, 500 },
}) do
    hl.window_rule({ name = r[1], match = { class = r[2] }, float = true, center = true, size = { r[3], r[4] } })
end

hl.window_rule({ name = "float-dialogs", match = { title = "^(Open File|Save File|Save As|Choose.*|Confirm.*)$" }, float = true, center = true })

-- Steam escondida (ALT+F4) fica em special:steam; apps fixos em workspaces

-- Terminal dropdown (SUPER+CTRL+T)
hl.window_rule({
    name = "dropterm",
    match = { class = "^dropterm$" },
    workspace = "special:dropdown",
    float = true,
    animation = "slide top",
    size = "monitor_w*0.8 monitor_h*0.45",
    move = "monitor_w*0.1 32",
})
