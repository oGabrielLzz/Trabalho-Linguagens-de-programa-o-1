"Tópico 12 — Variáveis e constantes (GNU Smalltalk 3.2.5)"
"Mesmo problema do Exemplo.kt. A primeira parte mantém o experimento original do grupo."

"Sem palavra-chave de constante: um idioma comum é um método de classe que devolve o valor."
Object subclass: Turma [
    Turma class >> vagas [ ^2 ]
    Turma class >> criarLista [
        | local |
        local := OrderedCollection with: 'Dani'.   "'local' deixa de existir no retorno"
        ^local                                      "o objeto continua alcançável"
    ]
    Turma class >> nomesFixos [ ^#('Ana' 'Bia') ]  "literal de vetor"
]

Eval [
    | vagas inscritos consulta fixa r turma guardada |
    "1. Temporárias: são reatribuíveis, portanto a 'constante' depende de disciplina do programador"
    vagas := Turma vagas.
    inscritos := OrderedCollection new.
    #('Ana' 'Bia') do: [:nome |
        | livres |                                  "temporária do bloco: nova a cada execução"
        livres := vagas - inscritos size.
        ('Antes de ', nome, ': ', livres printString) displayNl.
        inscritos add: nome.
        livres := livres - 1.
        ('Depois de ', nome, ': ', livres printString) displayNl].
    ('Inscritos: ', inscritos size printString) displayNl.

    "2. Duas variáveis para o mesmo objeto: não há vista somente leitura na linguagem"
    consulta := inscritos.
    inscritos add: 'Caio'.
    ('Segunda referência enxerga a alteração: ', consulta size printString, ' inscritos') displayNl.

    "3. Literal de vetor: somente leitura nesta implementação"
    fixa := Turma nomesFixos.
    r := [fixa at: 1 put: 'Eva'. 'alterado'] on: Error do: [:e | e return: 'erro: ', e messageText].
    ('Alterar o literal #(''Ana'' ''Bia''): ', r, ' (isReadOnly=', fixa isReadOnly printString, ')') displayNl.

    "4. A 'constante' por método é recalculada a cada envio e não pode ser reatribuída por fora"
    ('Turma vagas = ', Turma vagas printString) displayNl.

    "5. Variável não inicializada vale nil (não há erro de 'uso antes de inicializar')"
    ('Temporária ainda sem valor: ', turma printString) displayNl.
    turma := 'Computação'.
    ('Turma: ', turma) displayNl.

    "6. Tempo de vida: o objeto sobrevive à variável local do método que o criou"
    guardada := Turma criarLista.
    ('Lista criada em outro método continua acessível: ', guardada printString) displayNl
]
