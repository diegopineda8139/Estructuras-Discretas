import Auxiliares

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


{-Función 3: minimo
Descripción: Devuelve el elemento mínimo de un árbol.
Uso: minimo ( AB 9.0 ( AB 4.0 Vacio ( AB 5.0 Vacio ( AB 6.1 Vacio Vacio )) ) Vacio )
= 4.0
-}

minimo :: Arbol Float -> Float

-- Casos Base
minimo (AB x Vacio Vacio) = x
minimo (AB x i Vacio) = devolverMenor x (minimo i)
minimo (AB x Vacio d) = devolverMenor x (minimo d)

-- Caso Recursivo
minimo (AB x i d) = devolverMenor x (devolverMenor (minimo i) (minimo d))


{-Función 4: recorrido
Descripción: Devuelve una lista con los elementos
de un árbol de acuerdo con alguno de los tres recorridos:
• InOrden
• PreOrden
• PostOrden
Uso 1: recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) InOrden
= [4 ,3 ,5]

Uso 2: recorrido ( AB 4 (AB 2 Vacio Vacio ) ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) PreOrden
= [4,2,3,5]

Uso 3: recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) PostOrden
= [5,3,4]
-}

recorrido :: Arbol a -> Recorrido -> [a]

-- Caso Base
recorrido Vacio _ = []

-- Casos Recursivos
recorrido (AB x i d) InOrden = recorrido i InOrden ++ [x] ++ recorrido d InOrden
recorrido (AB x i d) PreOrden = [x] ++ recorrido i PreOrden ++ recorrido d PreOrden
recorrido (AB x i d) PostOrden = recorrido i PostOrden ++ recorrido d PostOrden ++ [x]


{-Función 5: esBalanceado
Descripción: Verifica si un árbol está balanceado; si lo está
regresa True, de lo contrario False.
Uso: esBalanceado ( AB 1 ( AB 2 Vacio Vacio ) ( AB 3 Vacio Vacio ) ) 
= True
-}

esBalanceado :: Arbol a -> Bool

-- Caso Base
esBalanceado (Vacio) = True

-- Caso Recursivo
esBalanceado (AB _ i d) = (altura i - altura d <= 1) && (altura d - altura i <= 1)


{-Función 6: listaArbol
Descripción: Recibe una lista de elementos cualesquiera y
regresa un árbol binario de búsqueda, no necesariamente balanceado.
Uso: listaArbol [5 ,3 ,7 ,1 ,9] =
AB 5 ( AB 3 ( AB 1 Vacio Vacio ) Vacio ) ( AB 7 Vacio ( AB 9 Vacio Vacio ) ) 
-}

listaArbol ::Ord a => [a] -> Arbol a

-- Caso Base
listaArbol [] = Vacio

-- Caso Recursivo
listaArbol xs = crear Vacio xs

