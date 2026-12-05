#!/var/jb/bin/sh
# =============================================================================
# Reinstall Key Tweaks — iPhone 8 Plus (iOS 16.7.15, palera1n Rootless)
# =============================================================================
# Run this on your jailbroken iPhone (via NewTerm / SSH) after setting up
# palera1n + Sileo to restore your custom repos and key tweaks.
#
# Usage:
#   chmod +x reinstall-tweaks.sh
#   sudo ./reinstall-tweaks.sh
# =============================================================================

set -e

if [ ! -d "/var/jb" ]; then
    echo "Error: /var/jb not found. This script is for palera1n rootless iOS devices."
    exit 1
fi

export PATH="/var/jb/usr/bin:/var/jb/usr/sbin:/var/jb/bin:/var/jb/sbin:$PATH"

if [ "$(id -u)" -ne 0 ]; then
    echo "Please run as root: sudo $0"
    exit 1
fi

SOURCES_FILE="/var/jb/etc/apt/sources.list.d/iphone8plus-custom.sources"

echo "==> Adding custom Sileo repositories..."
cat << 'EOF' > "$SOURCES_FILE"
Types: deb
URIs: https://therealhoodboy.github.io/coreux/
Suites: ./
Components:

Types: deb
URIs: https://mtac.app/repo/
Suites: ./
Components:

Types: deb
URIs: https://sparkdev.me/
Suites: ./
Components:

Types: deb
URIs: http://tigisoftware.com/repo/
Suites: ./
Components:

Types: deb
URIs: https://skitty.xyz/repo/
Suites: ./
Components:

Types: deb
URIs: https://ivintagelover.github.io/repo/
Suites: ./
Components:
EOF

echo "==> Updating package lists..."
apt-get update

echo "==> Installing key tweaks and utilities..."
# Core dependencies (Cephei, Alderis, AltList, PreferenceLoader, etc.)
# are resolved automatically by APT.
TWEAKS="
com.spark.snowboard
com.ivintagelover.solidglassrl
com.mtac.vitreux
jp.dcsyhi.zetsu
com.nahtedetihw.gesturesxv
com.cureux.cc26
com.opa334.ccsupport
com.thomz.rounddockremastered
com.ethxnn88.visibleisland
me.lau.atria
com.opa334.choicy
ai.akemi.appsyncunified
com.opa334.trollstorelite
com.tigisoftware.filza
com.exile90.icleanerpro
"

for pkg in $TWEAKS; do
    echo "--> Installing $pkg ..."
    apt-get install -y "$pkg" || echo "Warning: Failed to install $pkg (check repo availability)"
done

echo ""
echo "==> Done! Run 'sbreload' (or respring from Sileo) to apply tweaks."
