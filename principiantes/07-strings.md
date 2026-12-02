# Strings

**¿Qué es?** Un **string** es texto: una secuencia de caracteres. En el fondo es un arreglo de caracteres, así que cada letra tiene un índice que empieza en 0.

```text
letra:    h   o   l   a
índice:   0   1   2   3
```

**¿Para qué sirve?** Para trabajar con palabras y frases: contar letras, comparar nombres, invertir texto, revisar palíndromos, convertir mayúsculas y minúsculas.

## char y ASCII

Un `char` guarda **un solo carácter** entre comillas simples: `'A'`. Por dentro, cada carácter es un número según la tabla **ASCII** (*American Standard Code for Information Interchange*), que asigna un valor a cada letra, dígito y signo.

| Carácter | `'0'` | `'5'` | `'9'` | `'A'` | `'Z'` | `'a'` | `'z'` |
|---|---|---|---|---|---|---|---|
| ASCII | 48 | 53 | 57 | 65 | 90 | 97 | 122 |

Por eso `'5' + 5` no da 10, sino 58 (53 + 5). Para convertir un dígito a número se le resta `'0'`: `'5' - '0'` = 53 - 48 = 5.

| Qué quiero | C++ | Python |
|---|---|---|
| Código ASCII | `(int)c` | `ord(c)` |
| Carácter de un código | `(char)65` | `chr(65)` |
| Dígito a número | `c - '0'` | `int(c)` |
| Posición en el alfabeto | `c - 'a'` | `ord(c) - ord('a')` |
| A mayúscula / minúscula | `toupper(c)` / `tolower(c)` | `c.upper()` / `c.lower()` |

## Arreglos de char

Antes de `string`, en C se guardaban palabras en arreglos de `char` como `char palabra[10]`. Terminan con un carácter invisible, el **carácter nulo** `'\0'`, que marca dónde acaba la palabra (H → O → L → A → `\0`). Se manejan con la librería `<cstring>`:

```cpp
#include <cstring>
```

| Función | Qué hace |
|---|---|
| `strlen(s)` | Número de letras (sin contar `'\0'`) |
| `strcpy(destino, origen)` | Copia texto |
| `strcat(destino, origen)` | Une textos |
| `strcmp(a, b)` | Compara textos (0 si son iguales) |

Son poco prácticos (hay que cuidar el tamaño y el `'\0'`), por eso en C++ se usa `string`.

## string

`string` crece solo, no necesita `'\0'` y se compara con `==`, `<`, `>`. En Python los strings **no se pueden modificar**: cada cambio crea uno nuevo.

| Qué hace | C++ | Python |
|---|---|---|
| Largo | `s.size()` o `s.length()` | `len(s)` |
| ¿Está vacío? | `s.empty()` | `s == ""` |
| Carácter en la posición `i` | `s[i]` o `s.at(i)` | `s[i]` |
| Agregar al final | `s += "abc"` o `s.append("abc")` | `s += "abc"` |
| Parte del texto | `s.substr(pos, n)` | `s[pos:pos+n]` |
| Buscar | `s.find("lo")` | `s.find("lo")` |
| Borrar | `s.erase(pos, n)` | `s[:pos] + s[pos+n:]` |
| Invertir | `reverse(s.begin(), s.end())` | `s[::-1]` |
| Comparar | `a == b`, `a < b` | `a == b`, `a < b` |

`s.at(i)` es más seguro que `s[i]` porque revisa que `i` esté dentro del string.

## Leer frases con espacios

`cin >> s` solo lee hasta el primer espacio: si escribes "Emiliano Mejia", solo guarda "Emiliano". Para leer la línea completa:

```cpp
string frase;
getline(cin, frase);    // lee toda la línea, con espacios
// si antes usaste cin >> n, llama cin.ignore() antes del getline
```

```python
frase = input()         # input() siempre lee la línea completa
```

## Ejemplo

**Problema:** lee una palabra. Imprime su largo, la palabra al revés y si es palíndromo (se lee igual al derecho y al revés): SI o NO.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    string s;
    cin >> s;
    string r = s;
    reverse(r.begin(), r.end());    // r es s al revés
    cout << s.size() << "\n";
    cout << r << "\n";
    cout << (s == r ? "SI" : "NO") << "\n";
    return 0;
}
```

```python
s = input()
r = s[::-1]                 # s al revés
print(len(s))
print(r)
print("SI" if s == r else "NO")
```

```entrada
hola
```

```salida
4
aloh
NO
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| `cin >> s` solo lee la primera palabra de una frase | Usa `getline(cin, s)` |
| Después de `cin >> n`, el `getline` lee una línea vacía | Llama `cin.ignore()` antes del `getline` |
| En Python `s[i] = 'x'` da error | Convierte a lista: `l = list(s)`, modifica y une con `"".join(l)` |
| `"Hola" == "hola"` es falso | Convierte los dos al mismo caso antes de comparar |
