# Rofi Themes

Minimal, glassmorphic themes for [Rofi](https://github.com/davatorium/rofi).

## Previews

### App Launcher
![App Launcher](assets/launcher.png)

### Power Menu
![Power Menu](assets/powermenu.png)

## What's Included

- **`launchers/`** — Translucent app launcher and file browser (`drun` and `filebrowser`) with an inline mode switcher (`Tab` / `Shift+Tab`).
- **`powermenus/`** — Fullscreen capsule-style power menu displaying system uptime and confirmation prompts for lock, suspend, logout, reboot, and shutdown.

## Dependencies

- **Rofi** (`2.1.2` or newer)
- **Compositor:** Any X11 compositor (e.g., Picom) or Wayland compositor for real transparency
- **Fonts:** [Inter](https://rsms.me/inter/) and [Symbols Nerd Font](https://www.nerdfonts.com/)
- **systemd:** Used by `powermenu.sh` (`systemctl`) to handle suspend, reboot, and shutdown *(swap for your init system's equivalents if needed)*
- **Optional script utilities** *(swap for your WM's equivalents as needed)*: `hyprlock`, `playerctl`

## Usage

1. Clone the repository:
   ```bash
   git clone [https://github.com/austinrojers/Rofi-Themes.git](https://github.com/austinrojers/Rofi-Themes.git) ~/.config/rofi
   ```

2. Update the theme path at the top of `launchers/launcher.sh` and `powermenus/powermenu.sh` (and adjust the lock/logout commands for your WM if needed), then make both scripts executable:
   ```bash
   chmod +x ~/.config/rofi/launchers/launcher.sh ~/.config/rofi/powermenus/powermenu.sh
   ```

3. Run them directly or bind them to your keyboard shortcuts:
   ```bash
   ~/.config/rofi/launchers/launcher.sh
   ~/.config/rofi/powermenus/powermenu.sh
   ```

### X11 / XWayland Window Mode for the App Launcher

In `launchers/launcher.sh`, keep `-x11` uncommented inside `rofi_args` to run the launcher as an X11/XWayland window in a Wayland session (enabling the DPI/width overrides and focus-loss watcher), or comment it out for a native Wayland layer-shell:

```bash
rofi_args=(
    -show drun
    -no-config
    -theme "${dir}/${theme}.rasi"
    -x11
)
```
