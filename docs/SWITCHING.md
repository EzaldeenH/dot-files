# Switching branches

Both branches have the same layout (`home/`, `packages.txt`, `docs/`) and the
same Hyprland keybindings. No scripts are needed — the commands below are the
whole procedure.

- `caelestia` — config snapshot of the old Caelestia setup. Caelestia shell/CLI
  is **manual install** from upstream; its AUR packages are not used.
- `retarded` — custom Quickshell shell (Zephyr-based). Official-repo packages
  only, no AUR.

## Before you switch: backup

```sh
mkdir -p ~/backups
tar --zstd -cf ~/backups/pre-switch-$(date +%F-%H%M).tar.zst -C ~ \
  .config/caelestia .config/hypr .config/fish .config/foot .config/fastfetch \
  .config/btop .config/micro .config/Thunar .config/starship.toml \
  .config/Code .config/VSCodium .config/code-flags.conf .config/codium-flags.conf \
  .config/zed .config/nvim .config/spicetify .config/uwsm \
  .config/gtk-3.0 .config/gtk-4.0 .config/qtengine .config/fuzzel \
  .config/cava .config/htop .config/nvtop .config/quickshell \
  .local/state/caelestia .face Pictures/Wallpapers
```

Adjust the list if a path does not exist. Browser profiles are not touched.

## Switch steps

Run from a TTY (no shell running), or stop the running shell first.

### caelestia → retarded

```sh
# 1. stop the shell (from a terminal while it still runs, or via TTY)
caelestia shell -k                     # or: qs -c caelestia kill

# 2. remove the caelestia links, switch branch, link the new files
cd ~/dot-files
git checkout retarded
stow -D --no-folding -t ~ home 2>/dev/null || true   # only if links exist
# if old real files are in the way, move them aside (they are in your backup):
#   rm -f ~/.config/hypr/hyprland.lua ... etc.
stow --no-folding -t ~ home

# 3. remove the Caelestia AUR packages and install the official packages
paru -R caelestia-shell caelestia-cli caelestia-firefox-theme quickshell-git   # only installed ones
sudo pacman -S --needed - < packages.txt

# 4. remove Caelestia leftovers (all in the backup)
rm -rf ~/.config/caelestia ~/.local/state/caelestia ~/.cache/caelestia
# optional: stale generated theme files, VSCode extension

# 5. log out and back in
```

On the very first switch the old files are real files (not Stow links), so
move them out of the way before `stow`: everything under `home/` that exists
in `~/.config` (hypr, fish, foot, etc.). They are safe in the backup and in
the `caelestia` branch.

### retarded → caelestia

```sh
qs -c retarded kill

cd ~/dot-files
git checkout caelestia
stow -D --no-folding -t ~ home 2>/dev/null || true   # remove retarded links
# move any remaining real files aside
stow --no-folding -t ~ home

# Caelestia itself is manual: install shell + CLI from upstream docs
# (see docs/FRESH-INSTALL.md), then log out and back in.
```

No packages are uninstalled on this direction (the extra official packages are
harmless); Caelestia's manual install brings what it needs.

## Shortcuts

Keys do not change between branches. While the `retarded` shell is still
missing a module, its keybinds point at installed tools for the same action:

- `SUPER` tap → `fuzzel`
- `SUPER + V` / `SUPER + ALT + V` / `SUPER + Period` → clipboard/emoji via
  `cliphist` + `fuzzel` (emoji later)
- `Print` / `SUPER + SHIFT + S` / `SUPER + SHIFT + ALT + S` → `grim` (+
  `slurp`) → `swappy`
- `CTRL + ALT + R` / `SUPER + ALT + R` / `SUPER + SHIFT + ALT + R` →
  `gpu-screen-recorder`
- brightness keys → `brightnessctl`; media keys → `playerctl`
- `CTRL + ALT + Delete` (session), `SUPER + L` (lock), `SUPER + N`
  (sidebar), `SUPER + K` (showall), `CTRL + ALT + C` (clear notifications):
  wired to the new shell's IPC once that module exists.

After switching, test: `SUPER` tap, `SUPER + T`, `SUPER + 1/2`, `SUPER + Q`,
`SUPER + Left/Right`, `SUPER + V`, `Print`, volume keys.

## Rollback

Extract the backup tar over `$HOME` and check out the previous branch:

```sh
tar --zstd -xf ~/backups/pre-switch-<date>.tar.zst -C ~
cd ~/dot-files && git checkout <previous-branch>
```
