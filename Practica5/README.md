# Practica 5

## Objetivo:
```text
Realizar ejercicios con listas implementado la recusión y funciones 
auxiliares para refiorzar lo visto en las clases de teoria con el
profesor y el ayudante. Así como implementar lo visto en laboratorio.
```

## Tiempo requerido:
```text
Un día, entre 3 o 4 horas.
```

## Ejercicio favorito:
```text
El ejercicio 4, la función recuperarElemento.
```

## Actividad 7

### ¿Qué es la Recursión de cola (tail recursion)?
```text
La recursividad de cola o tail recursion es un mecanismo que permite
tener funciones recursivas sin temer por posibles desbordamientos de pila.
A diferencia de la recursividad normal, donde cada llamada recursiva implica
la creación de un nuevo frame en la pila de llamadas y por lo tanto el peligro
de desbordar el tamaño de la pila, en la tail recursion es posible realizar
dichas llamadas recursivas reaprovechando el frame de pila anterior y evitando
así el desbordamiento.
```

### ¿Cuál es la relación entre las funciones de orden superior foldr y foldl con este tipo de recursión?
```text
 Con foldl, procesa la lista de izquierda a derecha utilizando un acumulador que
 va guardando el resultado parcial en cada paso. Foldr agrupa las operaciones de
 derecha a izquierda. Para poder combinar el primer elemento (x) con el resultado
 del resto de la lista (xs), primero debe resolver toda la recursión restante. 
 Prácticamente, esto significa que foldl puede ser tail recursion, reduciendo a
 medida que atraviesa la lista en espacio constante, mientras que foldr no puede ser.
```