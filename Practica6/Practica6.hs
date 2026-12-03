-- Tipo de dato

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

{-Función 1: nVacios
Descripción: Devuelve el total de nodos vacíos en un árbol.
Uso: nVacios (( AB 4 ( Vacio ) ( AB 3 Vacio Vacio ) ) ) = 3
-}

nVacios :: Arbol a -> Int

-- Caso Base
nVacios (Vacio) = 1

-- Caso Recursivo
nVacios (AB _ i d)  = nVacios i + nVacios d