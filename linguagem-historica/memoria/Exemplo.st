| compras mesmaLista copia |
compras := OrderedCollection new.
compras add: 'pão'.
mesmaLista := compras.
('Original e segunda referência são o mesmo objeto? ', (compras == mesmaLista) printString) displayNl.
mesmaLista add: 'leite'.
('Itens após alterar pela segunda referência: ', compras size printString) displayNl.

copia := compras copy.
('Original e cópia são o mesmo objeto? ', (compras == copia) printString) displayNl.
('Original e cópia têm conteúdo igual? ', (compras = copia) printString) displayNl.
copia removeLast.
('Itens na cópia: ', copia size printString) displayNl.
('Itens na original: ', compras size printString) displayNl.
