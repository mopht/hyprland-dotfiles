# hyprland-dotfiles

Personal Hyprland config ([caelestia](https://github.com/caelestia-dots/caelestia) style, written in Lua).
`hyprland.lua` is the entry point; everything else is split into per-feature modules under `hyprland/`,
with all tunables in `variables.lua`.

Run `hyprctl reload` after editing.

<!-- drop a screenshot in here:
![screenshot](assets/screenshot.png)
-->

## Requirements

- Hyprland with Lua config support (developed against 0.56)
- [caelestia](https://github.com/caelestia-dots/caelestia) - the shell and its `caelestia` CLI back the
  launcher, sidebar, session menu, clipboard and emoji pickers, screenshots/recording, brightness,
  media keys and the special-workspace toggles
- apps used by the keybinds: `kitty`, `zen-beta`, `neovide`, `nautilus`, `pavucontrol`
- helpers: `fuzzel`, `hyprpicker`, `cliphist`, `ydotool`, `wpctl` (wireplumber), `fcitx5`, `trash-empty`
- visual bits: `JetBrains Mono NF` (groupbar), `Bibata-Modern-Classic` cursor, `QT_QPA_PLATFORMTHEME=qtengine`

## Installation

This repo only holds the `~/.config/hypr` part of the setup; the shell config (`hypr-vars.lua`,
`hypr-user.lua`, `shell.json`, `monitors/`) lives in `~/.config/caelestia` and comes from caelestia itself.

```sh
git clone https://github.com/mopht/hyprland-dotfiles.git ~/.config/hypr
```

If `~/.config/hypr` already exists, clone somewhere else and copy the files over. Then point the
defaults at your machine and reload:

1. `variables.lua` - apps, gaps, blur, keybind combos (or override individual keys in
   `~/.config/caelestia/hypr-vars.lua`)
2. `hyprland.lua` - the `hl.monitor` block (output name / mode / scale)
3. `hyprland/execs.lua` - the commands you want at startup
4. `hyprctl reload`

## Layout

```
~/.config/hypr/
├── hyprland.lua          # entry point: paths, user variables, modules, monitor
├── variables.lua         # every tunable (gaps / blur / rounding / keys ...)
├── hyprland/
│   ├── env.lua           # environment variables
│   ├── general.lua       # layout, gaps, borders (currently the scrolling layout)
│   ├── input.lua         # keyboard, touchpad
│   ├── misc.lua          # misc
│   ├── animations.lua    # animation curves and speeds
│   ├── decoration.lua    # blur / shadow / rounding
│   ├── group.lua         # window group (groupbar) colours
│   ├── rules.lua         # window / workspace / layer rules
│   ├── gestures.lua      # touchpad gestures
│   ├── execs.lua         # commands run on startup + window size listeners
│   ├── functions.lua     # deprecated shim, can be deleted
│   └── keybinds.lua      # all key bindings
├── scheme/
│   ├── current.lua       # active colours (falls back to default.lua when missing)
│   └── default.lua       # default colours
└── utils/
    ├── functions.lua     # helpers: workspace switching, window resize, special workspace toggle
    └── json.lua          # rxi/json.lua

~/.config/caelestia/
├── hypr-vars.lua         # overrides the matching keys in variables.lua (put your own changes here)
├── hypr-user.lua         # arbitrary Lua overrides, loaded last, can override anything
├── shell.json            # caelestia shell settings
└── monitors/<output>/    # per-monitor shell layout
```

## Where to change what

| What | Where |
| --- | --- |
| gaps / opacity / rounding / blur / shadow / cursor | `variables.lua` or `caelestia/hypr-vars.lua` |
| keybind actions | `hyprland/keybinds.lua` |
| keybind combos | the `kb*` entries in `variables.lua` |
| animations | `hyprland/animations.lua` |
| monitor resolution / refresh rate | `hl.monitor` in `hyprland.lua` |
| startup commands | `hyprland/execs.lua` |
| window rules (floating, special workspaces, rounding ...) | `hyprland/rules.lua` |
| colours | `scheme/current.lua` |

Load order: `hyprland.lua` -> `hyprland/*.lua` (`keybinds` last, so later binds win) -> `caelestia/hypr-user.lua`.

## Keybindings

### Apps

| Key | Action |
| --- | --- |
| `SUPER + SUPER_L` | launcher (caelestia) |
| `SUPER + Q` | terminal (kitty) |
| `SUPER + W` | browser (zen-beta) |
| `SUPER + E` | file manager (nautilus) |
| `SUPER + P` | editor (neovide) - see "Known issues" 1 |
| `CTRL + ALT + V` | volume (pavucontrol) |
| `SUPER + V` / `SUPER + ALT + V` | clipboard / clipboard (delete mode) |
| `SUPER + Period` | emoji picker |
| `CTRL + SHIFT + ALT + V` | type out the first clipboard entry |
| `CTRL + ALT + Delete` | session menu (caelestia session) |
| `SUPER + N` | sidebar |
| `SUPER + K` | ~~panels, caelestia:showall~~ (taken over by focus, see "Known issues" 2) |

### Windows

| Key | Action |
| --- | --- |
| `SUPER + H/J/K/L`, `SUPER + arrows` | focus in that direction |
| `SUPER + SHIFT + arrows` | move the window in that direction |
| `SUPER + -` / `SUPER + =` | shrink / grow the window horizontally |
| `SUPER + SHIFT + -` / `SUPER + SHIFT + =` | shrink / grow the window vertically |
| `SUPER + ALT + arrows` | same as above, arrow-key version |
| `SUPER + Z` / `SUPER + drag LMB` | drag the window with the mouse |
| `SUPER + X` / `SUPER + drag RMB` | resize the window with the mouse |
| `SUPER + D` | fullscreen |
| `SUPER + F` | maximize (bordered fullscreen) |
| `SUPER + ALT + Space` | toggle floating |
| `SUPER + C` | close window |
| `SUPER + ALT + Backslash` | picture-in-picture (float to the bottom right and pin) |
| `CTRL + SUPER + Backslash` | center window |
| `CTRL + SUPER + ALT + Backslash` | resize to 55% x 70% of the screen |

### Layout (scrolling / dwindle)

| Key | Action |
| --- | --- |
| `SUPER + SHIFT + H/J/K/L` | move the window around in the scrolling layout: H/L swap the column with its left/right neighbour, K/J move it relative to the previous/next column (no effect in dwindle) |
| `SUPER + Backslash` | toggle between the scrolling and dwindle layouts |

The HJKL binds send layout messages: `hl.dsp.layout("swapcol l")` / `hl.dsp.layout("swapcol r")`, and
`hl.dsp.layout("consume_or_expel prev")` / `hl.dsp.layout("consume_or_expel next")`.
The layout toggle uses `hl.config({ general = { layout = ... } })`; `hyprland/general.lua` starts on
`scrolling` and the toggle is runtime only, so `hyprctl reload` puts you back on scrolling.

### Workspaces

| Key | Action |
| --- | --- |
| `SUPER + 1..9,0` | switch to workspace 1..10 |
| `SUPER + ALT + 1..9,0` | move the window to workspace 1..10 |
| `CTRL + SUPER + 1..9,0` | jump to the same row of workspace group N |
| `CTRL + SUPER + ALT + 1..9,0` | move the window to workspace group N |
| `CTRL + SUPER + Left` / `Right` | previous / next workspace |
| `SUPER + PageUp/PageDown`, `SUPER + scroll` | previous / next workspace |
| `SUPER + ALT + PageUp/PageDown`, `SUPER + ALT + scroll` | move the window to the previous / next workspace |
| `CTRL + SUPER + SHIFT + Left` / `Right` | move the window to the previous / next workspace |

### Window groups

| Key | Action |
| --- | --- |
| `ALT + TAB` | next window in the group |
| `SHIFT + ALT + TAB` | previous window in the group |
| `CTRL + ALT + TAB` / `CTRL + SHIFT + ALT + TAB` | next / previous group |
| `SUPER + ,` | toggle (create / remove) a group |
| `SUPER + U` | move the window out of the group |
| `SUPER + SHIFT + ,` | lock the current group |

### Special workspaces

| Key | Action |
| --- | --- |
| `SUPER + S` | toggle `special` |
| `CTRL + SHIFT + Escape` | system monitor (btop) |
| `SUPER + M` | music (spotify and friends) |
| `SUPER + B` | communication (discord / whatsapp) |
| `SUPER + R` | todos (Todoist) |
| `CTRL + SUPER + SHIFT + Up` / `SUPER + ALT + S` | move the window to `special` |
| `CTRL + SUPER + SHIFT + Down` | move the window back to a normal workspace |

### Media / volume / brightness

| Key | Action |
| --- | --- |
| `XF86AudioPlay` / `XF86AudioPause` / `CTRL + SUPER + Space` | play / pause |
| `XF86AudioNext` / `CTRL + SUPER + =` | next track |
| `XF86AudioPrev` / `CTRL + SUPER + -` | previous track |
| `XF86AudioStop` | stop |
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | volume +/-2 |
| `XF86AudioMute` / `SUPER + SHIFT + M` | mute |
| `XF86AudioMicMute` | mute the microphone |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | brightness |

### Screenshots / recording / system

| Key | Action |
| --- | --- |
| `Print` | screenshot (caelestia screenshot) |
| `SUPER + SHIFT + S` / `SUPER + SHIFT + ALT + S` | frozen screenshot / screenshot |
| `SUPER + ALT + R` / `CTRL + ALT + R` / `SUPER + SHIFT + ALT + R` | record (region / full screen / re-record) |
| `SUPER + SHIFT + C` | colour picker (hyprpicker) |
| `SUPER + SHIFT + ALT + L` | lock the screen |
| `SUPER + ALT + L` | restart the shell and lock |
| `SUPER + CTRL + L` | suspend |
| `CTRL + ALT + C` | clear notifications |
| `CTRL + SUPER + SHIFT + R` / `CTRL + SUPER + ALT + R` | kill / restart the caelestia shell |
| `SUPER + ALT + F12` | test notification |

### Touchpad gestures

| Gesture | Action |
| --- | --- |
| four fingers left / right | switch workspace |
| three fingers up | show the `special` workspace |
| three fingers down | toggle special workspace (`caelestia toggle specialws`) |
| four fingers down | suspend |

## Notes

- `SUPER + P` opens the editor (`neovide`); window pinning is not bound. Add
  `hl.bind("SUPER + ALT + P", hl.dsp.window.pin())` if you want it.
- `SUPER + K` is "focus up" (vim style), so caelestia's `showall` is left unbound - the bind is commented
  out in `keybinds.lua`, with `kbShowPanels` still defined in `variables.lua`.
- Lock is `SUPER + SHIFT + ALT + L`, sleep is `SUPER + CTRL + L`.
- Relative resizes (`SUPER + -`, `SUPER + =`, ...) go through `utils/functions.lua`, which computes the
  size on key press instead of at config load time.
- The layout toggle only lasts until the next reload: `hyprland/general.lua` sets `scrolling` on load.
- `~/.config/caelestia/hypr-user.lua` is required last by `hyprland.lua`, so it can override anything.

## Credits

- [caelestia](https://github.com/caelestia-dots/caelestia) - this config started from its Hyprland setup, and
  the shell (`caelestia` / quickshell) is what most of the keybinds talk to.
- [rxi/json.lua](https://github.com/rxi/json.lua) - vendored as `utils/json.lua` (MIT).
- `scheme/` is generated from the current wallpaper by caelestia.

