"1. Captura tradicional e ensure (equivalente a try/catch/finally)"
| res |
res := [ 10 // 0 ]
    on: ZeroDivide
    do: [ :ex | -1 ].   "res recebe -1"

[ Transcript show: 'Executando'; cr ]
    ensure: [ Transcript show: 'Limpeza garantida'; cr ].

"2. Exceção retomável (resume:) - continua do ponto de falha"
| calculo |
calculo := [ (10 / 0) + 5 ]
    on: ZeroDivide
    do: [ :ex | ex resume: 0 ].  "Substitui (10 / 0) por 0 e soma 5 -> calculo = 5"