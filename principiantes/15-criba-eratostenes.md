# Criba de Eratóstenes

**¿Qué es?** Un algoritmo para encontrar **todos los primos** hasta un número $n$ de una sola vez:

1. Marca todos los números del 2 al $n$ como "posibles primos".
2. Toma el primer número sin tachar (el 2): es primo. Tacha todos sus múltiplos (4, 6, 8...).
3. Pasa al siguiente sin tachar (el 3): es primo. Tacha sus múltiplos (9, 12, 15...).
4. Repite. Los que queden sin tachar son primos.

```text
2  3  ~4  5  ~6  7  ~8  ~9  ~10  11  ~12  13  ~14  ~15  ~16  17 ...
(~ = tachado)
```

**¿Para qué sirve?** Cuando necesitas saber si **muchos** números son primos. Revisar cada número uno por uno cuesta $O(n\sqrt{n})$; la criba cuesta $O(n \log \log n)$, casi lineal. Después de construirla, saber si $x$ es primo es solo ver `esPrimo[x]`: $O(1)$.

## Implementación

Dos detalles la hacen rápida:

- Solo se tacha con los primos $p$ tales que $p \cdot p \le n$.
- Los múltiplos de $p$ se tachan desde $p \cdot p$; los más chicos ya los tachó un primo anterior.

```cpp
vector<bool> esPrimo(n + 1, true);
esPrimo[0] = esPrimo[1] = false;
for (long long p = 2; p * p <= n; p++)
    if (esPrimo[p])
        for (long long m = p * p; m <= n; m += p)
            esPrimo[m] = false;          // tacha los múltiplos de p
```

```python
es_primo = [True] * (n + 1)
es_primo[0] = es_primo[1] = False
p = 2
while p * p <= n:
    if es_primo[p]:
        for m in range(p * p, n + 1, p):
            es_primo[m] = False           # tacha los múltiplos de p
    p += 1
```

## Ejemplo

**Problema:** lee $n$ ($2 \le n \le 10^6$). Imprime todos los primos menores o iguales a $n$ y, en otra línea, cuántos son.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    int n;
    cin >> n;
    vector<bool> esPrimo(n + 1, true);
    esPrimo[0] = esPrimo[1] = false;
    for (long long p = 2; p * p <= n; p++)
        if (esPrimo[p])
            for (long long m = p * p; m <= n; m += p)
                esPrimo[m] = false;

    vector<int> primos;
    for (int i = 2; i <= n; i++)
        if (esPrimo[i]) primos.push_back(i);

    for (int i = 0; i < (int)primos.size(); i++)
        cout << primos[i] << (i + 1 < (int)primos.size() ? " " : "\n");
    cout << primos.size() << "\n";
    return 0;
}
```

```python
n = int(input())
es_primo = [True] * (n + 1)
es_primo[0] = es_primo[1] = False
p = 2
while p * p <= n:
    if es_primo[p]:
        for m in range(p * p, n + 1, p):
            es_primo[m] = False
    p += 1

primos = [i for i in range(2, n + 1) if es_primo[i]]
print(*primos)
print(len(primos))
```

```entrada
30
```

```salida
2 3 5 7 11 13 17 19 23 29
10
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| 0 y 1 salen como primos | Márcalos como falsos antes de empezar |
| Error o RE al usar `esPrimo[n]` | El arreglo es de tamaño $n + 1$ |
| Con $n = 10^{12}$ no cabe en memoria | Para un solo número grande usa el método de $\sqrt{n}$ del tema anterior |
| TLE por construir la criba en cada caso de prueba | Constrúyela una vez al inicio, con el límite máximo |
