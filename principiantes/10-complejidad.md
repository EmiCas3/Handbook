# Tiempo de complejidad

**¿Qué es?** Una forma de medir cómo **crece** el número de operaciones de tu programa cuando crece la entrada $n$. Se escribe con la notación **Big O**: $O(1)$, $O(n)$, $O(n^2)$...

Big O se queda solo con lo que más crece: quita constantes y términos pequeños. Por ejemplo, bubble sort hace $\frac{n(n-1)}{2}$ comparaciones, que en Big O es $O(n^2)$.

**¿Para qué sirve?** Queremos programas **eficaces** (resuelven el problema) y **eficientes** (lo resuelven con pocos recursos). Los jueces dan un límite de tiempo (1 o 2 segundos): si tu algoritmo hace demasiadas operaciones, te dan TLE aunque la respuesta sea correcta.

Con la complejidad sabes **antes de programar** si tu idea va a entrar en tiempo.

## Contar operaciones

| Código | Complejidad |
|---|---|
| Una operación o una fórmula | $O(1)$ |
| Un ciclo que se divide a la mitad cada vuelta | $O(\log n)$ |
| Un ciclo de $n$ vueltas | $O(n)$ |
| Ordenar con `sort` | $O(n \log n)$ |
| Dos ciclos anidados de $n$ vueltas | $O(n^2)$ |
| Tres ciclos anidados | $O(n^3)$ |

```cpp
for (int i = 0; i < n; i++) suma += a[i];       // O(n)

for (int i = 0; i < n; i++)                     // O(n^2)
    for (int j = 0; j < n; j++)
        if (a[i] + a[j] == objetivo) cnt++;

while (n > 1) { n /= 2; pasos++; }              // O(log n)
```

```python
for x in a:                                     # O(n)
    suma += x

for i in range(n):                              # O(n^2)
    for j in range(n):
        if a[i] + a[j] == objetivo:
            cnt += 1

while n > 1:                                    # O(log n)
    n //= 2
    pasos += 1
```

## ¿Qué complejidad necesito?

Una computadora hace unas $10^8$ operaciones por segundo en C++ (en Python, unas $10^7$). Fíjate en el límite de $n$ del problema:

| $n$ máximo | Complejidad que pasa |
|---|---|
| $\le 10$ | $O(n!)$ |
| $\le 20$ | $O(2^n)$ |
| $\le 500$ | $O(n^3)$ |
| $\le 5{,}000$ | $O(n^2)$ |
| $\le 10^6$ | $O(n \log n)$ |
| $\le 10^8$ | $O(n)$ |
| más | $O(\log n)$ u $O(1)$ |

Por ejemplo, buscar un número en un arreglo de un millón de elementos revisando uno por uno toma hasta un millón de pasos, $O(n)$; con búsqueda binaria toma unos 20, $O(\log n)$.

## Ejemplo

**Problema:** lee $n$ ($1 \le n \le 10^9$) e imprime $1 + 2 + \dots + n$.

Con un ciclo serían hasta $10^9$ vueltas: $O(n)$, demasiado lento. Con la fórmula de Gauss, $\frac{n(n+1)}{2}$, es una sola operación: $O(1)$.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    long long n;
    cin >> n;
    // Lento, O(n):  for (long long i = 1; i <= n; i++) suma += i;
    long long suma = n * (n + 1) / 2;   // rápido, O(1)
    cout << suma << "\n";
    return 0;
}
```

```python
n = int(input())
# Lento, O(n):  suma = sum(range(1, n + 1))
suma = n * (n + 1) // 2   # rápido, O(1)
print(suma)
```

```entrada
1000000000
```

```salida
500000000500000000
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| TLE por un algoritmo demasiado lento | Antes de programar, revisa el límite de $n$ en la tabla de complejidades |
| Ciclos escondidos: `x in lista` dentro de un ciclo es $O(n^2)$ | Ordena y usa búsqueda binaria, o recorre una sola vez |
| Una solución pasa en C++ pero da TLE en Python | Busca una complejidad menor o envíala en C++ (o en PyPy 3) |
