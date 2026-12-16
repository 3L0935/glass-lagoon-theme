# Glass Lagoon

Dark indigo synthwave theme for KDE Plasma 6, with cyan and violet neon accents.
This is the lightweight, KDE-only version: color scheme, Kvantum widget style,
Darkly window decoration, KWin blur/translucency/rounded corners and a minimal
Plasma style. No widgets, no panel layout, no other apps.

![Glass Lagoon](preview.png)

## What is inside

| Part | Name | What it does |
|---|---|---|
| Global Theme | Glass Lagoon (`org.glasslagoon.theme`) | Picks the color scheme, Kvantum style, Plasma style, Darkly decoration and fonts |
| Color scheme | `GlassLagoon` | Indigo surfaces (`#0b0919`, `#15122e`), cyan and violet neon accents (`#46b5e7`, `#a55ae9`) |
| Kvantum | `GlassLagoon` | Translucent Qt widget style with blur, based on Layan and KvAdapta |
| Plasma style | `glass-lagoon` | Breeze with rounded glass task frames |
| Window decoration | Darkly config (`darklyrc`) | 12 px rounded corners, blurred title bar, centered title |
| KWin | blur, translucency, rounded corners | Blur strength 13, translucent menus and dialogs, cyan/violet rounded outline |

## Requirements

- KDE Plasma 6 (`plasma-desktop`), KWin
- [Kvantum](https://github.com/tsujan/Kvantum): `kvantum` (add `kvantum-qt5` for Qt5 apps)
- [Darkly](https://github.com/Bali10050/darkly): window decoration (`org.kde.darkly`)
- Recommended: `kwin-effect-rounded-corners` (rounded corners and neon outline)

Optional companion projects:

- [NeonGlass icons](https://github.com/3L0935/neon-glass-icons): glass tiles and neon glyphs
- [Neon Glass widgets](https://github.com/3L0935/neon-glass-widgets): clock, monitor and player cards
- Fonts: Inter, JetBrainsMono Nerd Font

## Install

```sh
git clone https://github.com/3L0935/glass-lagoon-theme
cd glass-lagoon-theme
./install.sh
```

The script copies the theme files for the current user, backs up anything it
replaces in `~/.config/glass-lagoon-backup/<date>/`, applies the Global Theme and
writes the KWin settings. Then it is also selectable in **System Settings >
Colors & Themes > Global Theme > Glass Lagoon**.

To update: `git pull && ./install.sh`. Log out and back in if a Qt app or a
panel keeps the old style.

## Manual install

Copy the folders to your home:

| File | Destination |
|---|---|
| `theme/look-and-feel/org.glasslagoon.theme/` | `~/.local/share/plasma/look-and-feel/org.glasslagoon.theme/` |
| `theme/color-schemes/GlassLagoon.colors` | `~/.local/share/color-schemes/GlassLagoon.colors` |
| `theme/plasma/desktoptheme/glass-lagoon/` | `~/.local/share/plasma/desktoptheme/glass-lagoon/` |
| `theme/kvantum/GlassLagoon/` | `~/.config/Kvantum/GlassLagoon/` |
| `theme/kwin/darklyrc` | `~/.config/darklyrc` |

Then in System Settings: select the **Glass Lagoon** Global Theme, the
**Glass Lagoon** color scheme, the **glass-lagoon** Plasma style, the **Glass
Lagoon** Kvantum style, the **Darkly** window decoration, and enable blur,
translucency and rounded corners (Window Management > Desktop Effects).

## Credits and license

GPL-3.0-or-later. See `LICENSE`.

- Kvantum `GlassLagoon` is a recolored and adjusted version of
  [Layan](https://github.com/vinceliuice/Layan-kde) by Vince Liuice and
  [KvAdapta](https://github.com/tsujan/Kvantum/tree/master/Kvantum/themes/KvAdaptaDark)
  by Tsu Jan.
- The Plasma style `glass-lagoon` is derived from Breeze (GPL-2.0-or-later).
- Color scheme, Global Theme and KWin settings by 3L0_.
