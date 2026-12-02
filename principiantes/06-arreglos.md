# Arreglos

**¿Qué es?** Imagina una caja grande con cajas pequeñas dentro: eso es un **arreglo**. Guarda varios datos **del mismo tipo** y cada caja pequeña tiene una posición llamada **índice**, que empieza en **0**. En un arreglo de $n$ elementos el último índice es $n - 1$.

```text
Top 4 números favoritos

valor:    3   2   5   1
índice:   0   1   2   3
```

**¿Para qué sirve?** Hasta ahora leías 1, 2 o 3 números. ¿Y si son 100 o 1000? Los arreglos guardan muchos datos para usarlos después, y junto con los ciclos sirven para recorrerlos.

## Declarar y acceder

En C++ está el arreglo clásico (tamaño fijo) y `vector` (puede crecer), que es más cómodo en competencias. En Python se usan **listas**.

```cpp
int top[4] = {3, 2, 5, 1};   // arreglo clásico
cout << top[0] << "\n";      // 3  (primer elemento)
top[2] = 7;                  // cambia el tercero

vector<int> v(5, 0);         // vector de 5 ceros
v.push_back(10);             // agrega al final
cout << v.size() << "\n";    // 6  (cuántos elementos tiene)
```

```python
top = [3, 2, 5, 1]
print(top[0])          # 3  (primer elemento)
print(top[-1])         # 1  (último, solo en Python)
top[2] = 7             # cambia el tercero

v = [0] * 5            # lista de 5 ceros
v.append(10)           # agrega al final
print(len(v))          # 6  (cuántos elementos tiene)
```

## Llenar y recorrer

Para llenar o ver lo que tiene un arreglo se usa un ciclo, generalmente un for.

```cpp
int n;
cin >> n;
vector<int> a(n);
for (int i = 0; i < n; i++) cin >> a[i];        // llenar
for (int i = 0; i < n; i++) cout << a[i] << " ";  // recorrer
```

```python
n = int(input())
a = list(map(int, input().split()))   # llenar (todos en una línea)
for x in a:                           # recorrer
    print(x, end=" ")
```

## Ejemplo

**Problema:** lee $n$ números e imprímelos en orden inverso.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    int n;
    cin >> n;
    vector<int> a(n);
    for (int i = 0; i < n; i++) cin >> a[i];
    for (int i = n - 1; i >= 0; i--) {
        cout << a[i];
        if (i > 0) cout << " ";
    }
    cout << "\n";
    return 0;
}
```

```python
n = int(input())
a = list(map(int, input().split()))
for i in range(n - 1, -1, -1):
    print(a[i], end=" " if i > 0 else "\n")
```

```entrada
4
3 2 5 1
```

```salida
1 5 2 3
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| Usar `a[n]` cuando el último es `a[n-1]` (basura, RE o `IndexError`) | Los índices van de `0` a `n - 1`: el ciclo es `i < n` |
| Arreglo clásico muy grande dentro de `main` y el programa truena | Declara el arreglo fuera de `main` (global) o usa `vector` |
| Un arreglo clásico dentro de `main` empieza con basura | Inicialízalo: `int a[5] = {};` o usa `vector<int> a(n, 0)` |
