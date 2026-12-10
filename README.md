# Arch Linux + Hyprland Dotfiles

Handcrafted, lightweight desktop configuration built from scratch—no pre-made dotfiles cloned.
Designed for keyboard-driven productivity on resource-constrained hardware.

## Hardware & System Baseline
- **Laptop:** Dell Inspiron 3584 (`1366x768`)
- **CPU / GPU:** Intel Core i3-7020U (2C/4T) + Intel HD Graphics 620
- **Memory:** 4 GB RAM + 4 GB `zram` compressed swap
- **OS / Kernel:** Arch Linux (`linux-lts`) — dual-booted via GRUB
- **Compositor:** Hyprland `0.57.2` (native Lua configuration)

## Desktop Stack
| Role | Tool | Why |
| :--- | :--- | :--- |
| Compositor | Hyprland (Lua) | Modular config with `theme.lua` + `modules/` |
| Status Bar | Waybar | Custom Catppuccin Mocha pills (CPU, RAM GB+%, backlight, audio, battery) |
| Terminal | Kitty (`bash`) | Minimal 15-line config with Catppuccin Mocha |
| Launcher / Menu | Fuzzel | Ultra-light Wayland launcher + custom power menu (`--dmenu`) |
| Notifications | Mako | Low-RAM Wayland notification daemon |
| Wallpaper | swaybg | Static wallpaper rendering with minimal memory footprint |
| Screenshots | `grim` + `slurp` + `wl-clipboard` | Saves PNGs & copies straight to clipboard |
| Clipboard | `cliphist` + `fuzzel` | Searchable Wayland clipboard history |
| Lock & Idle | `hyprlock` + `hypridle` | Catppuccin lock screen + staged auto-dim/sleep |
| Shell | Bash (`.bashrc`) | Pure-Bash Git branch prompt + aliases |

## Resource Optimizations
- Disabled Hyprland `blur` and `shadow` to reduce Intel HD 620 memory bandwidth & battery drain.
- Reduced `gaps_out` (`8`) and `gaps_in` (`4`) to maximize usable workspace on `1366x768`.
- Solid Kitty background (`background_opacity 1.0`) to avoid unnecessary compositor transparency passes.
- Light Waybar polling intervals (`5s` CPU/RAM, `10s` network).

## Keybindings
| Shortcut | Action |
| :--- | :--- |
| `SUPER + Q` | Open Kitty terminal |
| `SUPER + B` | Launch Brave browser |
| `SUPER + E` | Open Dolphin file manager |
| `SUPER + R` | Open Fuzzel app launcher |
| `SUPER + C` | Close focused window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + V` | Toggle floating mode |
| `SUPER + [1-0]` | Switch workspace (`+ SHIFT` moves window) |
| `SUPER + S` | Toggle scratchpad (`+ SHIFT` moves window) |
| `ALT + F4` | Custom Fuzzel power menu (`Shutdown` / `Suspend` / `Reboot` / `Logout`) |
| `Print` / `SUPER + Print` | Region / Fullscreen screenshot (file + clipboard) |
| `SUPER + L` | Lock screen (`hyprlock`) |
| `SUPER + SHIFT + V` | Clipboard history (`cliphist` + `fuzzel`) |

## Repository Structure
- `hypr/` — `hyprland.lua`, swappable `theme.lua`, and `modules/` (`appearance`, `input`, `keybinds`, `screenshots`, `rules`)
- `waybar/` — `config.jsonc` and `style.css`
- `kitty/` — `kitty.conf` and `theme.conf`
- `fuzzel/` — `fuzzel.ini`
- `mako/` — `config`
- `scripts/` — `powermenu.sh`
- `hypr/` — `hyprland.lua`, swappable `theme.lua`, `hyprlock.conf`, `hypridle.conf`, and `modules/` (`appearance`, `input`, `keybinds`, `screenshots`, `rules`)
- `bash/` — `.bashrc` (Catppuccin prompt with Git branch + aliases)

Managed via Git and connected to `~/.config/` using Linux symbolic links (`ln -s`).
