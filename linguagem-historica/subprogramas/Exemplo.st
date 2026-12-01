Object subclass: Avaliacao [
    Avaliacao class >> situacao: nota [
        ^(nota >= 7) ifTrue: ['aprovada'] ifFalse: ['em recuperação']
    ]
]

#(6 7) do: [:nota |
    | resultado |
    resultado := Avaliacao situacao: nota.
    ('Nota ', nota printString, ': ', resultado) displayNl.
].
