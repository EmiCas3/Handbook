# Introducción

## ¿Cómo está organizado este handbook?

Cada tema sigue el mismo orden:

1. **¿Qué es?** y **¿Para qué sirve?** La idea en pocas palabras.
2. **Lo que vas a aprender**, en C++ y en Python, directo al grano.
3. **Ejemplo:** un programa completo con su entrada y su salida.
4. **Errores comunes** y cómo corregirlos.

Al final está la **hoja de referencia rápida** con lo más usado de los dos lenguajes.

## ¿Qué es la programación competitiva?

Resolver problemas con un programa. Cada problema trae un **enunciado**, el formato de la **entrada** y de la **salida**, los **límites** (qué tan grandes son los datos) y **ejemplos**. Tu código no lo revisa una persona: lo revisa un **juez en línea** (omegaUp, Codeforces, CSES...).

## ¿Cómo funciona un juez en línea?

El juez es un programa automático. Cuando envías tu solución pasa esto:

1. **Eliges el lenguaje** en el que escribiste tu código (por ejemplo C++17 o Python 3).
2. **Lo compila** (si es C++) o lo prepara para ejecutarlo (si es Python).
3. **Lo ejecuta muchas veces**, una por cada **caso de prueba** secreto. En cada una le pasa la entrada como si alguien la escribiera en el teclado.
4. **Guarda todo lo que tu programa imprime** y lo compara, carácter por carácter, con la respuesta correcta que tiene guardada.
5. **Revisa los límites:** si tu programa tarda más del tiempo permitido (normalmente 1 o 2 segundos) o usa demasiada memoria, lo detiene.
6. **Te da un veredicto.** Basta con que falle un solo caso para que no sea aceptado.

```text
  entrada secreta  -->  tu programa  -->  tu salida
                                              |
                     salida correcta  -->  ¿son iguales?  -->  veredicto
```

| Veredicto | Significa | Qué revisar |
|---|---|---|
| AC | Accepted: pasó todos los casos | Nada, ¡felicidades! |
| WA | Wrong Answer: alguna salida no coincide | La lógica, casos especiales y que no imprimas texto extra |
| TLE | Time Limit Exceeded: tardó demasiado | La complejidad del algoritmo |
| MLE | Memory Limit Exceeded: usó demasiada memoria | Arreglos demasiado grandes |
| RE | Runtime Error: el programa tronó | Índices fuera de rango, división entre 0 |
| CE | Compilation Error: no compila | Errores de sintaxis o el lenguaje elegido |

Dos cosas que hay que tener claras desde el principio:

- **Nadie lee tu salida, solo se compara.** Por eso no tiene sentido imprimir mensajes como "Ingresa un número:" o "El resultado es:"; de hecho, hacen que la respuesta esté mal. Se explica a detalle en *Entrada y salida*.
- **Elige el lenguaje correcto al enviar.** El juez usa el lenguaje que tú seleccionas para compilar y ejecutar tu código. Si escribiste en C++ pero dejaste seleccionado Python (o al revés), te dará CE o RE aunque tu solución esté bien. Para C++ elige la versión más reciente que ofrezca (C++17 o C++20); para Python elige Python 3. Algunos jueces, como Codeforces, también ofrecen **PyPy 3**, que ejecuta el mismo código de Python bastante más rápido.

## C++ y Python

| | C++ | Python |
|---|---|---|
| Tipo de lenguaje | Compilado | Interpretado |
| Velocidad | Muy rápido | 10 a 50 veces más lento |
| Código | Más largo, hay que declarar tipos | Más corto |
| Enteros | Tienen un tamaño máximo | No tienen límite |

- **Compilado:** antes de ejecutarse, todo el código se traduce a un programa (un `.exe`).
- **Interpretado:** el código se lee y se ejecuta línea por línea.

## Tu primer programa en C++

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    cout << "Hola mundo!" << "\n";
    return 0;
}
```

```python
print("Hola mundo!")
```

| Parte | Qué significa |
|---|---|
| `#include` | Agrega una librería a tu programa |
| `<bits/stdc++.h>` | Incluye de una vez casi todas las librerías de C++ (entrada y salida, matemáticas, `string`, `vector`, `sort`...). Así no tienes que acordarte de cada una |
| `using namespace std;` | Permite escribir `cout` en vez de `std::cout` |
| `int main()` | La puerta principal: el programa empieza aquí. Todo tu código va dentro |
| `cout` | Imprime en pantalla (*c out*: "c afuera") |
| `return 0;` | Le avisa al sistema operativo que todo terminó bien |

Todos los ejemplos de este handbook empiezan así. En Python no hace falta nada de esto: el código se ejecuta de arriba hacia abajo.

**Para compilar y ejecutar** desde la terminal (en Windows el programa se llama `programa.exe`):

```text
g++ programa.cpp -o programa   ->   ./programa
python3 programa.py
```
