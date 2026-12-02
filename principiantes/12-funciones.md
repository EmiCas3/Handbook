# Funciones

**¿Qué es?** Una **función** es un bloque de código con nombre que hace una tarea. Puede **recibir datos** (parámetros) y **regresar un resultado** (con `return`). Ya has usado varias: `sqrt(x)`, `max(a, b)`, `sort(...)`. Ahora vas a hacer las tuyas.

Piénsala como una máquina: le metes datos, hace su trabajo y te regresa algo.

```text
   parámetros  -->  [ función ]  -->  valor que regresa
     (3, 8)         mayor(a, b)            8
```

**¿Para qué sirve?**

- **No repetir código:** escribes la tarea una vez y la usas las veces que quieras.
- **Ordenar el programa:** cada función hace una sola cosa y `main` queda corto y fácil de leer.
- **Dividir un problema grande** en partes pequeñas que puedes probar por separado.

## Declarar y llamar

En C++ se escribe el **tipo de lo que regresa**, el nombre y los parámetros con su tipo. En Python se usa `def` y no se escriben tipos.

```cpp
int mayor(int a, int b) {       // regresa un int y recibe dos int
    if (a > b) return a;
    return b;
}

int main() {
    cout << mayor(3, 8) << "\n";   // llamada: imprime 8
    int m = mayor(10, 4);          // el resultado se puede guardar
    return 0;
}
```

```python
def mayor(a, b):        # def nombre(parámetros):
    if a > b:
        return a
    return b

print(mayor(3, 8))      # llamada: imprime 8
m = mayor(10, 4)        # el resultado se puede guardar
```

| Parte | C++ | Python |
|---|---|---|
| Tipo que regresa | `int`, `double`, `bool`, `string`... | No se escribe |
| Nombre | `mayor` | `mayor` |
| Parámetros | `(int a, int b)` | `(a, b)` |
| Cuerpo | Entre llaves `{ }` | Indentado después de `:` |

En C++ la función debe estar escrita **antes** de donde se usa (normalmente arriba de `main`). En Python, antes de la línea que la llama.

## return

`return` hace dos cosas: **regresa el valor** a quien llamó la función y **termina la función** en ese momento; lo que esté después ya no se ejecuta.

- Si la función solo hace algo (imprimir, modificar) y no regresa nada, en C++ su tipo es `void`. En Python simplemente no lleva `return` (y regresa `None`).
- En Python una función puede regresar varios valores a la vez: `return a, b`.

```cpp
bool esPar(int n) {
    return n % 2 == 0;            // regresa true o false
}

void saludar(string nombre) {     // void: no regresa nada
    cout << "Hola " << nombre << "\n";
}
```

```python
def es_par(n):
    return n % 2 == 0             # regresa True o False

def saludar(nombre):              # no regresa nada (None)
    print("Hola", nombre)

def min_max(v):
    return min(v), max(v)         # regresa dos valores

menor, mayor = min_max([4, 1, 9])
```

## Paso de parámetros

**Por valor:** la función recibe una **copia**. Si la cambia adentro, la variable original no cambia. Es lo normal en C++.

**Por referencia:** en C++ se agrega `&` al parámetro. La función trabaja con **la variable original**, así que los cambios sí se quedan.

```cpp
void porValor(int x) { x = 100; }        // cambia la copia
void porReferencia(int &x) { x = 100; }  // cambia la original

int main() {
    int a = 5, b = 5;
    porValor(a);        // a sigue valiendo 5
    porReferencia(b);   // b ahora vale 100
    return 0;
}
```

En Python no se elige: depende del tipo de dato.

- Números, strings y tuplas **no se pueden modificar**: cambiarlos adentro no afecta afuera (se comportan como por valor). Si quieres el cambio, regrésalo con `return`.
- Las **listas sí**: si la función modifica la lista (`append`, `v[i] = ...`), el cambio se ve afuera (se comportan como por referencia).

```python
def cambiar_numero(x):
    x = 100             # no afecta al original

def agregar(v):
    v.append(100)       # sí afecta a la lista original

a = 5
cambiar_numero(a)       # a sigue valiendo 5
lista = [1, 2]
agregar(lista)          # lista ahora es [1, 2, 100]
```

**Arreglos grandes en C++:** pasar un `vector` por valor copia todos sus elementos, y eso es lento. Pásalo por referencia; si la función no lo va a modificar, agrega `const` para que el compilador no te deje cambiarlo por error:

```cpp
long long suma(const vector<int> &v) {   // no copia, solo lee
    long long s = 0;
    for (int x : v) s += x;
    return s;
}
```

## Variables locales y globales

- Una variable creada **dentro** de una función es **local**: solo existe ahí y desaparece cuando la función termina.
- Una variable creada **fuera** de todas las funciones es **global**: cualquier función la puede usar.

En competencias es común poner arreglos grandes como globales, pero para todo lo demás es mejor pasar los datos como parámetros.

## Ejemplo

**Problema:** lee dos enteros $a$ y $b$. Imprime el mayor de los dos y, en otra línea, los dos números intercambiados.

En C++ intercambiamos por referencia. En Python, como los números no se pueden modificar desde una función, la función regresa los dos valores ya intercambiados.

```cpp
#include <bits/stdc++.h>
using namespace std;

int mayor(int a, int b) {
    if (a > b) return a;
    return b;
}

void intercambiar(int &x, int &y) {   // por referencia
    int temp = x;
    x = y;
    y = temp;
}

int main() {
    int a, b;
    cin >> a >> b;
    cout << mayor(a, b) << "\n";
    intercambiar(a, b);
    cout << a << " " << b << "\n";
    return 0;
}
```

```python
def mayor(a, b):
    if a > b:
        return a
    return b

def intercambiar(x, y):
    return y, x                 # regresa los dos valores

a, b = map(int, input().split())
print(mayor(a, b))
a, b = intercambiar(a, b)
print(a, b)
```

```entrada
3 8
```

```salida
8
8 3
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| En C++ una función sin `return` regresa basura | Revisa que todos los caminos terminen en `return` (o usa `void` si no regresa nada) |
| Error de compilación: la función no está declarada | Escribe la función arriba de `main` |
| La variable no cambió después de llamar la función | En C++ pásala por referencia con `&`; en Python regresa el nuevo valor con `return` |
| TLE por pasar vectores grandes por valor | Pásalos como `const vector<int> &v` |
| Escribir `mayor` en vez de `mayor(a, b)` | Para ejecutar una función siempre van los paréntesis |
