Object subclass: Boletim [
    | notas |
    Boletim class >> new [ ^super new inicializar ]
    inicializar [ notas := OrderedCollection new. ^self ]
    registrar: nota [
        ((nota isKindOf: Integer) and: [nota between: 0 and: 10])
            ifFalse: [self error: 'Nota fora de 0 a 10'].
        notas add: nota
    ]
    quantidade [ ^notas size ]
]

Object subclass: Escola [
    Escola class >> aprovada: nota [ ^self aprovada: nota minimo: 7 ]
    Escola class >> aprovada: nota minimo: minimo [ ^nota >= minimo ]
    Escola class >> primeiro: itens [ ^itens first ]
    Escola class >> rotuloNota: nota [ ^'Nota ', nota printString ]
    Escola class >> rotuloNome: nome [ ^'Aluna ', nome ]
]

Object subclass: Regular [
    aceita: nota [ ^nota >= 7 ]
]
Object subclass: Recuperacao [
    aceita: nota [ ^nota >= 5 ]
]
