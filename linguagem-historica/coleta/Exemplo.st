| compras listaAnterior |
compras := OrderedCollection with: 'pão'.
listaAnterior := compras.
compras := OrderedCollection with: 'arroz'.

listaAnterior add: 'leite'.
('Lista anterior: ', listaAnterior first, ', ', listaAnterior last) displayNl.
('Lista atual: ', compras first) displayNl.
