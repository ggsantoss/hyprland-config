#!/bin/zsh
# SUPER+F1: lista os atalhos (lidos dos arquivos Lua)
python3 - <<'PY' | wofi -c ~/.config/wofi/wofi_apps.conf -s ~/.config/wofi/apps_style.css --dmenu -i --prompt "Atalhos" >/dev/null
import re,glob,os
M={'mainMod':'SUPER','ctrl':'CTRL','alt':'ALT'}
for f in sorted(glob.glob(os.path.expanduser('~/.config/hypr/config/keybindings/*.lua'))):
    for l in open(f):
        m=re.match(r'\s*hl\.bind\((.*?),\s*hl\.dsp\.(.*)\)\s*(?:,\s*\{.*\})?\s*$',l)
        if not m: continue
        k=re.sub(r'\bmainMod\b|\bctrl\b|\balt\b',lambda x:M[x.group()],m.group(1)).replace('" .. "','').replace('"','').replace(' .. ','')
        a=m.group(2)
        a=re.sub(r'^exec_cmd\(|\)$','',a.strip()).replace('scratchPath .. "/','').replace('"','')
        a=re.sub(r'pkill -x rofi \|\| \.\. ','',a).strip(' )')
        for pat,name in [('keyboardswitch','Trocar layout do teclado'),('keybinds_hint','Mostrar atalhos'),('animations','Animações'),('gamemode','Modo jogo'),('swwwallpaper.sh -n','Próximo wallpaper'),('swwwallpaper.sh -p','Wallpaper anterior'),('wbarconfgen.sh n','Próxima cor de acento'),('wbarconfgen.sh p','Cor de acento anterior'),('wallbashtoggle','Modo leve'),('themeselect','Escolher cor de acento'),('rofiselect','Layout do launcher'),('themestyle','Tamanho da barra'),('swwwallselect','Escolher wallpaper'),('windowpin','Fixar janela'),('logoutlaunch','Menu de energia'),('sysmonlaunch','Monitor do sistema'),('rofilaunch.sh d','Launcher de apps'),('rofilaunch.sh w','Lista de janelas'),('rofilaunch.sh f','Buscar arquivos'),('dontkillsteam','Fechar janela (Steam vai pro scratchpad)'),('wallpaper_reload','Menu de wallpaper'),('grim','Captura de tela'),('cliphist','Histórico da área de transferência'),('wofi --show drun','Launcher de apps'),('terminal','Terminal'),('browser','Navegador'),('fileManager','Gerenciador de arquivos')]:
            if pat in a: a=name; break
        k=k.replace(' slash',' /')
        print(f'{k:<34} {a}')
print('SUPER + 1..0'.ljust(34),'workspace 1-10  (SHIFT: mover janela)')
PY
