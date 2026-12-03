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