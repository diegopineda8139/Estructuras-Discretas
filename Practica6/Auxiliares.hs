module Auxiliares (Arbol (..), Recorrido (..), menorQ, devolverMenor, altura, devolverMayor, insertar, crear)where 

-- Tipo de dato

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

data Recorrido = InOrden | PostOrden | PreOrden deriving (Eq, Show)

{- FunciónA1: menorQ
Descripción: Detecta si un número positivo es menor
con respecto a otro número positivo y devuelve un
valor de verdad.
Uso: menorQ 3 4 = True 
-}

menorQ :: Float -> Float -> Bool

-- Casos Base
menorQ x 0 = False 
menorQ 0 y = True

-- Caso Recursivo
menorQ x y = menorQ (x-1) (y-1)


{- FunciónA2: devolverMenor
Descripción: Devuelve el número más pequeño de
dos números positivos
Uso: devolverMenor 3 4 = 3
-}

devolverMenor :: Float -> Float -> Float

devolverMenor x y =
    if menorQ x y
    then x
    else y

{- FunciónA3: devolverMayor
Descripción: Devuelve el número más grande de
dos números positivos
Uso: devolverMayor 3 4 = 4
-}

devolverMayor :: Float -> Float -> Float

devolverMayor x y =
    if menorQ x y
    then y
    else x

{- FunciónA4: altura
Descripción: Determina la altura de un árbol binario
Uso: altura (AB 4 (AB 6 (AB 3 Vacio Vacio) (AB 5 Vacio Vacio)) (AB 7 (AB 9 Vacio Vacio) (AB 2 Vacio Vacio)))
= 3
-}

altura :: Arbol a -> Float

-- Caso Base
altura (Vacio) = 0

-- Caso Recursivo
altura (AB _ i d) = 1 + devolverMayor (altura i) (altura d)

{- FunciónA5: insertar
Descripción: recibe un elemento y lo inserta a un 
árbol binario de manera que sea un árbol binario BST.
Uso: insertar 4 (AB 7 (AB 5 Vacio Vacio) (AB 6 Vacio Vacio)) = AB 7 (AB 5 (AB 4 Vacio Vacio) Vacio) (AB 6 vacio Vacio)
-}

insertar :: Ord a => a -> Arbol a -> Arbol a

-- Caso Base
insertar y Vacio = AB y Vacio Vacio

-- Caso Recursivo
insertar y (AB x i d)
    | y == x = AB x i d
    | y > x = AB x i (insertar y d)
    | y < x = AB x (insertar y i) d

{- FunciónA6: crear
Descripción: Recibe un árbol binario y una lista
y devuelve un árbol dónde los elementos de la
lista se agregaron de izquierda a derecha.
Uso: crear Vacio [5, 3, 8] = AB 5 (AB 3 Vacio Vacio) (AB 8 Vacio Vacio)
-}

crear :: Ord a => Arbol a -> [a] -> Arbol a

-- Caso Base
crear t [] = t

-- Caso Recursivo
crear t (y:zs) = crear (insertar y t ) zs

