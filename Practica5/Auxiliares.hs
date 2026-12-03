module Auxiliares (module Data.Char)where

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





