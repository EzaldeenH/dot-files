# Fresh install — `caelestia` branch

For a clean Arch Linux install (base system, a normal user with sudo, network
working). This branch is a **config snapshot only**: Caelestia's shell and CLI
are installed manually from upstream, not from the AUR and not with
`caelestia install`.

## 1. Base tools

```sh
sudo pacman -Syu --needed git base-devel stow
```

A display manager is optional — `ly` or any DM works, or log in from a TTY and
run `uwsm start -e -D Hyprland hyprland.desktop`. This setup was made with the
`Hyprland (uwsm-managed)` session.

## 2. Clone the repo

```sh
git clone https://github.com/EzaldeenH/dot-files.git ~/dot-files
cd ~/dot-files
git checkout caelestia
```

## 3. Packages

```sh
sudo pacman -S --needed - < packages.txt
```

`packages.txt` only contains official-repo packages (session, terminal, TUI
tools, fonts, theming plumbing, apps). It deliberately does **not** include
`caelestia-shell`, `caelestia-cli` or `caelestia-firefox-theme`, and no AUR
helper is required for the dotfiles themselves.

### Caelestia (manual install)

Install the shell and CLI by following the upstream manual instructions:

- Shell: <https://github.com/caelestia-dots/shell#manual-installation>
  — clone it to `~/.config/quickshell/caelestia`, build with CMake, install the
  QML plugin. Install the dependencies listed in its README first (for example
  Quickshell — the upstream README currently asks for the git build — Qt 6
  modules, fonts, `libcava`, `aubio`, `libqalculate`, `brightnessctl`,
  `ddcutil`, `swappy`, etc.).
- CLI: <https://github.com/caelestia-dots/cli> — install the `caelestia`
  command (used for scheme, wallpaper, screenshots, recording, clipboard).

Do **not** run `caelestia install`: it deploys the Caelestia dots and would
overwrite this repo's files. The config files in `home/` replace the dots.

Optional AUR apps/theme packages from the original setup (`qtengine`,
`darkly-bin`, `papirus-folders`, `vscodium-bin`, `spotify`, `spicetify-cli`,
`zen-browser-bin`, etc.) can be installed separately if you want them.

## 4. Apply the dotfiles

From a TTY or before the shell is running:

```sh
cd ~/dot-files
stow --no-folding -t ~ home
```

`stow` will refuse if a real file already exists at one of the target paths
(for example a default `~/.config/fish/config.fish`). Move the old file away
and re-run.

## 5. Per-machine settings

- `home/.config/caelestia/hypr-user.lua` — monitor rules. The LG rule matches
  by description (`desc:LG Electronics LG FHD 509BNCT27443`); change it to
  your monitor (`hyprctl monitors -j | jq -r '.[].name'`). Keyboard layout is
  here too.
- `home/.config/caelestia/hypr-vars.lua` — Hyprland variable overrides
  (currently `return {}`).
- `home/.config/caelestia/shell.json` — shell settings: weather location,
  `paths.sessionGif` (absolute path; adjust to your home), transparency.
- `home/.config/uwsm/env`, `env-hyprland` — session environment exported by
  UWSM.
- `home/Pictures/Wallpapers`, `home/Pictures/shutdown menue`, `home/.face` —
  images.

## 6. First boot

1. Enable basic services:
   ```sh
   sudo systemctl enable --now NetworkManager bluetooth
   chsh -s /usr/bin/fish
   ```
   (log out/in for the shell change).
2. Log in with the `Hyprland (uwsm-managed)` session.
3. Hyprland's `execs.lua` starts `caelestia shell -d` on `hyprland.start`.
4. If Caelestia reports missing scheme colours, run its CLI once:
   ```sh
   caelestia scheme set -n dynamic
   caelestia wallpaper -f ~/Pictures/Wallpapers/<your-wallpaper>
   ```
   This regenerates the generated theme files (GTK/Qt colours, btop theme,
   fuzzel.ini, cava config, Hyprland scheme, etc.). Those files are **not** in
   this repo.

## What is not tracked here

State and generated data are recreated at runtime and excluded from git:
`~/.local/state/caelestia`, `~/.cache/caelestia`, `~/.config/gtk-{3,4}.0/*.css`,
`~/.config/qtengine/caelestia.colors` + `config.json`,
`~/.config/btop/themes/caelestia.theme`, `~/.config/fuzzel/fuzzel.ini`,
`~/.config/cava/config`, `~/.config/htop/htoprc`, `~/.config/nvtop/nvtop.colors`,
`~/.config/hypr/scheme/current.lua`, `~/.config/spicetify/Themes/caelestia/color.ini`,
Discord-client CSS themes, `~/.config/zed/themes/caelestia.json`, and browser
profiles.
