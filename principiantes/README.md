# Handbook de Fundamentos (principiantes)

Versión para principiantes del handbook: explica desde cero cada tema del curso de **Fundamentos de Programación Competitiva** de CPU, con ejemplos en **C++ y Python**.

Cada tema tiene: qué es, para qué sirve, cómo se usa, un ejemplo completo con entrada y salida, y errores comunes con cómo corregirlos. Al final viene una hoja de referencia rápida.

El PDF ya compilado es `handbook-principiantes.pdf`.

## Compilar

Desde esta carpeta (mismos requisitos que el handbook principal: `make`, `pandoc` y LaTeX):

```bash
make          # genera handbook-principiantes.pdf
make test     # compila y ejecuta todos los ejemplos (necesita g++ y python3)
make clean
```

Reutiliza `../style.tex` y `../scripts/handbook.lua` del handbook principal, así que se ve igual.

## Agregar o editar un tema

1. Edita o crea un archivo `NN-tema.md` (el número define el orden).
2. Usa bloques ` ```cpp ` y ` ```python ` para el código, y ` ```entrada ` / ` ```salida ` para el ejemplo.
3. Corre `make test` para comprobar que los dos programas dan la salida esperada, y luego `make`.
