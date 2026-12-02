# Búsqueda binaria

**¿Qué es?** Una forma muy rápida de buscar un valor en un arreglo **ordenado**. Miras el elemento de en medio:

- Si es el que buscas, terminaste.
- Si es más grande, el valor solo puede estar en la mitad izquierda.
- Si es más chico, en la mitad derecha.

Cada paso descarta la mitad. Es lo que haces al jugar "adivina el número del 1 al 100": preguntas 50, luego 25 o 75...

**¿Para qué sirve?** Para buscar en $O(\log n)$ en vez de $O(n)$: en un millón de elementos son unos 20 pasos en vez de un millón. Sirve sobre todo cuando hay muchas consultas sobre el mismo arreglo.

**Requisito:** el arreglo debe estar ordenado. Si no lo está, ordénalo una vez al principio.

## A mano

Se guardan dos límites, `izq` y `der`, que marcan dónde puede estar todavía el valor.

```cpp
bool buscar(const vector<int>& v, int x) {
    int izq = 0, der = (int)v.size() - 1;
    while (izq <= der) {
        int mid = izq + (der - izq) / 2;   // el de en medio
        if (v[mid] == x) return true;
        if (v[mid] < x) izq = mid + 1;     // está a la derecha
        else der = mid - 1;                // está a la izquierda
    }
    return false;
}
```

```python
def buscar(v, x):
    izq, der = 0, len(v) - 1
    while izq <= der:
        mid = (izq + der) // 2      # el de en medio
        if v[mid] == x:
            return True
        if v[mid] < x:
            izq = mid + 1           # está a la derecha
        else:
            der = mid - 1           # está a la izquierda
    return False
```

## Con funciones del lenguaje

**Librería que necesitas** (agrégala al inicio del programa; en C++ también sirve `bits/stdc++.h`):

```cpp
#include <algorithm>
```

```python
import bisect
```

| Qué quiero | C++ | Python |
|---|---|---|
| ¿Está `x`? | `binary_search(v.begin(), v.end(), x)` | `bisect_left` y revisar |
| Primer valor ≥ `x` | `lower_bound(v.begin(), v.end(), x)` | `bisect.bisect_left(v, x)` |
| Primer valor > `x` | `upper_bound(v.begin(), v.end(), x)` | `bisect.bisect_right(v, x)` |

En C++ `lower_bound` y `upper_bound` regresan un iterador; para obtener el índice réstale `v.begin()`. En Python ya regresan el índice.

## Ejemplo

**Problema:** lee $n$ números y luego $q$ consultas. Para cada consulta $x$ imprime SI si $x$ está entre los números o NO si no está.

Se ordena una vez, $O(n \log n)$, y cada consulta cuesta $O(\log n)$.

```cpp
#include <bits/stdc++.h>
using namespace std;

bool buscar(const vector<int>& v, int x) {
    int izq = 0, der = (int)v.size() - 1;
    while (izq <= der) {
        int mid = izq + (der - izq) / 2;
        if (v[mid] == x) return true;
        if (v[mid] < x) izq = mid + 1;
        else der = mid - 1;
    }
    return false;
}

int main() {
    int n;
    cin >> n;
    vector<int> v(n);
    for (int i = 0; i < n; i++) cin >> v[i];
    sort(v.begin(), v.end());

    int q;
    cin >> q;
    while (q--) {
        int x;
        cin >> x;
        cout << (buscar(v, x) ? "SI" : "NO") << "\n";
    }
    return 0;
}
```

```python
def buscar(v, x):
    izq, der = 0, len(v) - 1
    while izq <= der:
        mid = (izq + der) // 2
        if v[mid] == x:
            return True
        if v[mid] < x:
            izq = mid + 1
        else:
            der = mid - 1
    return False

n = int(input())
v = sorted(map(int, input().split()))
q = int(input())
for x in map(int, input().split()):
    print("SI" if buscar(v, x) else "NO")
```

```entrada
5
4 1 9 7 3
3
7 2 9
```

```salida
SI
NO
SI
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| Respuestas equivocadas sin ningún aviso | El arreglo debe estar ordenado: haz `sort` antes de buscar |
| Ciclo infinito | Actualiza con `izq = mid + 1` y `der = mid - 1`, nunca solo `mid` |
| Overflow en `(izq + der) / 2` con números grandes | Usa `izq + (der - izq) / 2` |
| TLE por ordenar en cada consulta | Ordena una sola vez al principio |
