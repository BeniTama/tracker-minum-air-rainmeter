#!/usr/bin/env bash
# Membuat paket dist/WaterTracker_<versi>.rmskin
# Pemakaian (Git Bash / MINGW):  ./build.sh
#
# Format .rmskin = arsip ZIP (RMSKIN.ini + Skins/WaterTracker/...) yang diberi
# footer 16 byte: ukuran ZIP (int64 little-endian), 1 byte flag (0), lalu "RMSKIN\0".
# ZIP dibuat dengan tar.exe bawaan Windows 10/11 (bsdtar), karena Git Bash tidak punya zip.

set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd)"
ini="$root/WaterTracker.ini"
version="$(sed -n 's/^Version=//p' "$ini" | head -1 | tr -d '\r')"
author="$(sed -n 's/^Author=//p' "$ini" | head -1 | tr -d '\r')"
bsdtar="${SYSTEMROOT:-C:/Windows}/System32/tar.exe"

stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT
skin="$stage/Skins/WaterTracker"
mkdir -p "$skin"

# Salin file skin, kecuali data pribadi, dokumen dev, git, dan font berlisensi
cd "$root"
find . -type f \
    -not -path './.git/*' -not -path './dist/*' \
    -not -name '.gitignore' -not -name 'build.sh' \
    -not -name 'CLAUDE.md' -not -name 'IDEAS.md' -not -name 'README.md' \
    -not -path './@Resources/History.txt' \
    \( -not -path './@Resources/Fonts/*' -o -name '.gitkeep' \) \
    -print0 |
while IFS= read -r -d '' f; do
    mkdir -p "$skin/$(dirname "$f")"
    cp "$f" "$skin/$f"
done

cat > "$stage/RMSKIN.ini" <<EOF
[rmskin]
Name=Water Tracker
Author=$author
Version=$version
MinimumRainmeter=4.5.0
MinimumWindows=10.0
LoadType=Skin
Load=WaterTracker\\WaterTracker.ini
VariableFiles=WaterTracker\\@Resources\\Variables.inc
EOF

# Tulis int64 little-endian sebagai 8 byte
le64() {
    local n=$1 i
    for i in 0 1 2 3 4 5 6 7; do
        printf "\\$(printf '%03o' $(( (n >> (8 * i)) & 255 )))"
    done
}

mkdir -p "$root/dist"
zip="$stage/package.zip"

# Satu paket per bahasa; bedanya hanya bahasa bawaan di Variables.inc
for lang in id en; do
    cat > "$skin/@Resources/Variables.inc" <<EOF
[Variables]
; Written automatically by the skin. Drink history is in History.txt.
Target=8
Theme=Dark
Accent=235,0,41,255
CalOpen=0
ReminderMin=120
ActiveStart=7
ActiveEnd=22
ReminderNotif=1
Language=$lang
EOF

    out="$root/dist/WaterTracker_${version}_${lang^^}.rmskin"
    rm -f "$zip" "$out"
    "$bsdtar" -a -c -f "$(cygpath -w "$zip")" -C "$(cygpath -w "$stage")" RMSKIN.ini Skins
    size=$(stat -c %s "$zip")
    { cat "$zip"; le64 "$size"; printf '\0RMSKIN\0'; } > "$out"
    echo "Selesai: dist/$(basename "$out") ($(( $(stat -c %s "$out") / 1024 )) KB)"
done
