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
Uso: decimalbinario 10 = [1 , 0 , 1 , 0]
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
Función6: divide
Descripción: divide un número entre dos
Uso: divide 4 = 2
-}

