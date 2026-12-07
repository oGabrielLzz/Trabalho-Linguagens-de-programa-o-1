"Topico 06 - Escopo:
 Exemplo curto em GNU Smalltalk mostrando variaveis temporarias,
 bloco (closure) capturando variavel do escopo envolvente e sombreamento."

| valor contador blocoContador |
valor := 10.
contador := 0.

Transcript show: 'Escopo externo (valor): '; print: valor; cr.

"Bloco capturando e atualizando `contador` do escopo envolvente"
blocoContador := [
    | localInterno |
    localInterno := 99.
    contador := contador + 5.
    Transcript show: 'Dentro do bloco | localInterno: '; print: localInterno;
               show: ' | contador: '; print: contador; cr
].

blocoContador value.
blocoContador value.

Transcript show: 'Valor final (valor): '; print: valor;
           show: ' | contador: '; print: contador; cr.