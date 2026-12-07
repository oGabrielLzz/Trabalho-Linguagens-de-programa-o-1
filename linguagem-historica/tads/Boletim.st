Object subclass: Boletim [
    | notas |

    Boletim class >> new [ ^super new inicializar ]
    inicializar [ notas := OrderedCollection new. ^self ]

    registrar: nota [
        ((nota isKindOf: Integer) and: [nota between: 0 and: 10])
            ifFalse: [self error: 'rejeitada'].
        notas add: nota
    ]

    quantidade [ ^notas size ]
]

| boletim |
boletim := Boletim new.
('Quantidade inicial: ', boletim quantidade printString) displayNl.
#(6 -1 0 11 10) do: [:nota |
    | antes resultado |
    antes := boletim quantidade.
    resultado := [boletim registrar: nota. 'aceita']
        on: Error do: [:erro | erro messageText].
    ('Nota ', nota printString, ': ', resultado, ' | ',
        antes printString, ' -> ', boletim quantidade printString) displayNl.
].
