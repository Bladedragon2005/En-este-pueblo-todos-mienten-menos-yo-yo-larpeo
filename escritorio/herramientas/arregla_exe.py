"""Corrige un fallo de Godot 4.8 en el .exe exportado.

Al arrancar, Godot llama a VirtualProtect con lpflOldProtect = NULL. Windows
devuelve un error que Godot ignora, pero Wine 9 se cierra. Se cambia por un
puntero válido; las instrucciones nuevas ocupan los mismos 8 bytes.

    mov r8d,[rsp+30h] / xor r9d,r9d   ->   lea r9,[rsp+30h] / mov r8d,[r9]

Uso: python3 arregla_exe.py ruta/TodosMienten.exe
"""
import sys

ANTES = bytes.fromhex("448b442430" "4531c9" "488b8424a8000000" "ba08000000")
DESPUES = bytes.fromhex("4c8d4c2430" "458b01") + ANTES[8:]

ruta = sys.argv[1]
with open(ruta, "rb") as f:
    datos = f.read()
if datos.count(DESPUES) == 1 and ANTES not in datos:
    print("Ya estaba corregido")
elif datos.count(ANTES) == 1:
    with open(ruta, "r+b") as f:
        f.seek(datos.index(ANTES))
        f.write(DESPUES)
    print("Corregido")
else:
    sys.exit("No encuentro el sitio exacto: ¿otra versión de Godot? No he tocado nada.")
