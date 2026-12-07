Object subclass: Rotulos [
    Rotulos class >> nota: numero [ ^'Nota: ', numero printString ]
    Rotulos class >> valor: objeto [ ^'Valor: ', objeto printString ]
]

Object subclass: Avaliacao [
    modalidade [ ^'regular' ]
]

Avaliacao subclass: Recuperacao [
    modalidade [ ^'recuperação' ]
]

Object subclass: Pontos [
    | total |
    Pontos class >> com: numero [ ^self new iniciarCom: numero ]
    iniciarCom: numero [ total := numero. ^self ]
    total [ ^total ]
    + outros [ ^Pontos com: total + outros total ]
]

| nota soma |
nota := 7.
(Rotulos nota: nota) displayNl.
(Rotulos valor: nota) displayNl.

{Avaliacao new. Recuperacao new} do: [:avaliacao |
    ('Modalidade: ', avaliacao modalidade) displayNl
].

soma := (Pontos com: 3) + (Pontos com: 4).
('Total de pontos: ', soma total printString) displayNl.
