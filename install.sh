#!/usr/bin/env bash
# Glass Lagoon - KDE Plasma 6 theme installer (lite version: KDE itself + Kvantum).
#   ./install.sh
# Installs the theme files for the current user, backs up anything it replaces,
# then applies the look and the KWin settings. Re-run it to update.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME="$ROOT/theme"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
CONF="${XDG_CONFIG_HOME:-$HOME/.config}"
BK="$CONF/glass-lagoon-backup/$(date +%Y%m%d-%H%M%S)"

say()  { printf '\033[38;2;70;181;231m%s\033[0m\n' "$*"; }
warn() { printf '\033[38;2;228;90;216m! %s\033[0m\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

backup() {
  local target="$1"
  [ -e "$target" ] || return 0
  local rel="${target#"$HOME"/}"
  mkdir -p "$BK/$(dirname "$rel")"
  cp -a "$target" "$BK/$rel"
}

install_path() { # src dst
  backup "$2"
  rm -rf "$2"
  mkdir -p "$(dirname "$2")"
  cp -a "$1" "$2"
}

# 1. files
install_path "$THEME/look-and-feel/org.glasslagoon.theme" "$DATA/plasma/look-and-feel/org.glasslagoon.theme"
install_path "$THEME/plasma/desktoptheme/glass-lagoon" "$DATA/plasma/desktoptheme/glass-lagoon"
install_path "$THEME/kvantum/GlassLagoon" "$CONF/Kvantum/GlassLagoon"
install_path "$THEME/color-schemes/GlassLagoon.colors" "$DATA/color-schemes/GlassLagoon.colors"
install_path "$THEME/kwin/darklyrc" "$CONF/darklyrc"
say "-> theme files installed"

# 2. KDE config
if have kwriteconfig6; then
  kwriteconfig6 --file Kvantum/kvantum.kvconfig --group General --key theme GlassLagoon
  kwriteconfig6 --file kdeglobals --group KDE --key widgetStyle kvantum
  kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.darkly
  kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme Darkly
  kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key BorderSize None
  kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key BorderSizeAuto false

  # KWin effects: blur, translucency, rounded corners
  kwriteconfig6 --file kwinrc --group Effect-blur --key BlurStrength 13
  kwriteconfig6 --file kwinrc --group Effect-blur --key NoiseStrength 2
  kwriteconfig6 --file kwinrc --group Effect-translucency --key ComboboxPopups 90
  kwriteconfig6 --file kwinrc --group Effect-translucency --key Dialogs 90
  kwriteconfig6 --file kwinrc --group Effect-translucency --key Menus 92
  kwriteconfig6 --file kwinrc --group Effect-translucency --key MoveResize 85
  for k in blurEnabled contrastEnabled translucencyEnabled kwin4_effect_shapecornersEnabled; do
    kwriteconfig6 --file kwinrc --group Plugins --key "$k" true
  done
  declare -A RC=(
    [ActiveOutlineAlpha]=150 [ActiveOutlineUseCustom]=true
    [DisableOutlineFullScreen]=true [DisableOutlineMaximize]=true
    [DisableRoundFullScreen]=true [DisableRoundMaximize]=true
    [InactiveCornerRadius]=12 [InactiveOutlineAlpha]=45
    [InactiveOutlineColor]=165,90,233 [InactiveOutlineThickness]=1
    [InactiveOutlineUseCustom]=true [OutlineColor]=70,181,231
    [OutlineThickness]=1 [Roundness]=12
  )
  for k in "${!RC[@]}"; do
    kwriteconfig6 --file kwinrc --group Round-Corners --key "$k" "${RC[$k]}"
  done
else
  warn "kwriteconfig6 not found: run this script inside your Plasma session"
fi

# 3. apply
have plasma-apply-lookandfeel && {
  plasma-apply-lookandfeel -a org.glasslagoon.theme >/dev/null 2>&1 \
    || plasma-apply-lookandfeel -a "$DATA/plasma/look-and-feel/org.glasslagoon.theme" >/dev/null 2>&1 \
    || true
}
have plasma-apply-colorscheme && plasma-apply-colorscheme GlassLagoon >/dev/null 2>&1 || true
have plasma-apply-desktoptheme && plasma-apply-desktoptheme glass-lagoon >/dev/null 2>&1 || true
have qdbus6 && qdbus6 org.kde.KWin /KWin reconfigure >/dev/null 2>&1 || true
say "-> Glass Lagoon applied"

# 4. optional bits
if ! have kvantummanager && ! ls /usr/lib/qt6/plugins/styles/kvantum.so >/dev/null 2>&1; then
  warn "Kvantum not detected: install 'kvantum' (+ kvantum-qt5 for Qt5 apps)"
fi
if ! ls /usr/lib/qt6/plugins/org.kde.kdecoration*/*darkly* >/dev/null 2>&1; then
  warn "Darkly window decoration not detected: https://github.com/Bali10050/darkly"
fi
if ! ls /usr/lib/qt6/plugins/kwin/effects/plugins/kwin4_effect_shapecorners.so >/dev/null 2>&1; then
  warn "kwin-effect-rounded-corners not detected: rounded corners and neon outline stay off"
fi
if ! fc-list 2>/dev/null | grep -q "Inter"; then
  warn "Inter font not detected: the theme falls back to your system font"
fi

echo
say "Glass Lagoon is installed."
echo "  Global Theme: System Settings > Colors & Themes > Global Theme > Glass Lagoon"
echo "  Backups:      $BK"
echo "  Log out and back in if a Qt app or a panel keeps the old style."
