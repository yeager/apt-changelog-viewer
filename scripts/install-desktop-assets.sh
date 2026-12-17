#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/apt-changelog-viewer.svg" "$destination/share/icons/hicolor/scalable/apps/apt-changelog-viewer.svg"
install -Dm644 "$root/data/icons/io.github.yeager.AptChangelogViewer.svg" "$destination/share/icons/hicolor/scalable/apps/io.github.yeager.AptChangelogViewer.svg"
install -Dm644 "$root/apt-changelog-viewer.desktop" "$destination/share/applications/apt-changelog-viewer.desktop"
