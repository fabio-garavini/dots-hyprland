# Fork notes

This fork follows [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) with a GNOME-first application profile and personal appearance preferences. KDE components remain intentional fallbacks and provide functionality that is still referenced by the shell.

## Application defaults

Hyprland application overrides live in `dots/.config/hypr/custom/variables.lua`:

- Warp is the preferred interactive terminal, with Kitty and other terminals as fallbacks.
- Nautilus is the preferred file manager, with Dolphin as a fallback.
- Resources is the preferred task manager.
- GNOME Text Editor is preferred over Kate.
- Zen Browser, VS Code, and LibreOffice retain their existing fallback chains.

On Arch, `illogical-impulse-apps` installs Warp, Nautilus, Resources, and GNOME Text Editor. Arch is the maintained dependency target for these additions; other distribution installers may require equivalent manual packages, including Maple Mono NF. Kitty remains the terminal used by Quickshell actions because its command-line options are known to work with those actions. The Quickshell task-manager override is set to `resources` in `~/.config/illogical-impulse/config.json`.

## Intentional KDE components

The KDE network and Bluetooth tools, Dolphin, System Settings, Qt platform theme, and related portal support remain installed. This is a GNOME-first profile, not a GNOME-only desktop.

The GTK portal handles file choosers explicitly. KDE remains a fallback for interfaces not implemented by the Hyprland or GTK backends. `xdg-desktop-portal-gnome` is not required for this configuration.

## Authentication and theming

- Quickshell's integrated polkit agent is the only authentication agent started by this configuration. External GNOME and KDE authentication agents are not dependencies.
- Kitty uses Matugen-generated wallpaper colors with 90% opacity; the static Tokyo Night palette override has been removed.
- NSFW booru downloads remain separate from ordinary SFW downloads.
- Personal Hyprland application and general overrides belong in `dots/.config/hypr/custom/`, not upstream default files.

## Quickshell build workaround

The Arch Quickshell package disables precompiled headers with `NO_PCH=ON` and builds with `--parallel 1`. This works around intermittent GCC and assembler crashes observed on the current machine; LTO and the normal optimization flags remain enabled.

## Upstream update checklist

```bash
git fetch upstream
git merge upstream/main
git submodule update --init --recursive
git diff --check upstream/main..HEAD
git submodule status --recursive
```

After resolving conflicts, verify that the shapes gitlink refers to a commit from `end-4/rounded-polygon-qmljs`, not a dots-hyprland commit. Test clean checkouts with `git clone --recurse-submodules` before publishing installer updates.

Keep new changes in thematic commits, for example `defaults: use GNOME applications` or `appearance: adjust window rounding`, rather than generic `update` commits.
