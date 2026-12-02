# Condicionales

**¿Qué es?** Una forma de que tu programa tome decisiones. Piénsalo como una pregunta: **si** la respuesta es sí, haces X; **si no**, haces Y.

**¿Para qué sirve?**

- Imprimir "YES" o "NO" según una condición.
- Tratar casos especiales (por ejemplo, $n = 0$).
- Elegir entre varias opciones.

## If y else

En C++ la condición va entre paréntesis y el bloque entre llaves `{ }`. En Python se usan dos puntos y el bloque va **indentado** (con sangría).

```cpp
if (edad >= 18) {
    cout << "Mayor de edad\n";
} else {
    cout << "Menor de edad\n";
}
```

```python
if edad >= 18:
    print("Mayor de edad")
else:
    print("Menor de edad")
```

## Operadores lógicos

Sirven para hacer preguntas con más de una condición.

| Operador | C++ | Python | Es verdadero si... |
|---|---|---|---|
| Y (AND) | `&&` | `and` | se cumplen las dos condiciones |
| O (OR) | `\|\|` | `or` | se cumple al menos una |
| NO (NOT) | `!` | `not` | la condición es falsa |

```cpp
if (edad >= 18 && edad < 30) cout << "Entre 18 y 29\n";
if (edad == 1 || edad == 99) cout << "Edad curiosa\n";
```

```python
if edad >= 18 and edad < 30:
    print("Entre 18 y 29")
if edad == 1 or edad == 99:
    print("Edad curiosa")
```

## Else if

Para revisar varias condiciones en orden se usa `else if` (en Python, `elif`). **La primera condición verdadera gana** y las demás ya ni se revisan, por eso lo específico va antes que lo general.

```cpp
if (n > 0) {
    cout << "positivo\n";
} else if (n < 0) {
    cout << "negativo\n";
} else {
    cout << "cero\n";
}
```

```python
if n > 0:
    print("positivo")
elif n < 0:
    print("negativo")
else:
    print("cero")
```

## Switch case

Compara **una** variable contra varios valores exactos. Cada caso termina con `break`; si lo olvidas, se ejecutan también los casos de abajo. En Python se usa `match` (desde Python 3.10) o `if / elif`.

```cpp
switch (dia) {
    case 1: cout << "Lunes\n"; break;
    case 2: cout << "Martes\n"; break;
    case 3: cout << "Miercoles\n"; break;
    default: cout << "Otro dia\n";   // si no coincide ninguno
}
```

```python
match dia:
    case 1:
        print("Lunes")
    case 2:
        print("Martes")
    case 3:
        print("Miercoles")
    case _:                 # si no coincide ninguno
        print("Otro dia")
```

| Característica | if-else | switch case |
|---|---|---|
| Condiciones | Cualquiera (`>`, `<`, `&&`, etc.) | Solo igualdad contra valores fijos |
| Tipos permitidos | Cualquier tipo | Solo enteros y `char` |
| Legibilidad | Se alarga con muchas opciones | Más ordenado con muchas opciones |
| Palabra extra | No necesita | `break` en cada caso |

## Ternarias

El **operador ternario** es un if-else en una sola línea que regresa un valor. Se llama así porque usa tres partes: condición, valor si es verdadero y valor si es falso. Úsalo cuando la decisión es corta.

```cpp
// condición ? valor_si_verdadero : valor_si_falso
string r = (edad >= 18) ? "Mayor" : "Menor";
int mayor = (a > b) ? a : b;
```

```python
# valor_si_verdadero if condición else valor_si_falso
r = "Mayor" if edad >= 18 else "Menor"
mayor = a if a > b else b
```

## Ejemplo

**Problema:** lee una edad e imprime: "Edad invalida" si es negativa o mayor a 120, "Menor de edad" si es menor a 18, "Joven" si está entre 18 y 29, y "Adulto" en otro caso.

```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
    int edad;
    cin >> edad;
    if (edad < 0 || edad > 120) {
        cout << "Edad invalida\n";
    } else if (edad < 18) {
        cout << "Menor de edad\n";
    } else if (edad < 30) {
        cout << "Joven\n";
    } else {
        cout << "Adulto\n";
    }
    return 0;
}
```

```python
edad = int(input())
if edad < 0 or edad > 120:
    print("Edad invalida")
elif edad < 18:
    print("Menor de edad")
elif edad < 30:
    print("Joven")
else:
    print("Adulto")
```

```entrada
25
```

```salida
Joven
```

## Errores comunes

| Error | Cómo corregirlo |
|---|---|
| `if (x > 0);` con punto y coma: el bloque se ejecuta siempre | Nunca pongas `;` después del paréntesis del if |
| Sin llaves, solo la primera línea depende del if | Usa siempre `{ }` cuando el bloque tenga más de una línea |
| Python marca error de indentación | Indenta siempre con 4 espacios, sin mezclar tabs |
| Un else if nunca entra a su caso | Ordena las condiciones de la más específica a la más general |
| En un switch se ejecutan varios casos | Termina cada `case` con `break;` |
