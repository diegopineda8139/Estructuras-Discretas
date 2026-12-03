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

-- Casos Recursivos
hollerBack (x:xs) = (toUpper x) : (hollerBack xs)

{-
Función2: decimalBinario
Descripción: Toma un entero en decimal y
regresa una lista de enteros en notación binaria.
Uso: decimalbinario 10 = [1 , 0 , 1 , 0]
-}

decimalBinario :: Int -> [Int]

decimalBinario x = reversaList (enteroBinario x)
