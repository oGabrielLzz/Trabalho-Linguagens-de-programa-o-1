"Topico 25 - Compilacao separada:
 Exemplo curto em GNU Smalltalk ilustrando carregamento/avaliacao de trechos
 ou arquivos de codigo de forma modular (ex.: `gst 25-compilacao-separada.st`)."

| base bonus total |
base := 50.
bonus := 25.
total := base + bonus.

Transcript
    show: 'Execucao modular (GNU Smalltalk) -> total: ';
    print: total; cr.