"Tópico 10 — Strings (GNU Smalltalk 3.2.5)"
"Mesmo problema do Exemplo.kt. As partes 1 e 3 mantêm o experimento original do grupo."
"O pacote Iconv (distribuído com o GNU Smalltalk) fornece a conversão para UnicodeString."
PackageLoader fileInPackage: 'Iconv'.

"Método auxiliar: tenta alterar um literal de String compilado em um método."
Object subclass: Literais [
    alterarLiteral [ | s | s := 'Ana'. s at: 1 put: $E. ^s ]
    literal [ ^'Ana' ]
]

"Literal compilado em um método: somente leitura nesta implementação."
"Fica em um Eval próprio, antes de qualquer at:put: em String mutável (ver falhas/)."
Eval [
    | literal r |
    literal := Literais new literal.
    r := [Literais new alterarLiteral] on: Error do: [:e | e return: 'erro: ', e messageText].
    ('Alterar o literal ''Ana'' de um método: ', r,
        ' (isReadOnly=', literal isReadOnly printString, ')') displayNl
]

Eval [
    | nome texto unicode mesmaReferencia n t1 t2 r1 r2 w a b |
    "1. Tamanho e acesso por índice (o arquivo-fonte está em UTF-8)"
    nome := 'Ana' copy.
    texto := 'A😊'.
    {nome. texto} do: [:palavra |
        (palavra, ': tamanho=', palavra size printString,
            ', primeiro=', (palavra at: 1) asString) displayNl].

    "2. Codificação: String guarda bytes e UnicodeString guarda pontos de código"
    unicode := texto asUnicodeString: 'UTF-8'.
    ('Classe de A😊: ', texto class name, '; após conversão: ', unicode class name) displayNl.
    ('Pontos de código em A😊: ', unicode size printString) displayNl.
    ('Segundo ponto de código: U+', ((unicode at: 2) codePoint printString: 16)) displayNl.
    ('ação: size=', 'ação' size printString,
        ', caracteres=', ('ação' numberOfCharacters: 'UTF-8') printString) displayNl.

    "3. Mutabilidade: uma cópia de String pode ser alterada no lugar"
    mesmaReferencia := nome.
    nome at: 1 put: $E.
    nome at: 2 put: $v.
    ('Nome pela segunda referência: ', mesmaReferencia) displayNl.
    ('Nome completo: ', nome, ' Silva') displayNl.


    "4. Concatenação repetida: vírgula cria nova String e WriteStream acumula"
    n := 30000.
    r1 := ''.
    t1 := Time millisecondsToRun: [1 to: n do: [:i | r1 := r1, 'x']].
    t2 := Time millisecondsToRun: [
        w := WriteStream on: String new.
        1 to: n do: [:i | w nextPutAll: 'x'].
        r2 := w contents].
    ('Concatenação com vírgula: tamanho ', r1 size printString) displayNl.
    ('Concatenação com WriteStream: tamanho ', r2 size printString) displayNl.
    ('Mesmo conteúdo? ', (r1 = r2) printString) displayNl.
    Transcript showCr: '[tempo indicativo] , : ', t1 printString, ' ms | WriteStream: ', t2 printString, ' ms'.

    "5. Igualdade de conteúdo × identidade. Symbol é único"
    a := 'Ana' copy.
    b := 'An', 'a'.
    ('a = b (conteúdo): ', (a = b) printString, '; a == b (identidade): ', (a == b) printString) displayNl.
    ('#Ana == #Ana: ', (#Ana == #Ana) printString, ' (', #Ana class name, ')') displayNl
]
