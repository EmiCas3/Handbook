# Hoja de referencia rápida

## Entrada y salida

| Qué | C++ | Python |
|---|---|---|
| Leer un entero | `cin >> n;` | `n = int(input())` |
| Leer varios en una línea | `cin >> a >> b;` | `a, b = map(int, input().split())` |
| Leer una lista | `for (...) cin >> v[i];` | `v = list(map(int, input().split()))` |
| Leer una línea con espacios | `getline(cin, s);` | `s = input()` |
| Imprimir y saltar línea | `cout << x << "\n";` | `print(x)` |
| Imprimir con 2 decimales | `cout << fixed << setprecision(2) << x;` | `print(f"{x:.2f}")` |
| Leer hasta EOF | `while (cin >> x)` | `for linea in sys.stdin:` |

## Tipos y operadores

| Qué | C++ | Python |
|---|---|---|
| Entero grande | `long long` | `int` |
| Decimal | `double` | `float` |
| División entera | `a / b` | `a // b` |
| Residuo | `a % b` | `a % b` |
| Potencia | `pow(a, b)` | `a ** b` |
| Raíz cuadrada | `sqrt(x)` | `math.sqrt(x)` |
| Y / O / NO | `&&` / `\|\|` / `!` | `and` / `or` / `not` |
| Ternario | `c ? a : b` | `a if c else b` |

## Ciclos, arreglos y strings

| Qué | C++ | Python |
|---|---|---|
| Ciclo de 0 a n-1 | `for (int i = 0; i < n; i++)` | `for i in range(n):` |
| Arreglo de n ceros | `vector<int> v(n, 0);` | `v = [0] * n` |
| Matriz n x k | `vector<vector<int>> m(n, vector<int>(k));` | `m = [[0] * k for _ in range(n)]` |
| Agregar al final | `v.push_back(x);` | `v.append(x)` |
| Tamaño | `v.size()` | `len(v)` |
| Ordenar | `sort(v.begin(), v.end());` | `v.sort()` |
| Ordenar al revés | `sort(v.begin(), v.end(), greater<int>());` | `v.sort(reverse=True)` |
| Invertir | `reverse(v.begin(), v.end());` | `v[::-1]` |
| Parte de un string | `s.substr(i, n)` | `s[i:i+n]` |

## Funciones

| Qué | C++ | Python |
|---|---|---|
| Función que regresa un valor | `int doble(int x)` y `return` | `def doble(x):` y `return` |
| Función que no regresa nada | `void saludar() { ... }` | `def saludar(): ...` |
| Parámetro por referencia | `void f(int &x)` | Regresar el valor con `return` |
| Vector sin copiarlo | `f(const vector<int> &v)` | Las listas no se copian |

## Matemáticas

| Qué | C++ | Python |
|---|---|---|
| MCD | `gcd(a, b)` | `math.gcd(a, b)` |
| MCM | `a / gcd(a, b) * b` | `math.lcm(a, b)` |
| División hacia arriba | `(a + b - 1) / b` | `(a + b - 1) // b` |
| Búsqueda binaria | `lower_bound(v.begin(), v.end(), x)` | `bisect.bisect_left(v, x)` |
