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

Árbol 1: AB 5 (AB 6 (AB 8 (AB 9 Vacio Vacio) Vacio) (AB 4 (AB 32 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio)
```mermaid
graph TB
    A["5"]
    B["6"]
    C["7"]
    D["8"]
    E["4"]
    F["Vacio"]
    G["Vacio"]
    H["9"]
    I["Vacio"]
    J["32"]
    K["Vacio"]
    P["Vacio"]
    Q["Vacio"]
    Z["Vacio"]
    a["Vacio"]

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
    H --> P
    H --> Q
    J --> Z
    J --> a
    
```
<br>
<br>

Árbol 2: AB 8 (AB 1 (AB 9 (AB 97 Vacio Vacio) Vacio) (AB 15 Vacio (AB 6 Vacio Vacio))) (AB 3 Vacio (AB 14 Vacio Vacio))
```mermaid
graph TB
    A["8"]
    B["1"]
    C["3"]
    D["9"]
    E["15"]
    F["Vacio"]
    G["14"]
    H["97"]
    I["Vacio"]
    J["Vacio"]
    K["6"]
    Ñ["Vacio"]
    O["Vacio"]
    P["Vacio"]
    Q["Vacio"]
    Z["Vacio"]
    a["Vacio"]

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
    G --> Ñ
    G --> O
    H --> P
    H --> Q
    K --> Z
    K --> a
```
<br>
<br>

Árbol 3: AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))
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

Árbol 4: AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio))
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

Árbol 5: AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio)) (AB 15 Vacio Vacio)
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

**1.- ¿Qué sucede cuando la lista no está ordenada y cuando lo está? en la función
listaArbol**
```text
Sin importar sila lista va en orden, ya sea de mayor a menor o vicebersa la función 
siempre generara un árbol binario BST, lo que cambia en estos casos es que todos los
elementos quedan en un solo lado del árbol, siendo un árbol degenerado.
```

**2.- De acuerdo con el ejemplo de la función foldl o foldr, ¿el árbol resultante
es un BST balanceado?**
```text
En este caso la funcíon foldl cumple el proposito de la función crear, por lo que ocurre
lo ya explicado en la pregunta anterior, depende de si la lista ya tiene un orden o no. 
En el caso de foldr dejaria al ultimo elemento como raíz pero funcionario de la misma manera
que sea un árbol BST depende de si la lista tiene un orden de mayor a menor o están colocados
en otro orden. Esto dado que lo unico que cambia es como se recorre la lista, si de izquierda a
derecha o de deracha a izquierda.
```
<br>

**3.- De manera conceptual, ¿cuál sería la idea para que foldr o foldl nos ayude
a insertar BST balanceados?**
```text
Agregando alguna función auxiliar, pues foldr y foldl solo recorren la lista,
podriamos hacer una función dependiendo de nuestras necesidades que antes de 
llegar a foldr/foldl ordene la lista de cierta manera. 
```
<br>

**4.- ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr?**
```text
Una de sus mayores ventajas es su recursión de cola, por lo que la recursión es
lo ultimo que hace y no apila operaciones pendientes en la pila. Además el iniciar
el recorrido de izquierda a dereccha facilita el trabajar con ciertas operaciones.
```
<br>

**5.- ¿Cuáles son las ventajas que tienen las funciones foldr sobre foldl?**
```text
Una de las ventajas de foldr es el poder trabajar con listas bastante largas
siempre que la función no requiera evaluar la llamada recursiva.
Esto nos permite detener el recorrido antes de tiempo en cuanto encuentre la respuesta ahorrandonos mucho tiempo.
```