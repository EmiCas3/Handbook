"""Prueba los ejemplos del handbook.

En cada .md, cuando aparece un bloque ```salida, se toman el último bloque
```cpp y el último ```python anteriores, se ejecutan con el último ```entrada
(si hay) y se compara su salida con la esperada.
Además, todo bloque ```cpp completo (con #include y main) debe compilar y todo ```python debe
tener sintaxis válida.
Uso: python3 probar_ejemplos.py   (requiere g++ y python3)
"""
import glob
import os
import re
import subprocess
import sys
import tempfile

TMP = tempfile.mkdtemp(prefix="ejemplos_")
BLOQUE = re.compile(r"^```(\w+)\n(.*?)^```", re.S | re.M)


def compilar(codigo, nombre):
    src = os.path.join(TMP, nombre + ".cpp")
    exe = os.path.join(TMP, nombre)
    with open(src, "w", encoding="utf-8") as f:
        f.write(codigo)
    r = subprocess.run(["g++", "-std=c++17", "-O2", "-Wall", src, "-o", exe],
                       capture_output=True, text=True)
    return exe if r.returncode == 0 else None, r.stderr


def correr(cmd, entrada):
    r = subprocess.run(cmd, input=entrada, capture_output=True, text=True, timeout=10)
    return r.stdout, r.stderr


def normalizar(s):
    return "\n".join(l.rstrip() for l in s.strip().splitlines())


def main():
    fallas = pruebas = 0
    for md in sorted(glob.glob("[0-9]*.md")):
        texto = open(md, encoding="utf-8").read()
        cpp = py = entrada = None
        n = 0
        for lang, codigo in BLOQUE.findall(texto):
            n += 1
            nombre = f"{md[:-3]}_{n}"
            if lang == "cpp":
                cpp = codigo
                if "main(" in codigo and "#include" in codigo:
                    exe, err = compilar(codigo, nombre)
                    if exe is None:
                        fallas += 1
                        print(f"[NO COMPILA] {md} bloque {n}\n{err}")
            elif lang == "python":
                py = codigo
                try:
                    compile(codigo, nombre, "exec")
                except SyntaxError as e:
                    fallas += 1
                    print(f"[SINTAXIS] {md} bloque {n}: {e}")
            elif lang == "entrada":
                entrada = codigo
            elif lang == "salida":
                esperado = normalizar(codigo)
                for etiqueta, prog in (("C++", cpp), ("Python", py)):
                    if prog is None:
                        fallas += 1
                        print(f"[FALTA {etiqueta}] {md} antes del bloque {n}")
                        continue
                    pruebas += 1
                    if etiqueta == "C++":
                        exe, err = compilar(prog, nombre + "_t")
                        if exe is None:
                            fallas += 1
                            print(f"[NO COMPILA] {md} bloque {n}\n{err}")
                            continue
                        out, err = correr([exe], entrada or "")
                    else:
                        archivo = os.path.join(TMP, nombre + ".py")
                        with open(archivo, "w", encoding="utf-8") as f:
                            f.write(prog)
                        out, err = correr([sys.executable, archivo], entrada or "")
                    if normalizar(out) != esperado:
                        fallas += 1
                        print(f"[SALIDA DISTINTA] {md} ({etiqueta}) antes del bloque {n}")
                        print("  esperado:", esperado.replace("\n", " | "))
                        print("  obtenido:", normalizar(out).replace("\n", " | "))
                        if err:
                            print("  stderr:", err.strip()[:300])
                cpp = py = entrada = None
    print(f"{pruebas} pruebas, {fallas} fallas")
    sys.exit(1 if fallas else 0)


if __name__ == "__main__":
    main()
