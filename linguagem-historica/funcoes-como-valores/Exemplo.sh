"1. Função anônima (bloco) em variável e ordem superior (collect:)"
| dobro lista dobrados |
dobro := [ :x | x * 2 ].
lista := #(1 2 3).
dobrados := lista collect: dobro.   "Retorna: #(2 4 6)"

"2. Closure capturando estado mutável (contador)"
| contador |
contador := [ 
    | count |
    count := 0.
    [ count := count + 1. count ] 
] value.

contador value.  "Retorna: 1"
contador value.  "Retorna: 2"

"3. Retorno não-local dentro de iteração"
Buscador >> contemZeroEm: numeros
    numeros do: [ :n |
        n = 0 ifTrue: [ ^ true ]  "Sai direto de contemZeroEm:"
    ].
    ^ false