module Auxiliares (module Data.Char, enteroBinario, reversaList, suma, esPar, dividePar, triplica)where

import Data.Char

{-
FunciónA1: enteroBinario
Descripción: toma un entero base 10 y lo
pasa a base 2 (binario).
Uso: enteroBinario 10 = 1010
-}

enteroBinario :: Int -> [Int]

-- Caso Base

enteroBinario 1 = [1]

-- Caso Recursivo 

enteroBinario x = (x `mod` 2) :( enteroBinario (x `div` 2))

{-
FunciónA2: reversaList
Descripción: toma una lista y devuelve
la reversa de esa lista.
Uso: reversaList [1, 2, 3, 4, 5] = [5, 4, 3, 2, 1]
-}

reversaList :: [a] -> [a]

-- Caso Base

reversaList [] = []

-- Caso Recursivo

reversaList (x:xs) = (reversaList xs) ++ [x] 


{-
FunciónA3: esPar
Descripción: Detecta si un número entero positivo es par 
Uso: esPar 2 = True
-}

esPar :: Int -> Bool

-- Casos Base
esPar 0 = True
esPar 1 = False

-- Caso Recursivo
esPar x = esPar (x-2)


{-
FunciónA4: suma
Descripción: suma dos números eneteros positivos
Uso: suma 2 4 = 6
-}

suma :: Int -> Int -> Int

-- Caso Base
suma x 0 = x

-- Caso Recursivo
suma x y = suma (x+1) (y-1)


{-
FunciónA5: dividePar
Descripción: divide un número par entre dos
Uso: dividePar 4 = 2
-}

dividePar :: Int -> Int

-- Caso Base
dividePar 0 = 0

-- Caso Recursivo
dividePar x = suma 1 (dividePar (x-2))

{-
FunciónA6: triplica
Descripción: multiplica por tres un número entero positivo
Uso: triplica 3 = 9
-}

triplica :: Int -> Int

-- Caso Base
triplica 0 = 0

-- Caso Recursivo
triplica x = suma 3 (triplica (x-1))

