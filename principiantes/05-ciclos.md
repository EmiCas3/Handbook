# Ciclos

**¿Qué es?** Un **ciclo** repite un bloque de código siguiendo una regla. Es como cuando te mandan a lavar los trastes: en vez de decirte "lava un traste" diez veces, te dicen "lava trastes hasta que no quede ninguno".

**¿Para qué sirve?**

- Repetir una tarea sin escribirla muchas veces.
- Recorrer datos (leer $n$ números, revisar cada letra de una palabra).
- Automatizar procesos que siguen un patrón.

## For

Repite un número **fijo** de veces usando un contador (iterador). Tiene tres partes:

- **Inicialización:** se ejecuta una sola vez, al principio.
- **Condición:** se revisa antes de cada vuelta; si es falsa, el ciclo termina.
- **Actualización:** se ejecuta al final de cada vuelta.

En Python se recorre un `range(inicio, fin, paso)`; el `fin` **no** se incluye.

```cpp
for (int i = 0; i < 5; i++) cout << i << " ";        // 0 1 2 3 4
for (int i = 1; i <= 10; i += 2) cout << i << " ";   // 1 3 5 7 9
for (int i = 5; i >= 1; i--) cout << i << " ";       // 5 4 3 2 1
```

```python
for i in range(5): print(i, end=" ")          # 0 1 2 3 4
for i in range(1, 11, 2): print(i, end=" ")   # 1 3 5 7 9
for i in range(5, 0, -1): print(i, end=" ")   # 5 4 3 2 1
```

Se empieza desde 0 porque los arreglos (siguiente tema) también empiezan en 0.

## While

Repite **mientras** la condición sea verdadera. La condición se revisa al inicio, así que si es falsa desde el principio, nunca entra.

```cpp
// cuenta los dígitos de n (n > 0)
int digitos = 0;
while (n > 0) {
    n /= 10;        // quita el último dígito
    digitos++;
}
```

```python
# cuenta los dígitos de n (n > 0)
digitos = 0
while n > 0:
    n //= 10        # quita el último dígito
    digitos += 1
```

## Do while

Igual que el while, pero revisa la condición **al final**: se ejecuta al menos una vez, sí o sí. Python no tiene do while; se imita con `while True` y `break`.

```cpp
int x;
do {
    cin >> x;
} while (x < 0);    // vuelve a leer mientras x sea negativo
```

```python
while True:
    x = int(input())
    if x >= 0:
        break       # sale del ciclo
```

## Diferencias

| Ciclo | Cuándo usarlo | ¿Se puede ejecutar 0 veces? |
|---|---|---|
| for | Sabes cuántas veces quieres repetir | Sí |
| while | Repites mientras se cumpla una condición | Sí |
| do while | Igual que while, pero al menos una vez | No |

- `break` **termina** el ciclo de inmediato.
- `continue` **salta** a la siguiente vuelta.

## Ejemplo

**Problema:** te dan un número $x$. Súmale 2 cinco veces e imprime el valor de $x$ después de cada suma.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    int x;
    cin >> x;
    for (int i = 0; i < 5; i++) {
        x += 2;
        cout << x << "\n";
    }
    return 0;
}
```

```python
x = int(input())
for i in range(5):
    x += 2
    print(x)
```

```entrada
3
```

```salida
5
7
9
11
13
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| Ciclo infinito: el programa nunca termina | Revisa que la variable de la condición cambie en cada vuelta (`i++`, `n /= 10`) |
| Da una vuelta de más o de menos | Revisa `<` contra `<=` y prueba con $n = 1$ |
| `range(1, n)` no llega a `n` | El fin no se incluye: usa `range(1, n + 1)` |
| `for (...);` con punto y coma repite un ciclo vacío | Quita el `;` después del paréntesis |
