# dot-files

Personal Arch Linux + Hyprland dotfiles. Two independent orphan branches, same
layout, so either setup can be dropped into place.

| Branch     | What it is |
|------------|------------|
| `caelestia` | Snapshot of the Caelestia setup — config files only. Caelestia itself (shell + CLI) is installed **manually** following the upstream docs; this repo does not use the Caelestia AUR packages or its dots installer. |
| `retarded`  | Custom Quickshell shell (based on Zephyr) with all configs adapted to it. Needs only official-repo packages. |

Keyboard shortcuts are the same on both branches: the same keys do the same
things in the same Hyprland config.

## Layout

```
README.md                 this file
packages.txt              official-repo packages for this branch
docs/FRESH-INSTALL.md     fresh Arch install of this branch
docs/SWITCHING.md         manual checklist to move between branches
home/                     mirror of $HOME; applied with GNU Stow
  .config/...
  .face
  Pictures/...
```

Only hand-maintained config lives in the repo. State, caches, browser
profiles, secrets and generated theme files (gtk.css, matugen output,
active theme colours, etc.) are never tracked.

## Apply / remove

Needs `git` and `stow` (`sudo pacman -S --needed git stow`).

```sh
git clone https://github.com/EzaldeenH/dot-files.git ~/dot-files
cd ~/dot-files
git checkout <branch>                       # caelestia | retarded

stow --no-folding -t ~ home                 # link files into $HOME
stow -D --no-folding -t ~ home              # remove the links again
```

`stow` refuses to overwrite existing real files. On a fresh machine there is
nothing to conflict; when switching from an existing setup, follow
[docs/SWITCHING.md](docs/SWITCHING.md) (it moves the old files away first).

`--no-folding` makes Stow link individual files instead of whole directories,
so generated files that apps write into `~/.config/...` stay out of the repo.

## Docs

- [docs/FRESH-INSTALL.md](docs/FRESH-INSTALL.md) — set this branch up on a fresh Arch install.
- [docs/SWITCHING.md](docs/SWITCHING.md) — move between the `caelestia` and `retarded` branches.
