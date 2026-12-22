import Auxiliares

{-
Función1: hollerBack
Descripción: Toma una cadena en minúsculas
y la devuelve en mayúsculas.
Uso: hollerBack haskell = HASKELL
-}

hollerBack :: String -> String

-- Caso Base
hollerBack [] = []

-- Casos Recursivo
hollerBack (x:xs) = (toUpper x) : (hollerBack xs)


{-
Función2: decimalBinario
Descripción: Toma un entero en decimal y
regresa una lista de enteros en notación binaria.
Uso: decimalBinario 10 = [1 , 0 , 1 , 0]
-}

decimalBinario :: Int -> [Int]

decimalBinario x = reversaList (enteroBinario x)


{-
Función3: replica
Descripción: Toma un entero x, un entero n y devuelve
una lista que consta de n apariciones de x.
Uso: replica 2 5 = [2, 2, 2, 2, 2]
-}

replica :: Int -> Int -> [Int]

-- Caso Base
replica x 0 = []

-- Caso Recursivo 
replica x n = x :(replica x (n-1))


{-
Función4: recuperaElemento
Descripción: Toma una lista y devuelve el elemento
del índice especificado en la lista.
Uso: recuperaElemento [1, 2, 3, 4] 1 = 2
-}

recuperaElemento :: [a] -> Int -> a 

-- Casos Base
recuperaElemento (x:xs) 0 = x

-- Caso Recursivo
recuperaElemento (x:xs) n =  recuperaElemento xs (n-1)


{-
Función5: rota
Descripción: Toma una lista y traslada el primer elemento de
una lista xs al final. Se repite esta acción n veces
usando la lista resultante en cada paso.
Uso: rota [1, 2, 3, 4, 5] 2 = [3, 4, 5, 1, 2]
-}

rota :: [a] -> Int -> [a]

-- Caso Base
rota xs 0 = xs

-- Caso Recursivo
rota (x:xs) n = rota(xs ++ [x]) (n-1)


{-
Función6: extranio
Descripción: Dado un entero positivo regresa una lista de
elementos del mismo tipo aplicando el siguiente algoritmo:

Algoritmo extranio
Toma como entrada un entero positivo N. Si N es par, el algoritmo lo divide
sobre dos, y si N es impar, el algoritmo lo multiplica por tres y agrega uno. El
algoritmo repite esto, hasta que N es uno. Su tarea es simular la ejecución
del algoritmo para un valor dado de N.

Uso: extranio 13 = [13 ,40 ,20 ,10 ,5 ,16 ,8 ,4 ,2 ,1]
-}

extranio :: Int -> [Int]

-- Caso Base
extranio 1 = [1]

-- Caso Recursivo
extranio x
        |esPar x = x : extranio (dividePar x)
        |otherwise = x :extranio (suma 1 (triplica x))

