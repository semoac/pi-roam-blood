#!/bin/sh
# Installs (building from source in a checkout) pi-roam-desktop for the current user (no root needed).
# Usage: ./install.sh [--uninstall]
set -eu

app_id=dev.piroam.Desktop
bin_name=pi-roam-desktop
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
data_home=${XDG_DATA_HOME:-$HOME/.local/share}
bin_path=$HOME/.local/bin/$bin_name
apps_dir=$data_home/applications
desktop_path=$apps_dir/$app_id.desktop
icon_path=$data_home/icons/hicolor/scalable/apps/$app_id.svg

die() {
    echo "install.sh: $*" >&2
    exit 1
}

refresh_desktop_db() {
    if [ -d "$apps_dir" ] && command -v update-desktop-database >/dev/null 2>&1; then
        update-desktop-database "$apps_dir" || true
    fi
}

case "${1:-}" in
    "") ;;
    --uninstall)
        rm -f -- "$bin_path" "$desktop_path" "$icon_path"
        refresh_desktop_db
        echo "Pi Roam Desktop desinstalado."
        exit 0
        ;;
    *) die "opción desconocida: $1 (uso: ./install.sh [--uninstall])" ;;
esac

build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT
trap 'exit 1' HUP INT TERM

if [ -f "$root/package.blood" ]; then
    command -v blood >/dev/null 2>&1 || die "no se encontró 'blood' en el PATH"
    command -v clang >/dev/null 2>&1 || die "no se encontró 'clang' (se necesita 16 o superior)"
    clang_major=$(clang -dumpversion | cut -d. -f1)
    [ "$clang_major" -ge 16 ] || die "se necesita clang 16 o superior (instalado: $clang_major)"
    cd "$root"
    blood build -o "$build_dir/$bin_name"
    binary=$build_dir/$bin_name
else
    # Release archive: the binary comes already built.
    binary=$root/$bin_name
    [ -f "$binary" ] || die "no se encontró el binario $binary"
fi

install -Dm755 -- "$binary" "$bin_path"
install -Dm644 -- "$root/packaging/$app_id.svg" "$icon_path"

# Quote Exec as the Desktop Entry spec requires, then escape it for sed.
exec_value=$(printf '%s' "$bin_path" | sed -e 's/[\\"`$]/\\\\&/g' -e 's/%/%%/g')
exec_sed=$(printf '%s' "\"$exec_value\"" | sed -e 's/[\\&|]/\\&/g')
sed "s|@EXEC@|$exec_sed|" "$root/packaging/$app_id.desktop" >"$build_dir/$app_id.desktop"
install -Dm644 -- "$build_dir/$app_id.desktop" "$desktop_path"
refresh_desktop_db

echo "Instalado en $bin_path"
