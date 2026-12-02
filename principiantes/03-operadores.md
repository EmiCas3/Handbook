# Operadores

**¿Qué es?** Los símbolos que hacen cálculos y comparaciones con tus variables: sumar, restar, ver si un número es mayor que otro, etc.

**¿Para qué sirve?** Para convertir la idea de un problema en cálculos. Casi toda línea de código usa alguno.

## Operaciones básicas

| Operación | C++ | Python | Con 7 y 2 |
|---|---|---|---|
| Suma | `a + b` | `a + b` | 9 |
| Resta | `a - b` | `a - b` | 5 |
| Multiplicación | `a * b` | `a * b` | 14 |
| División entera | `a / b` | `a // b` | 3 |
| División con decimales | `(double)a / b` | `a / b` | 3.5 |
| Residuo (módulo) | `a % b` | `a % b` | 1 |

El **módulo** da el residuo de la división: `n % 2 == 0` dice si `n` es par y `n % 10` da su último dígito.

## Asignación, incremento y comparación

| Operador | Significa | Ejemplo |
|---|---|---|
| `=` | Asigna un valor | `x = 5` |
| `==` | Compara si son iguales | `x == 5` |
| `+=` `-=` `*=` `/=` | Opera y guarda | `x += 3` es `x = x + 3` |
| `++` `--` | Suma o resta 1 (solo C++) | `x++` |
| `!=` `<` `>` `<=` `>=` | Distinto, menor, mayor... | `x != 0` |

En Python no existen `++` ni `--`: se escribe `x += 1`.

## Exponenciales, logaritmos y raíces

**Librería que necesitas** (agrégala al inicio del programa; en C++ también sirve `bits/stdc++.h`):

```cpp
#include <cmath>
```

```python
import math
```

| Función | C++ | Python | Ejemplo |
|---|---|---|---|
| Raíz cuadrada | `sqrt(x)` | `math.sqrt(x)` | `sqrt(25)` = 5 |
| Raíz cúbica | `cbrt(x)` | `x ** (1/3)` | `cbrt(27)` = 3 |
| Potencia | `pow(a, b)` | `a ** b` | `pow(2, 10)` = 1024 |
| Logaritmo base 10 | `log10(x)` | `math.log10(x)` | `log10(1000)` = 3 |
| Logaritmo base 2 | `log2(x)` | `math.log2(x)` | `log2(8)` = 3 |
| Logaritmo natural | `log(x)` | `math.log(x)` | `log(1)` = 0 |
| Valor absoluto | `abs(x)` | `abs(x)` | `abs(-7)` = 7 |
| Redondear hacia arriba | `ceil(x)` | `math.ceil(x)` | `ceil(4.2)` = 5 |
| Redondear hacia abajo | `floor(x)` | `math.floor(x)` | `floor(4.8)` = 4 |
| Redondear | `round(x)` | `round(x)` | `round(4.6)` = 5 |
| Quitar decimales | `trunc(x)` | `math.trunc(x)` | `trunc(-4.8)` = -4 |

Estas funciones de C++ regresan `double`. Para potencias de enteros grandes es más seguro multiplicar en un ciclo.

## División hacia arriba

Para redondear hacia arriba una división de enteros positivos sin usar decimales ("¿cuántas cajas de $k$ necesito para $n$ cosas?"):

```cpp
long long cajas = (n + k - 1) / k;
```

```python
cajas = (n + k - 1) // k
```

## Ejemplo

**Problema:** lee los dos catetos de un triángulo rectángulo. Imprime la hipotenusa redondeada y cuántos dígitos tiene.

La hipotenusa es $\sqrt{a^2 + b^2}$ y la cantidad de dígitos de un número $x \ge 1$ es $\lfloor \log_{10} x \rfloor + 1$.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    double a, b;
    cin >> a >> b;
    double hip = sqrt(pow(a, 2) + pow(b, 2));   // hipotenusa
    int digitos = floor(log10(hip)) + 1;        // dígitos de hip
    cout << round(hip) << "\n";
    cout << digitos << "\n";
    return 0;
}
```

```python
import math

a, b = map(float, input().split())
hip = math.sqrt(a ** 2 + b ** 2)             # hipotenusa
digitos = math.floor(math.log10(hip)) + 1    # dígitos de hip
print(round(hip))
print(digitos)
```

```entrada
6 8
```

```salida
10
2
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| En Python `7 / 2` da `3.5` | Para división entera usa `//` |
| Usar `=` para comparar | `=` asigna; para comparar usa `==` |
| Escribir `2 ^ 3` esperando 8 (`^` es XOR) | Usa `pow(2, 3)` en C++ o `2 ** 3` en Python |
| Módulo de negativos: en C++ `-7 % 3` da `-1` | Si necesitas un residuo positivo: `((a % m) + m) % m` |
| En Python `round(2.5)` da `2` | Si necesitas redondear .5 hacia arriba: `math.floor(x + 0.5)` |
