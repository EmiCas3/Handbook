# Sort (ordenamiento)

**¿Qué es?** **Ordenar** es acomodar los elementos de menor a mayor (o al revés). Hay muchos algoritmos para hacerlo (bubble sort, insertion sort, selection sort, quick sort, radix sort...) y unos son mucho más rápidos que otros.

**¿Para qué sirve?**

- Encontrar el mínimo, el máximo o la mediana.
- Juntar los elementos repetidos.
- Tomar "los $k$ más grandes" o "los $k$ más chicos".
- Es requisito para la **búsqueda binaria** (siguiente tema).

## Bubble sort

El más sencillo: recorre el arreglo comparando cada par de vecinos y los **intercambia** si están en el orden incorrecto. En cada pasada, el mayor que falta "sube" hasta el final. Es $O(n^2)$: no sirve para muchos datos.

```cpp
for (int i = 0; i < n; i++)
    for (int j = 0; j + 1 < n - i; j++)
        if (a[j] > a[j + 1])
            swap(a[j], a[j + 1]);
```

```python
for i in range(n):
    for j in range(n - 1 - i):
        if a[j] > a[j + 1]:
            a[j], a[j + 1] = a[j + 1], a[j]
```

## Insertion sort

Como acomodar cartas en la mano: toma cada elemento y lo **inserta** en su lugar entre los que ya están ordenados a su izquierda. También es $O(n^2)$.

```cpp
for (int i = 1; i < n; i++) {
    int x = a[i], j = i - 1;
    while (j >= 0 && a[j] > x) {
        a[j + 1] = a[j];    // recorre a la derecha
        j--;
    }
    a[j + 1] = x;
}
```

```python
for i in range(1, n):
    x, j = a[i], i - 1
    while j >= 0 and a[j] > x:
        a[j + 1] = a[j]     # recorre a la derecha
        j -= 1
    a[j + 1] = x
```

## La función del lenguaje

En la práctica no hace falta programarlos: C++ trae `sort` y Python trae `sort()` y `sorted()`. Son $O(n \log n)$.

**Librería que necesitas** (agrégala al inicio del programa; en C++ también sirve `bits/stdc++.h`):

```cpp
#include <algorithm>
```

```python
# no necesita librería
```
 **En competencias usa siempre estas.**

```cpp
vector<int> v = {5, 2, 9, 1};
sort(v.begin(), v.end());                    // 1 2 5 9
sort(v.begin(), v.end(), greater<int>());    // 9 5 2 1

int a[4] = {5, 2, 9, 1};
sort(a, a + 4);                              // arreglo clásico
```

```python
v = [5, 2, 9, 1]
v.sort()                  # [1, 2, 5, 9]
v.sort(reverse=True)      # [9, 5, 2, 1]
w = sorted(v)             # regresa una lista nueva ordenada
```

| Algoritmo | Complejidad | ¿Cuándo usarlo? |
|---|---|---|
| Bubble sort | $O(n^2)$ | Para entender la idea |
| Insertion sort | $O(n^2)$ | Para entender la idea |
| `sort` / `sorted` | $O(n \log n)$ | Siempre en competencias |

## Ejemplo

**Problema:** lee $n$ números. Imprímelos ordenados de menor a mayor y, en otra línea, de mayor a menor.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    int n;
    cin >> n;
    vector<int> v(n);
    for (int i = 0; i < n; i++) cin >> v[i];

    sort(v.begin(), v.end());
    for (int i = 0; i < n; i++) cout << v[i] << (i + 1 < n ? " " : "\n");

    sort(v.begin(), v.end(), greater<int>());
    for (int i = 0; i < n; i++) cout << v[i] << (i + 1 < n ? " " : "\n");
    return 0;
}
```

```python
n = int(input())
v = list(map(int, input().split()))

v.sort()
print(*v)

v.sort(reverse=True)
print(*v)
```

```entrada
5
4 1 9 7 3
```

```salida
1 3 4 7 9
9 7 4 3 1
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| En Python `v = v.sort()` deja `v` en `None` | Usa solo `v.sort()` o `v = sorted(v)` |
| Con arreglos clásicos se ordena solo una parte | El final es uno después del último: `sort(a, a + n)` |
| TLE por ordenar dentro de un ciclo | Ordena una sola vez, antes del ciclo |
