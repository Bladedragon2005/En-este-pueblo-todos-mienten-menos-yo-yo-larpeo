#!/bin/bash
# juega.sh carpeta tema caso [luces]  Se corta en cuanto hay un error.
rm -rf "$1"; mkdir -p "$1"; cd "$(dirname "$0")/../juego"; log="$1/log.txt"
timeout 80 xvfb-run -a -s "-screen 0 1366x768x24" godot --audio-driver Dummy --fixed-fps 60 --resolution 1366x768 res://pruebas/${ESCENA:-partida}.tscn -- --prueba "$@" > "$log" 2>&1 & p=$!
while kill -0 $p 2>/dev/null; do sleep .5; if grep -q 'ERROR' "$log"; then sleep .5; kill $p; break; fi; done
grep -vE '^$|V-Sync|gl_manager|OpenGL API|Godot Engine|sandbox' "$log" | head -${L:-30}
