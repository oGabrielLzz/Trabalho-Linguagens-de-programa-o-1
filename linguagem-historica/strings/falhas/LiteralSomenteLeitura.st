"Observação de implementação (GNU Smalltalk 3.2.5) —> não faz parte do executar.sh."
"Esperado pela documentação: as duas tentativas sinalizam erro (literal somente leitura)."
"Observado em nossa reprodução: a segunda, feita depois de um at:put: sobre uma String"
"mutável no mesmo Eval, altera o literal sem erro, embora isReadOnly responda true."
Object subclass: Literais [
    alterarLiteral [ | s | s := 'Ana'. s at: 1 put: $E. ^s ]
]
Eval [
    ('1a tentativa: ', ([Literais new alterarLiteral] on: Error do: [:e | e return: 'erro: ', e messageText])) displayNl
]
Eval [
    | copia |
    copia := 'Bob' copy.
    copia at: 1 put: $J.
    ('Cópia alterada: ', copia) displayNl.
    ('2a tentativa: ', ([Literais new alterarLiteral] on: Error do: [:e | e return: 'erro: ', e messageText])) displayNl
]
