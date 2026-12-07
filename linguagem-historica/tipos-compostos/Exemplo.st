"Tópico 09 — Tipos compostos (GNU Smalltalk 3.2.5)"
"Mesmo problema do Exemplo.kt: cadastro, índice por matrícula e figuras."

"Produto cartesiano: classe com duas variáveis de instância"
Object subclass: Aluna [
    | nome idade |
    Aluna class >> nome: umNome idade: umaIdade [
        ^self new setNome: umNome idade: umaIdade
    ]
    setNome: umNome idade: umaIdade [ nome := umNome. idade := umaIdade ]
    nome [ ^nome ]
    idade [ ^idade ]
    printOn: aStream [
        aStream nextPutAll: 'Aluna(nome='; nextPutAll: nome;
            nextPutAll: ', idade='; print: idade; nextPutAll: ')'
    ]
]

"União: não há tipo união, usa-se uma superclasse e subclasses"
Object subclass: Forma [
    | base altura |
    Forma class >> base: b altura: h [ ^self new setBase: b altura: h ]
    setBase: b altura: h [ base := b. altura := h ]
    area [ ^self subclassResponsibility ]
]
Forma subclass: Retangulo [ area [ ^base * altura ] ]
Forma subclass: Triangulo [ area [ ^base * altura / 2 ] ]
"Subclasse nova que esqueceu de implementar area: nada impede sua definição"
Forma subclass: Circulo [ ]

Eval [
    | ana cadastros formas |
    "Produto cartesiano"
    ana := Aluna nome: 'Ana' idade: 20.
    ('Registro: ', ana printString) displayNl.
    ('Campos: nome=', ana nome, ', idade=', ana idade printString) displayNl.
    ('Igualdade estrutural: ', (ana = (Aluna nome: 'Ana' idade: 20)) printString) displayNl.

    "Mapeamento finito: matrícula -> cadastro"
    cadastros := Dictionary new.
    cadastros at: 'A01' put: ana.
    cadastros at: 'A02' put: (Aluna nome: 'Bia' idade: 19).
    ('A02 -> ', (cadastros at: 'A02') nome) displayNl.
    ('A03 -> ', (cadastros at: 'A03' ifAbsent: [nil]) printString) displayNl.

    "União"
    formas := Array
        with: (Retangulo base: 3 altura: 4)
        with: (Triangulo base: 6 altura: 4)
        with: (Circulo base: 2 altura: 2).
    formas do: [:f |
        | r |
        r := [f area printString] on: Error do: [:e | e return: 'erro: ', e messageText].
        (f class name, ': área ', r) displayNl]
]
