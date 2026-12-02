# Entrada y salida

**¿Qué es?**

- **Entrada:** los datos que recibe tu programa (lo que escribes en el teclado o lo que manda el juez).
- **Salida:** lo que tu programa imprime en pantalla.

**¿Para qué sirve?** Todo problema empieza leyendo datos y termina imprimiendo una respuesta. Si lees mal o imprimes con otro formato, el juez marca WA aunque tu idea sea correcta.

## Leer datos

- **C++:** `cin >>`. Da igual si los datos vienen en la misma línea o en varias.
- **Python:** `input()` lee **una línea completa como texto**; conviértela con `int()`, `float()`, etc.

```cpp
int a, b;
cin >> a >> b;          // dos enteros
double x;
cin >> x;               // un número con decimales
string nombre;
cin >> nombre;          // una palabra
```

```python
a = int(input())                         # una línea con un entero
a, b = map(int, input().split())         # una línea con dos enteros
nums = list(map(int, input().split()))   # una línea con varios enteros
x = float(input())                       # un número con decimales
nombre = input()                         # una línea de texto
```

## Imprimir

| Quiero imprimir | C++ | Python |
|---|---|---|
| Un valor y saltar de línea | `cout << x << "\n";` | `print(x)` |
| Sin saltar de línea | `cout << x;` | `print(x, end="")` |
| Separados por espacio | `cout << x << " " << y;` | `print(x, y)` |
| Sin separador | `cout << x << y;` | `print(x, y, sep="")` |

En C++ usa `"\n"` en lugar de `endl`: hacen lo mismo, pero `endl` es más lento.

## Imprimir una cantidad exacta de decimales

**Librería que necesitas** (agrégala al inicio del programa; en C++ también sirve `bits/stdc++.h`):

```cpp
#include <iomanip>
```

```python
# no necesita librería
```

- `fixed` hace que el número se imprima con punto decimal (nunca como `1e+06`).
- `setprecision(k)` indica cuántos decimales imprimir.
- Los dos se quedan activos para todo lo que imprimas después.

En Python se usa un *f-string* con `:.kf`, donde `k` es la cantidad de decimales.

```cpp
double pi = 3.14159265;
cout << fixed << setprecision(2) << pi << "\n";   // 3.14
cout << setprecision(4) << pi << "\n";            // 3.1416
cout << setprecision(0) << pi << "\n";            // 3
```

```python
pi = 3.14159265
print(f"{pi:.2f}")    # 3.14
print(f"{pi:.4f}")    # 3.1416
print(f"{pi:.0f}")    # 3
```

| Decimales | C++ | Python |
|---|---|---|
| 2 | `cout << fixed << setprecision(2) << x;` | `print(f"{x:.2f}")` |
| $k$ | `cout << fixed << setprecision(k) << x;` | `print(f"{x:.{k}f}")` |
| Estilo C | `printf("%.2f\n", x);` | `print("%.2f" % x)` |

Sin `fixed`, `setprecision(k)` cuenta **dígitos en total**, no decimales: `setprecision(2)` imprime `3.1`.

## Ejemplo

**Problema:** lee las tres calificaciones de un alumno e imprime su promedio con exactamente 2 decimales.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    double a, b, c;
    cin >> a >> b >> c;
    double promedio = (a + b + c) / 3;
    cout << fixed << setprecision(2) << promedio << "\n";
    return 0;
}
```

```python
a, b, c = map(float, input().split())
promedio = (a + b + c) / 3
print(f"{promedio:.2f}")
```

```entrada
9 8 8
```

```salida
8.33
```

## Errores comunes

### Imprimir texto extra (el error más común)

En las clases de programación de la universidad, los programas se hacen pensando en **una persona** que los va a usar: por eso se acostumbra escribir "Ingresa un número:" antes de leer y "El resultado es:" antes de la respuesta.

En programación competitiva tu programa no lo usa una persona, lo usa **el juez**. El juez no lee instrucciones: solo compara lo que imprimes con la respuesta correcta, carácter por carácter. Cualquier texto de más hace que las salidas ya no sean iguales y el veredicto es **WA**, aunque el cálculo esté perfecto.

**Regla:** en todo momento, lo único que se imprime es la respuesta, exactamente con el formato que pide la sección *Salida* del problema. Ni más texto, ni menos.

Por ejemplo, para un problema que pide la suma de dos números:

```cpp
// MAL: pensado para una persona
cout << "Ingresa dos numeros: ";
cin >> a >> b;
cout << "El resultado es: " << a + b << "\n";
```

```cpp
// BIEN: pensado para el juez
cin >> a >> b;
cout << a + b << "\n";
```

Con la entrada `3 4`, esto es lo que compara el juez:

```text
Salida correcta:     7
Versión MAL:         Ingresa dos numeros: El resultado es: 7     -> WA
Versión BIEN:        7                                           -> AC
```

En Python pasa lo mismo con `input("Ingresa un numero: ")`: el texto entre paréntesis **también se imprime**. Usa siempre `input()` vacío.

### Otros errores

| Error | Cómo corregirlo |
|---|---|
| En Python, `input()` regresa texto: `"2" + "3"` da `"23"` | Convierte lo que lees: `int(input())`, `float(input())` |
| Leer `3 4` con `int(input())` truena | Si la línea trae varios números usa `map(int, input().split())` |
| Salen menos decimales de los que pide el problema | Agrega `fixed` antes de `setprecision(k)` |
| Espacios o saltos de línea de más o de menos | Revisa el formato de la sección *Salida* y compáralo con tu salida en los ejemplos |
