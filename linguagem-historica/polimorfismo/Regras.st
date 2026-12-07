Object subclass: Regular [
    aceita: nota [ ^nota >= 7 ]
]

Object subclass: Recuperacao [
    aceita: nota [ ^nota >= 5 ]
]

Object subclass: Aviso []

| avaliar |
avaliar := [:regra :nota | regra aceita: nota].
('Regular, nota 6: ', (avaliar value: Regular new value: 6) printString) displayNl.
('Recuperação, nota 6: ', (avaliar value: Recuperacao new value: 6) printString) displayNl.
[avaliar value: Aviso new value: 6] on: MessageNotUnderstood do: [:erro |
    ('Aviso: ', erro class name asString, ' (', erro message selector asString, ')') displayNl
].
