# Practica 6

## Objetivo:
```text
Entender cómo funciona la recursión en árboles binarios así como
mejorar nuestra abstracción e ir implementando todo lo visto en
las clases anteriores cómo crear nuestros propios tipos de datos.
```

## Tiempo requerido:
```text
3 días en sesiones de 3 a 4 horas.
```

## Ejercicio favorito:
```text
Ejercicio 2, la función refleja.
```

## Actividades:

### Representación grafica de árboles

Árbol 1: AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))
```mermaid
graph TB
    A["4"]
    B["Vacio"]
    C["3"]
    D["Vacio"]
    E["5"]
    F["Vacio"]
    G["Vacio"]

    A --> B
    A --> C
    C --> D
    C --> E
    E --> F
    E --> G
```
<br>
<br>

Árbol 2: AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio))
```mermaid
graph TB
    A["3"]
    B["7"]
    C["6"]
    D["12"]
    E["Vacio"]
    F["11"]
    G["10"]
    H["Vacio"]
    I["Vacio"]
    J["Vacio"]
    K["Vacio"]
    M["Vacio"]
    N["Vacio"]

    A --> B
    A --> C
    B --> D
    B --> E
    C --> F
    C --> G
    D --> H
    D --> I
    F --> J
    F --> K
    G --> M
    G --> N
```
<br>
<br>

Árbol 3: AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio)) (AB 15 Vacio Vacio)
```mermaid
graph TB
    A["8"]
    B["6"]
    C["15"]
    D["1"]
    E["7"]
    F["Vacio"]
    G["vacio"]
    H["Vacio"]
    I["4"]
    J["Vacio"]
    K["Vacio"]
    M["2"]
    N["Vacio"]

    A --> B
    A --> C
    B --> D
    B --> E
    C --> F
    C --> G
    D --> H
    D --> I
    E --> J
    E --> K
    I --> M
    I --> N
```

### Actividad 7: Preguntas

**1.- De acuerdo con el ejemplo de la función foldl o foldr, ¿el árbol resultante
es un BST balanceado?**
```text
```
<br>

**2.- De manera conceptual, ¿cuál sería la idea para que foldr o foldl nos ayude
a insertar BST balanceados?**
```text
```
<br>

**3.- ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr?**
```text
```
<br>

**4.-¿Cuáles son las ventajas que tienen las funciones foldr sobre foldl?**
```text
```