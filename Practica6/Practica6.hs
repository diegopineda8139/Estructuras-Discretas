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


{-Función 2: refleja
Descripción: Hace que todos los subárboles izquierdos
se vuelvan subárboles derechos y viceversa.
Uso: refleja ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) = AB 4 ( AB 3 ( AB 5 Vacio Vacio ) Vacio ) Vacio
-}

refleja :: Arbol a -> Arbol a

-- Caso Base
refleja (Vacio) = Vacio

-- Caso Recursivo
refleja (AB x i d) = AB x (refleja d) (refleja i)


{-Función 3: refleja
Descripción: Hace que todos los subárboles izquierdos
se vuelvan subárboles derechos y viceversa.
Uso: refleja ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) = AB 4 ( AB 3 ( AB 5 Vacio Vacio ) Vacio ) Vacio
-}