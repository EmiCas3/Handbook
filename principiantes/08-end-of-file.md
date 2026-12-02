# End Of File (EOF)

**¿Qué es?** **EOF** (*End Of File*, fin de archivo) es una señal interna, no un carácter visible, que indica que ya no hay más datos por leer.

**¿Para qué sirve?** Hasta ahora los problemas te decían cuántos datos venían. Algunos no lo dicen: solo te dan una lista y tienes que leer **hasta que se acabe**. El programa se detiene cuando llega el EOF.

## Leer hasta EOF

En C++, `cin >> x` da "falso" cuando ya no pudo leer, así que se pone directo como condición del `while`. En Python se recorre `sys.stdin` o se lee todo de una vez.

**Librería que necesitas** (agrégala al inicio del programa; en C++ también sirve `bits/stdc++.h`):

```cpp
// no necesita librería extra
```

```python
import sys
```

```cpp
int x;
while (cin >> x) {              // se repite mientras haya datos
    // usar x
}

string linea;
while (getline(cin, linea)) {   // línea por línea
    // usar linea
}
```

```python
import sys

for linea in sys.stdin:             # línea por línea hasta EOF
    nums = list(map(int, linea.split()))

datos = sys.stdin.read().split()    # todo de una vez, separado por espacios
```

## Mandar EOF desde el teclado

Al probar a mano, después de tu entrada presiona **Ctrl + D** (Linux y Mac) o **Ctrl + Z y Enter** (Windows). Si usas un archivo (`< entrada.txt`) el EOF llega solo.

## Ejemplo

**Problema:** lee números hasta el final de la entrada. Después de leer cada uno, imprime la suma acumulada hasta ese momento.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    long long n, suma = 0;
    while (cin >> n) {
        suma += n;
        cout << suma << " ";
    }
    cout << "\n";
    return 0;
}
```

```python
import sys

suma = 0
for n in map(int, sys.stdin.read().split()):
    suma += n
    print(suma, end=" ")
print()
```

```entrada
1 2 3 4
```

```salida
1 3 6 10
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| Esperar una cantidad de datos que el problema no da | Si no te dan $n$, lee con `while (cin >> x)` o `sys.stdin` |
| Al probar a mano, el programa "se queda esperando" | Manda el EOF: Ctrl + D (Linux/Mac) o Ctrl + Z y Enter (Windows) |
| En Python una línea vacía rompe el `map` | Sáltala: `if not linea.strip(): continue` |
