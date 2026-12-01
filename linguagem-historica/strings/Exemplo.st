| nome texto mesmaReferencia |
nome := 'Ana' copy.
texto := 'A😊'.
{nome. texto} do: [:palavra |
    (palavra, ': tamanho=', palavra size printString,
        ', primeiro=', (palavra at: 1) asString) displayNl.
].
mesmaReferencia := nome.
nome at: 1 put: $E.
nome at: 2 put: $v.
('Nome pela segunda referência: ', mesmaReferencia) displayNl.
('Nome completo: ', nome, ' Silva') displayNl.
