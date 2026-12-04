module Auxiliares (menorQ, devolverMenor)where 

{- FunciónA1: menorQ
Descripción: Detecta si un número positivo es menor
con respecto a otro número positivo y devuelve un
valor de verdad.
Uso: menorQ 3 4 = True 
-}

menorQ :: Float -> Float -> Bool

-- Casos Base
menorQ x 0 = False 
menorQ 0 y = True

-- Caso Recursivo
menorQ x y = menorQ (x-1) (y-1)


{- FunciónA2: devolverMenor
Descripción: Devuelve el número más pequeño de
dos números positivos
Uso: devolverMenor 3 4 = 3
-}

devolverMenor :: Float -> Float -> Float

devolverMenor x y =
    if menorQ x y
    then x
    else y
