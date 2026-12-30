hl.on("hyprland.start", function()
    -- perfis de workspace: 1 terminal, 2 navegador, 9 Discord
    hl.exec_cmd(terminal, { workspace = "1 silent" })
    hl.exec_cmd(browser, { workspace = "2 silent" })
    hl.exec_cmd(scratchPath .. "/discordlaunch.sh", { workspace = "9 silent" })
    hl.exec_cmd("waybar")
    
    hl.exec_cmd(scratchPath .. "/wallpaper_reload.sh")
    
    hl.exec_cmd(scratchPath .. "/wallpaper_daemon.sh")

    hl.exec_cmd("greenclip daemon")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("wl-clip-persist --clipboard regular")
end)

print("Autostart configurado!")