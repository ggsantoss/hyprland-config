# Hyprland Lua Config

Modular **Hyprland** setup written in **Lua** (Hyprland 0.55+), on Arch/CachyOS.
Neutral graphite palette with one muted sage accent (`#8fa088`), few effects, compact bar.

## What is in here

| Part | Path | Notes |
| --- | --- | --- |
| Hyprland | `hyprland.lua`, `config/*.lua` | gaps, rounding, light blur, short animations, window rules |
| Keybindings | `config/keybindings/` | one file per area |
| Waybar | `config/waybar/` | 26px bar: workspaces, active window, media, clock, system pills, tray |
| Wofi | `config/wofi/` | launcher, power menu, wallpaper picker, clipboard history |
| Dunst | `config/dunst/dunstrc` | notifications |
| Kitty / btop / fastfetch | `kitty/`, `config/btop/`, `fastfetch/` | same palette; fastfetch picks a random anime ASCII logo (all 48x22) |
| Lock / idle | `hyprlock.conf`, `hypridle.conf` | need `hyprlock` and `hypridle` installed |
| Zsh | `zsh/.zshrc` | oh-my-zsh + powerlevel10k, lazy-loaded `ng` completion |
| Brave | `brave/brave-flags.conf` | runs under XWayland; native Wayland glitched on fullscreen |

## Highlights

- **Dropdown terminal** (`SUPER+CTRL+T`): slides in from under the bar, `Esc` hides it.
- **Focus mode** (`SUPER+F3`): pauses notifications and hides the bar.
- **Shortcut list** (`SUPER+F1`): wofi list built from the keybinding files.
- **Accent picker**: `scripts/themeselect.sh` rewrites the accent across Hyprland, Waybar, Wofi, Dunst and Kitty.
- **Game mode** (`SUPER+ALT+G`): turns off animations, blur and shadows.
- **Screenshot with editing** (`SUPER+CTRL+P`): needs `swappy`.

## Install

```bash
./install.sh
```

Or copy by hand: the repo root and `scripts/` go to `~/.config/hypr`, `config/waybar`, `config/wofi`,
`config/dunst`, `config/btop` to their folders in `~/.config`, plus `kitty/` and `fastfetch/`.

Video wallpapers (`*.mp4`) are heavy and git-ignored; put yours in `config/wallpapers/`.

## Dependencies

`hyprland waybar wofi dunst kitty mpvpaper grim slurp wl-clipboard cliphist playerctl jq fastfetch`
and optionally `swappy hyprlock hypridle hyprpicker brightnessctl`.
