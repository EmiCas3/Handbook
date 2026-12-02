# Variables

**¿Qué es?** Una **variable** es un espacio en memoria con nombre, donde guardas un valor. Su **tipo** dice qué guarda (entero, decimal, texto...) y cuánto espacio ocupa.

**¿Para qué sirve?** Para guardar los datos de entrada, los cálculos intermedios y la respuesta. Si el valor no cabe en el tipo que elegiste, el resultado sale mal.

## Declarar variables

En C++ hay que escribir el tipo. En Python no: se decide solo con el valor.

```cpp
int edad = 19;              // entero
long long grande = 8000000000LL;  // entero grande
double precio = 12.5;       // decimal
char letra = 'A';           // un carácter (comillas simples)
bool aprobado = true;       // verdadero o falso
string nombre = "Ana";      // texto (comillas dobles)
```

```python
edad = 19              # int
grande = 8000000000    # int (en Python no hay límite)
precio = 12.5          # float
letra = 'A'            # str de largo 1
aprobado = True        # bool (con mayúscula)
nombre = "Ana"         # str
```

## Tamaño de los enteros

| Tipo | Base 2 | Base 10 | Aproximado |
|---|---|---|---|
| bool | 0 a 1 | 0 a 1 | $1 \cdot 10^0$ |
| char | -128 a 127 | -128 a 127 | $2 \cdot 10^2$ |
| unsigned char | 0 a 255 | 0 a 255 | $2.55 \cdot 10^2$ |
| short | $-2^{15}$ a $2^{15}-1$ | -32,768 a 32,767 | $3.28 \cdot 10^4$ |
| int | $-2^{31}$ a $2^{31}-1$ | -2,147,483,648 a 2,147,483,647 | $2.15 \cdot 10^9$ |
| long long | $-2^{63}$ a $2^{63}-1$ | -9,223,372,036,854,775,808 a 9,223,372,036,854,775,807 | $9.22 \cdot 10^{18}$ |
| unsigned long long | 0 a $2^{64}-1$ | 0 a 18,446,744,073,709,551,615 | $1.84 \cdot 10^{19}$ |

**Regla práctica:** si un valor o un resultado (una suma, una multiplicación) puede pasar de $2 \cdot 10^9$, usa `long long`. En Python los enteros crecen lo necesario.

Si un número no cabe en su tipo hay **overflow** (desbordamiento): el valor "da la vuelta" y obtienes basura sin ningún aviso.

## Tamaño de los decimales

| Tipo | Dígitos de precisión | En Python |
|---|---|---|
| float | 7 | |
| double | 15 | `float` |
| long double | 19 | |

Usa `double` para decimales. Los decimales no son exactos (`0.1 + 0.2` no da exactamente `0.3`), así que no los compares con `==`; revisa si la diferencia es muy pequeña: `abs(a - b) < 1e-9`.

## Casteo

**Castear** es convertir un valor a otro tipo.

```cpp
int a = 7, b = 2;
cout << a / b << "\n";           // 3    (división entera)
cout << (double)a / b << "\n";   // 3.5  (se convierte a antes de dividir)
int x = (int)3.99;               // 3    (se corta, no redondea)
long long p = (long long)a * 1000000000;   // evita el overflow
```

```python
a, b = 7, 2
print(a // b)      # 3    (división entera)
print(a / b)       # 3.5  (en Python / siempre da float)
x = int(3.99)      # 3    (se corta, no redondea)
n = int("42")      # de texto a entero
s = str(42)        # de entero a texto
```

## Ejemplo

**Problema:** lee dos enteros $a$ y $b$ ($1 \le a, b \le 10^9$). Imprime su producto y su promedio con un decimal.

El producto puede llegar a $10^{18}$: en C++ necesita `long long`.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    long long a, b;
    cin >> a >> b;
    long long producto = a * b;
    double promedio = (double)(a + b) / 2;
    cout << producto << "\n";
    cout << fixed << setprecision(1) << promedio << "\n";
    return 0;
}
```

```python
a, b = map(int, input().split())
producto = a * b
promedio = (a + b) / 2
print(producto)
print(f"{promedio:.1f}")
```

```entrada
1000000000 3
```

```salida
3000000000
500000001.5
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| El resultado no cabe en `int` (overflow) y sale un número raro | Usa `long long`. Ojo: `int * int` se calcula como `int`; castea antes: `(long long)a * b` |
| `7 / 2` da `3` en C++ | Convierte a decimal antes de dividir: `(double)a / b` |
| Comparar decimales con `==` falla por errores de redondeo | Compara la diferencia: `abs(a - b) < 1e-9` |
| Confundir `'A'` con `"A"` en C++ | Comillas simples para un `char`, dobles para un `string` |
