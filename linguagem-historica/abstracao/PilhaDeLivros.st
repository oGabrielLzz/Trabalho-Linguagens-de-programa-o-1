Object subclass: PilhaDeLivros [
    | livros |

    PilhaDeLivros class >> new [
        ^super new inicializar
    ]

    inicializar [ livros := OrderedCollection new. ^self ]
    empilhar: livro [ livros addLast: livro ]
    topo [ ^livros last ]
    desempilhar [ ^livros removeLast ]
]

| pilha |
pilha := PilhaDeLivros new.
pilha empilhar: 'Livro A'.
pilha empilhar: 'Livro B'.
('Livro retirado: ', pilha desempilhar) displayNl.
('Topo atual: ', pilha topo) displayNl.
