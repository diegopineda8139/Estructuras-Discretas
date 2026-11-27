import Auxiliar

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

