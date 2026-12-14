# Rofi Themes

Minimal, glassmorphic theme suite for [Rofi](https://github.com/davatorium/rofi).

## Previews

### App Launcher

X11/XWayland window: 
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/fd4ba6f4-a98b-4646-a197-58fc84925f95" />

Wayland layer-shell:
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/fc96d66c-42e0-4fb0-8406-3ef21808e6f5" />

### Power Menu

Options screen:
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/18cd28ed-ca48-4bfe-86f9-1a42fa8de2e9" />

Confirmation screen:
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/0918bde7-e3c8-4fa0-a3b8-daefa9e61050" />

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

## Credits

Inspired by [adi1090x/rofi](https://github.com/adi1090x/rofi) for the styles and script structure.

## License

Distributed under the [MPL-2.0 License](LICENSE). See `LICENSE` for more information.
