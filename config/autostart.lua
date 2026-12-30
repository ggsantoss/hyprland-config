hl.on("hyprland.start", function()
    hl.exec_cmd(terminal)
    hl.exec_cmd("waybar")
    
    hl.exec_cmd(scratchPath .. "/wallpaper_reload.sh")
    
    hl.exec_cmd("greenclip daemon")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("wl-clip-persist --clipboard regular")
end)

print("Autostart configurado!")