local mainMod = "SUPER"

-- ---- APPS ----
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("wofi --show drun --style ~/.config/wofi/apps_style.css --conf ~/.config/wofi/wofi_apps.conf"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd('grim -g "$(slurp)" - | tee ~/Imagens/$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy'))
-- Cliphist com style
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu --style ~/.config/wofi/cliphist_style.css --conf ~/.config/wofi/cliphist.conf | cliphist decode | wl-copy"))

print("Keybindings de apps carregados!")