Object subclass: Boletim [
    | notas |
    Boletim class >> new [ ^super new inicializar ]
    inicializar [ notas := OrderedCollection new. ^self ]

    registrar: nota [
        ((nota isKindOf: Integer) and: [nota between: 0 and: 10])
            ifFalse: [self error: 'Nota inválida'].
        self adicionar: nota
    ]

    adicionar: nota [
        <category: 'private'>
        notas add: nota
    ]

    quantidade [ ^notas size ]
]

| boletim |
boletim := Boletim new.
boletim registrar: 7.
('Registros pela interface pública: ', boletim quantidade printString) displayNl.
[boletim notas] on: MessageNotUnderstood do: [:erro |
    ('Consulta notas: ', erro class name asString) displayNl
].
boletim adicionar: 11.
('Registros após adicionar: 11: ', boletim quantidade printString) displayNl.
