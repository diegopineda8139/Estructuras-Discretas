module Auxiliares (module Data.Char, enteroBinario, reversaList)where

import Data.Char

{-
FunciónA1: enteroBinario
Descripción: toma un entero base 10 y lo
pasa a base 2 (binario).
Uso: binario 10 = 1010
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
Descripción: Detecta si un número entero es par 
Uso: esPar 2 = True
-}

esPar :: Int -> Bool

-- Caso Base
esPar 0 = True
esPar 1 = False

-- Caso Recursivo
esPar x = esPar (x-2)