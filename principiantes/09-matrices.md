# Matrices

**¿Qué es?** El siguiente nivel de las variables:

- **Nivel 1:** una variable guarda un valor (`int numero = 1`).
- **Nivel 2:** un arreglo guarda una fila de valores (`int top[4]`).
- **Nivel 3:** una **matriz** guarda datos del mismo tipo en **filas y columnas**.

Cada casilla se identifica con dos índices, `m[fila][columna]`, ambos desde 0.

```text
Top 4 números favoritos de Emi, Alex y Fer

             col 0  col 1  col 2  col 3
Emi  fila 0     3      2      5      1
Alex fila 1     5      6      2      0
Fer  fila 2     2      1      8      6        m[1][2] vale 2
```

**¿Para qué sirve?** Para representar tableros (ajedrez, gato), mapas en cuadrícula, laberintos y tablas de datos.

## Declarar, llenar y recorrer

Para llenar y recorrer una matriz se usan **dos ciclos**: uno para las filas y, adentro, otro para las columnas.

```cpp
int n = 3, k = 4;
int m[3][4];                                     // matriz clásica
vector<vector<int>> v(n, vector<int>(k, 0));     // n filas, k columnas, en 0

for (int i = 0; i < n; i++)          // filas
    for (int j = 0; j < k; j++)      // columnas
        cin >> v[i][j];
```

```python
n, k = 3, 4
v = [[0] * k for _ in range(n)]      # n filas, k columnas, en 0

# leer: cada fila viene en una línea
v = [list(map(int, input().split())) for _ in range(n)]
```

**Cuidado en Python:** no crees la matriz con `[[0] * k] * n`. Eso hace `n` copias de **la misma** fila: al cambiar una casilla cambian todas las filas.

## ¿Se pueden más dimensiones?

Sí (por ejemplo `int cubo[10][10][10]`), pero hay que cuidar el tiempo, la memoria y que el código se entienda.

## Ejemplo

**Problema:** lee una matriz de $n$ filas y $k$ columnas e imprime su **transpuesta**: las filas se vuelven columnas (la casilla `[i][j]` pasa a `[j][i]`).

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    int n, k;
    cin >> n >> k;
    vector<vector<int>> m(n, vector<int>(k));
    for (int i = 0; i < n; i++)
        for (int j = 0; j < k; j++)
            cin >> m[i][j];

    for (int j = 0; j < k; j++) {        // k filas en la transpuesta
        for (int i = 0; i < n; i++) {
            cout << m[i][j];
            if (i + 1 < n) cout << " ";
        }
        cout << "\n";
    }
    return 0;
}
```

```python
n, k = map(int, input().split())
m = [list(map(int, input().split())) for _ in range(n)]

for j in range(k):                   # k filas en la transpuesta
    fila = [m[i][j] for i in range(n)]
    print(*fila)                     # * imprime la lista separada por espacios
```

```entrada
3 4
3 2 5 1
5 6 2 0
2 1 8 6
```

```salida
3 5 2
2 6 1
5 2 8
1 0 6
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| Confundir filas con columnas | Usa siempre `i` para filas y `j` para columnas: `m[i][j]` |
| En Python, al cambiar una casilla cambian todas las filas | Crea la matriz con `[[0] * k for _ in range(n)]`, no con `[[0] * k] * n` |
| Salirse de los bordes al revisar vecinos | Antes de usar `m[ni][nj]`, revisa `0 <= ni < n` y `0 <= nj < k` |
| Matriz clásica grande dentro de `main` y el programa truena | Declárala fuera de `main` (global) |
