# Divisibilidad

**¿Qué es?**

- $a$ es **divisible** entre $b$ (o $b$ es **divisor** de $a$) si la división es exacta: `a % b == 0`.
- Un número es **primo** si tiene exactamente dos divisores: 1 y él mismo (2, 3, 5, 7, 11...). El 1 **no** es primo.
- El **MCD** (máximo común divisor) de $a$ y $b$ es el número más grande que divide a los dos.
- El **MCM** (mínimo común múltiplo) es el número más pequeño que es múltiplo de los dos.

**¿Para qué sirve?** Para revisar si un número es primo, contar divisores, simplificar fracciones (con el MCD) o saber cuándo coinciden dos cosas que se repiten (con el MCM).

## Encontrar los divisores

Los divisores vienen **en pares**: si $i$ divide a $n$, también $n / i$. Basta con probar mientras $i \cdot i \le n$.

```cpp
vector<long long> divs;
for (long long i = 1; i * i <= n; i++) {
    if (n % i == 0) {
        divs.push_back(i);
        if (i != n / i) divs.push_back(n / i);   // su pareja
    }
}
sort(divs.begin(), divs.end());
```

```python
divs = []
i = 1
while i * i <= n:
    if n % i == 0:
        divs.append(i)
        if i != n // i:
            divs.append(n // i)    # su pareja
    i += 1
divs.sort()
```

## ¿Es primo?

Si $n$ no tiene divisores entre 2 y $\sqrt{n}$, es primo.

```cpp
bool esPrimo(long long n) {
    if (n < 2) return false;
    for (long long i = 2; i * i <= n; i++)
        if (n % i == 0) return false;
    return true;
}
```

```python
def es_primo(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True
```

## MCD y MCM

El MCD se calcula con el **algoritmo de Euclides**: $\gcd(a, b) = \gcd(b, a \bmod b)$, y cuando $b = 0$ la respuesta es $a$. Después, $\text{mcm}(a, b) = \frac{a}{\gcd(a, b)} \cdot b$ (dividir primero evita el overflow).

**Librería que necesitas** (agrégala al inicio del programa; en C++ también sirve `bits/stdc++.h`):

```cpp
#include <numeric>
```

```python
import math
```

| Qué | C++ | Python |
|---|---|---|
| MCD | `gcd(a, b)` (C++17) o `__gcd(a, b)` | `math.gcd(a, b)` |
| MCM | `a / gcd(a, b) * b` | `math.lcm(a, b)` (Python 3.9+) |

## Ejemplo

**Problema:** lee $n$ ($1 \le n \le 10^{12}$). Imprime sus divisores en orden y, en otra línea, si es primo (SI o NO).

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    long long n;
    cin >> n;
    vector<long long> divs;
    for (long long i = 1; i * i <= n; i++) {
        if (n % i == 0) {
            divs.push_back(i);
            if (i != n / i) divs.push_back(n / i);
        }
    }
    sort(divs.begin(), divs.end());
    for (int i = 0; i < (int)divs.size(); i++)
        cout << divs[i] << (i + 1 < (int)divs.size() ? " " : "\n");
    cout << (divs.size() == 2 ? "SI" : "NO") << "\n";   // primo = 2 divisores
    return 0;
}
```

```python
n = int(input())
divs = []
i = 1
while i * i <= n:
    if n % i == 0:
        divs.append(i)
        if i != n // i:
            divs.append(n // i)
    i += 1
divs.sort()
print(*divs)
print("SI" if len(divs) == 2 else "NO")    # primo = 2 divisores
```

```entrada
36
```

```salida
1 2 3 4 6 9 12 18 36
NO
```

**Problema:** lee $a$ y $b$ e imprime su MCD y su MCM.

```cpp
#include <bits/stdc++.h>
using namespace std;

long long mcd(long long a, long long b) {
    return b == 0 ? a : mcd(b, a % b);    // Euclides
}

int main() {
    long long a, b;
    cin >> a >> b;
    long long g = mcd(a, b);
    cout << g << " " << a / g * b << "\n";
    return 0;
}
```

```python
import math

a, b = map(int, input().split())
g = math.gcd(a, b)
print(g, a // g * b)
```

```entrada
12 18
```

```salida
6 36
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| La raíz se cuenta dos veces (36 = 6 · 6) | Agrega la pareja solo si `i != n / i` |
| Decir que 1 es primo | Empieza con `if (n < 2) return false;` |
| `i * i` se desborda con $n$ grande | Usa `long long` para `i` y para `n` |
| `a * b / mcd` se desborda | Divide primero: `a / mcd * b` |
