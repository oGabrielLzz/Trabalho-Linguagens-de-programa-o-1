Object subclass: Avaliacao [
    Avaliacao class >> verificarNotas: notas [
        notas do: [:nota |
            ('Verificando: ', nota printString) displayNl.
            (nota >= 7) ifTrue: [
                ^'Primeira nota aprovada: ', nota printString
            ].
        ].
        ^'Nenhuma nota aprovada'
    ]
]

(Avaliacao verificarNotas: #(5 7 9)) displayNl.
(Avaliacao verificarNotas: #(4 6)) displayNl.
