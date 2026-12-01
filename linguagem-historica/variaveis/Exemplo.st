| vagas inscritos |
vagas := 2.
inscritos := OrderedCollection new.
#('Ana' 'Bia') do: [:nome |
    | livres |
    livres := vagas - inscritos size.
    ('Antes de ', nome, ': ', livres printString) displayNl.
    inscritos add: nome.
    livres := livres - 1.
    ('Depois de ', nome, ': ', livres printString) displayNl.
].
('Inscritos: ', inscritos size printString) displayNl.
