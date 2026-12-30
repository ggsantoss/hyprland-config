-- Aparência: Catppuccin Mocha (mauve -> blue), blur, sombras e animações suaves
hl.config({
    general = {
        gaps_in  = 2,
        gaps_out = 6,

        border_size = 2,

        col = {
            active_border   = "rgba(c6a0f6ee)",
            inactive_border = "rgba(2a2a2aaa)",
        },

        resize_on_border = true,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 4,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        dim_inactive = true,
        dim_strength = 0.05,

        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 3,
            color        = 0x88000000,
        },

        blur = {
            enabled   = true,
            size      = 6,
            passes    = 3,
            vibrancy  = 0.17,
            noise     = 0.02,
            brightness = 0.95,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        disable_splash_rendering = true,
    },
})

-- ---- ANIMAÇÕES ----
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.curve("quick",        { type = "bezier", points = { {0.15, 0}, {0.1, 1}  } })

hl.animation({ leaf = "global",     enabled = true, speed = 6,   bezier = "default" })
hl.animation({ leaf = "border",     enabled = true, speed = 4,   bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 3,   bezier = "easeOutQuint", style = "popin 94%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2,   bezier = "quick",        style = "popin 94%" })
hl.animation({ leaf = "windowsMove",enabled = true, speed = 3,   bezier = "easeOutQuint" })
hl.animation({ leaf = "fade",       enabled = true, speed = 2.5, bezier = "quick" })
hl.animation({ leaf = "layers",     enabled = true, speed = 3,   bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3,   bezier = "easeOutQuint", style = "fade" })

-- ---- BLUR NAS LAYERS (waybar, wofi, notificações) ----
for _, ns in ipairs({ "waybar", "wofi", "dunst", "hyprlauncher" }) do
    hl.layer_rule({
        name  = "blur-" .. ns,
        match = { namespace = "^" .. ns .. "$" },
        blur  = true,
        ignore_alpha = 0.2,
    })
end

print("Configurações visuais carregadas!")
