| compras mesmaLista copia |
compras := OrderedCollection new.
compras add: 'pão'.
mesmaLista := compras.
mesmaLista add: 'leite'.
('Itens após alterar pela segunda referência: ', compras size printString) displayNl.

copia := compras copy.
copia removeLast.
('Itens na cópia: ', copia size printString) displayNl.
('Itens na original: ', compras size printString) displayNl.
