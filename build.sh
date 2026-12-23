#!/bin/bash
set -euo pipefail

# Supermicro iKVM – Debian Package Builder
# Version 1.0.0
# Erstellt am 23.12.2026
# Ubuntu 24.04 / 26.04, amd64

VERSION="1.0.0"
ARCH="amd64"
PACKAGE="supermicro-ikvm"

BASE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DOWNLOADS="$BASE/downloads"
BUILD="$BASE/build"
PACKAGES="$BASE/packages"
STAGE="$BUILD/$PACKAGE"

DEB="${PACKAGE}_${VERSION}_${ARCH}.deb"

# Originalarchive und festgelegte SHA256-Prüfsummen

ITW_FILE="icedtea-web-1.8.8.linux.bin.zip"
ITW_URL="https://github.com/AdoptOpenJDK/IcedTea-Web/releases/download/icedtea-web-1.8.8/$ITW_FILE"
ITW_SHA="5f7ce19e17637de3576bc7dce9545d229fb635cf5f6f67d19dc85653f21e0778"

ITW_SOURCE="icedtea-web-1.8.8-source.tar.gz"
ITW_SOURCE_URL="https://github.com/AdoptOpenJDK/IcedTea-Web/archive/refs/tags/icedtea-web-1.8.8.tar.gz"
ITW_SOURCE_SHA="f4203a605a3c9c50acdcc6eef4a366b9fdd36d95edcd76bcbfede01107cb5fe6"

JAVA_FILE="OpenJDK11U-jre_x64_linux_hotspot_11.0.33.1_1.tar.gz"
JAVA_URL="https://github.com/adoptium/temurin11-binaries/releases/download/jdk-11.0.33.1%2B1/$JAVA_FILE"
JAVA_SHA="e32167b352a56497b0ac401409321c00948e0a4131d9d1f92abf0f901e7bf62d"

echo "=========================================="
echo " Supermicro iKVM – Build $VERSION"
echo "=========================================="
echo

# Voraussetzungen prüfen

if [ "$(id -u)" -eq 0 ]; then
    echo "Bitte das Build-Skript ohne sudo ausführen."
    exit 1
fi

if [ "$(dpkg --print-architecture)" != "$ARCH" ]; then
    echo "Dieses Paket ist für amd64 vorgesehen."
    exit 1
fi

for cmd in wget unzip tar sha256sum dpkg-deb du; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Fehlendes Werkzeug: $cmd"
        exit 1
    fi
done

mkdir -p "$DOWNLOADS" "$BUILD" "$PACKAGES"

# Vorhandenes Paket schützen

if [ -e "$PACKAGES/$DEB" ] ||
   [ -e "$PACKAGES/$DEB.sha256" ]; then
    echo "Das Ausgabepaket oder seine Prüfsumme existiert bereits:"
    echo "$PACKAGES/$DEB"
    echo
    echo "Es werden keine vorhandenen Pakete überschrieben."
    exit 1
fi

# Archive herunterladen und prüfen

get_archive() {
    local file="$1"
    local url="$2"
    local checksum="$3"

    if [ ! -f "$DOWNLOADS/$file" ]; then
        echo "Lade $file herunter ..."
        wget -O "$DOWNLOADS/$file.part" "$url"
        mv "$DOWNLOADS/$file.part" "$DOWNLOADS/$file"
    fi

    echo "Prüfe $file ..."
    (
        cd "$DOWNLOADS"
        printf '%s  %s\n' "$checksum" "$file" | sha256sum -c -
    )
}

get_archive "$ITW_FILE" "$ITW_URL" "$ITW_SHA"
get_archive "$ITW_SOURCE" "$ITW_SOURCE_URL" "$ITW_SOURCE_SHA"
get_archive "$JAVA_FILE" "$JAVA_URL" "$JAVA_SHA"

# Paketstruktur neu erstellen

echo
echo "Erstelle Paketstruktur ..."

rm -rf -- "$STAGE"

mkdir -p \
    "$STAGE/DEBIAN" \
    "$STAGE/opt/$PACKAGE/jre" \
    "$STAGE/opt/$PACKAGE/icedtea" \
    "$STAGE/opt/$PACKAGE/bin" \
    "$STAGE/opt/$PACKAGE/config" \
    "$STAGE/usr/bin" \
    "$STAGE/usr/share/applications" \
    "$STAGE/usr/share/doc/$PACKAGE/icedtea-web"

# Private Java-Laufzeit

echo "Entpacke Eclipse Temurin Java 11 ..."

tar -xzf "$DOWNLOADS/$JAVA_FILE" \
    --strip-components=1 \
    -C "$STAGE/opt/$PACKAGE/jre"

# IcedTea-Web

echo "Entpacke IcedTea-Web 1.8.8 ..."

unzip -q "$DOWNLOADS/$ITW_FILE" \
    -d "$STAGE/opt/$PACKAGE/icedtea"

# Lizenzdateien übernehmen

echo "Übernehme Lizenzinformationen ..."

tar -xzf "$DOWNLOADS/$ITW_SOURCE" \
    --strip-components=1 \
    -C "$STAGE/usr/share/doc/$PACKAGE/icedtea-web" \
    IcedTea-Web-icedtea-web-1.8.8/AUTHORS \
    IcedTea-Web-icedtea-web-1.8.8/COPYING \
    IcedTea-Web-icedtea-web-1.8.8/LICENSE

# Unveränderter, freigegebener Programmstarter

printf '%s\n' \
'#!/bin/bash' \
'set -eu' \
'umask 077' \
'BASE="/opt/supermicro-ikvm"' \
'export JAVA_HOME="$BASE/jre"' \
'export ITW_HOME="$BASE/icedtea/icedtea-web-image"' \
'export PATH="$JAVA_HOME/bin:/usr/bin:/bin"' \
'export XDG_CONFIG_HOME="$HOME/.config/supermicro-ikvm"' \
'export XDG_CACHE_HOME="$HOME/.cache/supermicro-ikvm"' \
'export XDG_DATA_HOME="$HOME/.local/share/supermicro-ikvm"' \
'unset JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS' \
'unset CLASSPATH JRE_HOME' \
'mkdir -p "$XDG_CONFIG_HOME/icedtea-web"' \
'mkdir -p "$XDG_CACHE_HOME" "$XDG_DATA_HOME"' \
'CONF="$XDG_CONFIG_HOME/icedtea-web/deployment.properties"' \
'if [ ! -f "$CONF" ]; then' \
'    printf '\''deployment.jre.dir=%s\n'\'' "$JAVA_HOME" > "$CONF"' \
'fi' \
'exec "$ITW_HOME/bin/javaws" "$@"' \
> "$STAGE/usr/bin/$PACKAGE"

chmod 755 "$STAGE/usr/bin/$PACKAGE"

# Desktop- und MIME-Integration

printf '%s\n' \
'[Desktop Entry]' \
'Version=1.0' \
'Name=Supermicro iKVM' \
'Comment=Supermicro IPMI Remote Console' \
'Exec=/usr/bin/supermicro-ikvm %f' \
'Icon=computer' \
'Terminal=false' \
'Type=Application' \
'Categories=Network;RemoteAccess;' \
'MimeType=application/x-java-jnlp-file;' \
'NoDisplay=true' \
'StartupNotify=false' \
> "$STAGE/usr/share/applications/$PACKAGE.desktop"

chmod 644 "$STAGE/usr/share/applications/$PACKAGE.desktop"

# README

printf '%s\n' \
"Supermicro iKVM $VERSION" \
'Release: 2026-12-23' \
'' \
'Components: Eclipse Temurin Java 11.0.33.1 and IcedTea-Web 1.8.8.' \
'Architecture: amd64.' \
'Tested on Ubuntu 24.04 and 26.04, X11 and Wayland.' \
'Tested with Firefox ESR and Firefox Snap.' \
'' \
'Usage: Open the Java iKVM console from the BMC web interface.' \
'Select Supermicro iKVM or System Handler for JNLP files.' \
'Firefox can be configured to open JNLP files automatically.' \
'' \
'Known ATEN viewer issue:' \
'Disable Auto Resize Window if repeated fullscreen switching fails.' \
'Press F3 to toggle fullscreen mode.' \
'' \
"Installation: sudo apt install ./$DEB" \
'Uninstallation: sudo apt purge supermicro-ikvm' \
'' \
'User data directories:' \
'~/.config/supermicro-ikvm' \
'~/.cache/supermicro-ikvm' \
'~/.local/share/supermicro-ikvm' \
'' \
'These user directories can be removed manually after uninstallation.' \
'Do not remove ~/.java as it may be shared by other Java applications.' \
'' \
'The bundled Java runtime is independent of system Java but is not a security sandbox.' \
'Runtime security updates require rebuilding the package.' \
> "$STAGE/usr/share/doc/$PACKAGE/README.txt"

# Installierte Größe in KiB ermitteln

INSTALLED_SIZE="$(du -sk "$STAGE/opt" "$STAGE/usr" |
    awk '{sum += $1} END {print sum}')"

# Debian-Paketdefinition

printf '%s\n' \
"Package: $PACKAGE" \
"Version: $VERSION" \
'Section: net' \
'Priority: optional' \
"Architecture: $ARCH" \
'Maintainer: Supermicro iKVM Local Build' \
'Depends: libc6, libgcc-s1, libstdc++6, libx11-6, libxext6, libxi6, libxrender1, libxtst6, libfontconfig1, fonts-dejavu-core, ca-certificates, desktop-file-utils, xdg-utils' \
"Installed-Size: $INSTALLED_SIZE" \
'Description: Standalone Supermicro IPMI Java iKVM console' \
' Includes Eclipse Temurin Java 11 and IcedTea-Web 1.8.8.' \
' Uses a private Java runtime without modifying system Java installations.' \
' Provides desktop integration for JNLP files.' \
' Tested on Ubuntu 24.04 and 26.04, with Firefox ESR and Firefox Snap.' \
' Supports X11 and Wayland.' \
' .' \
' Known ATEN viewer issue:' \
' Disable Auto Resize Window if repeated fullscreen switching fails.' \
' Press F3 to toggle fullscreen mode.' \
' .' \
' User configuration, cache and data are stored in dedicated directories.' \
' Java may additionally create standard user data under ~/.java.' \
> "$STAGE/DEBIAN/control"

chmod 644 "$STAGE/DEBIAN/control"
chmod 644 "$STAGE/usr/share/doc/$PACKAGE/README.txt"

# Grundlegende Paketstruktur prüfen

test -x "$STAGE/opt/$PACKAGE/jre/bin/java"
test -x "$STAGE/opt/$PACKAGE/icedtea/icedtea-web-image/bin/javaws"
bash -n "$STAGE/usr/bin/$PACKAGE"

# Debian-Paket erstellen

echo
echo "Erstelle Debian-Paket ..."

dpkg-deb --root-owner-group --build \
    "$STAGE" "$PACKAGES/$DEB"

# SHA256-Prüfsumme erstellen

(
    cd "$PACKAGES"
    sha256sum "$DEB" > "$DEB.sha256"
)

echo
echo "=========================================="
echo " Build erfolgreich abgeschlossen"
echo "=========================================="
echo
echo "Paket: $PACKAGES/$DEB"
echo "Installierte Größe: $INSTALLED_SIZE KiB"
echo

ls -lh "$PACKAGES/$DEB"

echo
echo "SHA256:"
cat "$PACKAGES/$DEB.sha256"
echo

