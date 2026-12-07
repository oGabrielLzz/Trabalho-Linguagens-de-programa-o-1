| primeiro numero nome |
primeiro := [:itens | itens first].
numero := primeiro value: #(7 9).
nome := primeiro value: #('Ana' 'Bia').
('Dobro do primeiro número: ', (numero * 2) printString) displayNl.
('Tamanho do primeiro nome: ', nome size printString) displayNl.

[nome * 2] on: MessageNotUnderstood do: [:erro |
    ('Falha: ', erro class name asString, ' (', erro message selector asString, ')') displayNl
].
