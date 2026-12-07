# Estudo comparativo de linguagens de programação: Smalltalk × Kotlin

Trabalho Prático da disciplina de Linguagens de Programação, Universidade Federal de Viçosa, Campus Florestal, Ciência da Computação. Professor: Lucas Bragança da Silva.

## Identificação

| Integrante | Matrícula |
|---|---|
| Gabriel Lázaro Guimarães Marques | 5800 |
| Francyelle de Oliveira Serrano | 5908 |
| Rayanne Christina Papini de Melo Souza | 5929 |
| Gabriel Luiz Magalhães Amorim | 5560 |
| Matheus Silva Palhares | 4249 |

| Categoria | Linguagem | Implementação analisada |
|---|---|---|
| Linguagem histórica | Smalltalk | GNU Smalltalk 3.2.5 |
| Linguagem contemporânea | Kotlin | Kotlin 2.4.21 (JVM) |

*Questão orientadora do trabalho:* como diferentes decisões de projeto, tomadas em contextos históricos distintos, influenciam as características, os mecanismos e os trade-offs de uma linguagem de programação?

## Motivação

Smalltalk e Kotlin permitem organizar um sistema em objetos, mas atribuem responsabilidades diferentes ao compilador, ao ambiente de execução e ao programador. O Smalltalk representa o modelo clássico de orientação a objetos pura: tudo é objeto, toda computação acontece pelo envio de mensagens, a tipagem é dinâmica e o ambiente de execução é unificado. O Kotlin é uma linguagem multiparadigma que aposta em tipagem estática com inferência de tipos, suporte à programação funcional e interoperabilidade com Java.

Por partirem do mesmo paradigma central com escolhas tão diferentes, o par permite comparar diretamente como a evolução das decisões de projeto mudou os trade-offs entre flexibilidade em tempo de execução, de um lado, e segurança de tipos, previsibilidade e confiabilidade, de outro. Por isso, os experimentos do grupo procuram responder, para cada conceito, *quando* uma diferença é percebida: na compilação ou apenas ao executar o programa.

Os dois lados também atendem às categorias do enunciado. O Smalltalk é uma linguagem dos anos 1970 e continua presente em implementações como o Pharo; o trabalho não faz afirmações sobre sua base de usuários. O Kotlin tem desenvolvimento ativo e é usado em sistemas atuais, como o Android.

## Contexto histórico

*Smalltalk.* Surgiu no Xerox PARC, no grupo de pesquisa criado por Alan Kay depois que a Xerox fundou o centro, em 1970. O nome apareceu em 1971, num projeto de computador pessoal voltado a crianças. A primeira versão funcional (Smalltalk-72) é de setembro de 1972, implementada por Dan Ingalls. Seguiram-se o Smalltalk-74, o Smalltalk-76 e a versão de lançamento, o Smalltalk-80 (1980 a 1983). Adele Goldberg conduziu os experimentos com crianças a partir de 1973. O ponto de partida foi o computador pessoal como meio de expressão e aprendizagem, e o modelo se resumia a ideias como: tudo é objeto, objetos se comunicam por mensagens e todo objeto é instância de uma classe. O GNU Smalltalk, implementação usada neste trabalho, segue de perto o Smalltalk-80 e dá mais peso ao uso em scripts do que ao ambiente gráfico tradicional.

*Kotlin.* A ideia surgiu na JetBrains em 2010 e foi apresentada ao público em 19 de julho de 2011, no JVM Language Summit. O objetivo inicial era a produtividade da própria empresa, que escrevia quase todas as suas IDEs em Java e queria uma linguagem mais expressiva. Dois requisitos eram inegociáveis: interoperabilidade com Java, para adoção gradual sobre código existente, e velocidade de compilação. Em maio de 2017, o Android anunciou suporte de primeira classe à linguagem. Hoje ela é usada na JVM, no Android e em outras plataformas, e a versão analisada é a 2.4.21.

| Aspecto | Smalltalk | Kotlin |
|---|---|---|
| Época e lugar | Início dos anos 1970; laboratório de pesquisa (Xerox PARC) | 2010 a 2011; empresa de ferramentas (JetBrains) |
| Problema de partida | Computação pessoal e aprendizagem, inclusive para crianças | Produtividade em uma grande base Java existente |
| Relação com o ecossistema | Sistema próprio, com seu modelo de objetos | Convive com Java e suas bibliotecas |
| Natureza do projeto | Novo paradigma de projeto (orientação a objetos) | Linguagem pragmática de uso geral |
| Situação atual | Várias implementações (por exemplo, o Pharo) | Desenvolvimento ativo |

A análise completa está no [tópico 1](comparacoes/topicos/01-contexto-historico.md).

## Ambiente

O trabalho distingue a *linguagem* de sua *implementação*: os resultados dos experimentos valem para as implementações e versões abaixo, e outras podem se comportar de modo diferente (por exemplo, o formato das mensagens de erro do GNU Smalltalk, ou o comportamento do Kotlin em outras plataformas além da JVM).

| Componente | Versão | Observação |
|---|---|---|
| GNU Smalltalk (gst) | 3.2.5 (pacote Debian 3.2.5-1.3+b2) | Imagem debian:bullseye-slim, fixada por digest |
| Kotlin (kotlinc) | 2.4.21 | Compila para bytecode da JVM; compilador obtido da distribuição oficial |
| JDK | Eclipse Temurin 21.0.13.1+2 | Imagem eclipse-temurin:21-jdk-jammy, fixada por digest |
| Docker com Compose | docker compose | Isola as duas ferramentas em contêineres (pasta docker/) |

Os programas ficam nas pastas linguagem-historica/ (Smalltalk) e linguagem-contemporanea/ (Kotlin), e são lidos diretamente dos contêineres.

## Análise

Cada tópico obrigatório tem um documento em [comparacoes/topicos/](comparacoes/topicos/). Os documentos comparam os dois mecanismos e discutem a decisão de projeto, as vantagens, as desvantagens e o trade-off de cada escolha, com a saída observada dos experimentos. Os exemplos de código estão nas pastas linguagem-historica/ e linguagem-contemporanea/, que usam os mesmos nomes de subpasta para o mesmo tema.

| Nº | Tópico | Foco da comparação |
|---|---|---|
| 1 | [Contexto histórico](comparacoes/topicos/01-contexto-historico.md) | Origem, projetistas e objetivos: Xerox PARC × JetBrains |
| 2 | [Paradigmas](comparacoes/topicos/02-paradigmas.md) | Orientação a objetos pura por mensagens × multiparadigma |
| 3 | [Implementação](comparacoes/topicos/03-implementacao.md) | Máquina virtual e scripts × compilação para bytecode da JVM |
| 4 | [Propriedades desejáveis](comparacoes/topicos/04-propriedades-desejaveis.md) | Ortogonalidade × pragmatismo sintático, legibilidade e confiabilidade |
| 5 | [Identificadores e amarrações](comparacoes/topicos/05-identificadores-e-amarracoes.md) | Amarração dinâmica de tipo e mensagem × amarração estática com inferência |
| 6 | [Escopo](comparacoes/topicos/06-escopo.md) | Escopo léxico em blocos e lambdas; captura de variáveis |
| 7 | [Tipos primitivos](comparacoes/topicos/07-tipos-primitivos.md) | Divisão exata (fração) × divisão inteira de tamanho fixo |
| 8 | [Representação dos tipos](comparacoes/topicos/08-representacao-dos-tipos.md) | Promoção automática de inteiros × transbordamento silencioso |
| 9 | [Tipos compostos](comparacoes/topicos/09-tipos-compostos.md) | Classe sem tipos × data class; mapeamentos; união de figuras |
| 10 | [Strings](comparacoes/topicos/10-strings.md) | Bytes e UnicodeString × UTF-16; mutabilidade |
| 11 | [Ponteiros e referências](comparacoes/topicos/11-ponteiros-referencias.md) | Aliasing, cópia e ausência de valor: nil × null seguro |
| 12 | [Variáveis e constantes](comparacoes/topicos/12-variaveis-e-constantes.md) | Constantes por convenção × val e const val verificados |
| 13 | [Gerenciamento de memória](comparacoes/topicos/13-gerenciamento-memoria.md) | Coleta de lixo da VM × da JVM; referências fracas |
| 14 | [Expressões](comparacoes/topicos/14-expressoes.md) | Mensagens e precedência uniforme × operadores com precedência convencional |
| 15 | [Comandos](comparacoes/topicos/15-comandos.md) | Controle de fluxo por mensagens com blocos × palavras-chave |
| 16 | [Expressões × comandos](comparacoes/topicos/16-expressoes-comandos.md) | Quais construções produzem valor |
| 17 | [Subprogramas](comparacoes/topicos/17-subprogramas.md) | Métodos e blocos com despacho dinâmico × funções top-level, membro, locais e de extensão |
| 18 | [Parâmetros](comparacoes/topicos/18-parametros.md) | Seletores posicionais e delegação × argumentos nomeados, padrão e vararg |
| 19 | [Passagens de parâmetros](comparacoes/topicos/19-passagens-de-parametros.md) | Pass-by-sharing, avaliação estrita e ausência de modos out/inout |
| 20 | [Funções como valores](comparacoes/topicos/20-funcoes-como-valores.md) | BlockClosure e retorno não-local × lambdas tipadas, closures e inline |
| 21 | [Abstração](comparacoes/topicos/21-abstracao.md) | Abstração de processos e de dados (pilha) |
| 22 | [TADs](comparacoes/topicos/22-tads.md) | Proteção de invariantes (nota válida no boletim) |
| 23 | [Encapsulamento](comparacoes/topicos/23-encapsulamento.md) | Visibilidade por convenção × verificada pelo compilador |
| 24 | [Modularização](comparacoes/topicos/24-modularizacao.md) | Estruturação por objetos e categorias × pacotes e módulos |
| 25 | [Compilação separada](comparacoes/topicos/25-compilacao-separada.md) | Ambiente de objetos que se atualiza × compilação em artefatos |
| 26 | [Polimorfismo](comparacoes/topicos/26-polimorfismo.md) | Tipagem estrutural informal (basta entender a mensagem) × interfaces |
| 27 | [Programação genérica](comparacoes/topicos/27-programacao-generica.md) | Reutilização sem declaração de tipo × parâmetros de tipo |
| 28 | [Sobrecarga](comparacoes/topicos/28-sobrecarga.md) | Seletores distintos × sobrecarga por tipo estático |
| 29 | [Tratamento de exceções](comparacoes/topicos/29-excecoes.md) | Mensagens on:do:/ensure: com retomada × try/catch/finally e Result sem checked exceptions |

## Síntese comparativa

O fio condutor dos experimentos é a pergunta de *quando* cada linguagem percebe um problema. O Smalltalk deixa a verificação para a execução e compensa com um modelo pequeno e uniforme. O Kotlin move parte da verificação para a compilação, por meio do sistema de tipos, e paga com mais regras e mais sintaxe. As diferenças principais:

| Tema (tópicos) | Smalltalk (GNU 3.2.5) | Kotlin (2.4.21, JVM) | Trade-off |
|---|---|---|---|
| Ausência de valor (5, 11) | nil é um objeto; nil asUppercase falha só ao executar (did not understand) e o script continua | String não aceita null; usar String? sem tratar não compila; !! reabre o risco em execução | Simplicidade e uniformidade × detecção antecipada, ao custo de mais sintaxe (?., ?:, !!) |
| Expressões (14) | Operadores são mensagens; 2 + 3 * 4 vale 20 (esquerda para a direita) | Precedência convencional; 2 + 3 * 4 vale 14 | Regra única, mas contraria a convenção × menos parênteses, com tabela maior para memorizar |
| Controle de fluxo (15) | ifTrue: e do: são mensagens com blocos; o programador define novas estruturas (vezes:) | if, for, while e return são construções da linguagem; funções inline também criam estruturas | Ortogonalidade e extensibilidade × familiaridade e curva de aprendizado menor |
| Expressões × comandos (16) | Atribuição é expressão; false ifTrue: ['x'] devolve nil sem aviso | Atribuição não é expressão (não compila como valor); if como valor exige else | Composição livre, que pode esconder erros × rejeição de erros comuns, com variáveis auxiliares |
| Inteiros (7, 8) | / devolve fração exata; ao exceder SmallInteger, vira LargePositiveInteger | / entre Int descarta a fração; Int.MAX_VALUE + 1 dá -2147483648 | Resultado matemático preservado, com ressalvas observadas na multiplicação em 3.2.5 × custo constante e previsível, com erro silencioso |
| Strings (10) | String de 8 bits e UnicodeString à parte; 'A😊' size conta bytes | String em UTF-16 na JVM; "A😊".length conta unidades UTF-16 | Texto simples e compacto, com Unicode separado × texto acentuado medido sem conversão, com caracteres fora do BMP ocupando duas unidades |
| Constantes (12) | Constância por convenção (método de classe); só argumentos são protegidos | val e const val verificados pelo compilador | Poucas construções e sistema que muda em execução × garantia antes de executar |
| Memória (11, 13) | Sem ponteiros; coleta de lixo da VM; WeakArray | Sem ponteiros na linguagem; coleta de lixo da JVM; WeakReference | Ambas eliminam liberação manual e acessos inválidos; o programador perde controle sobre o instante da coleta |
| Encapsulamento (23) | Método marcado como interno ainda pode ser chamado por outro cliente | Visibilidade verificada pelo compilador | Liberdade e exploração × garantia de invariantes |
| Polimorfismo, genéricos e sobrecarga (26 a 28) | Basta o objeto entender a mensagem; seletores distintos (nota:, valor:) | Interfaces, parâmetros de tipo e sobrecarga por tipo estático | Experimentação e reuso rápido × incompatibilidades detectadas antes de executar |
| Organização e compilação (3, 24, 25) | Máquina virtual com scripts; definições carregadas e atualizadas no ambiente | kotlinc gera bytecode; pacotes, módulos e compilação em artefatos | Agilidade de interação × contratos estáticos entre as partes do sistema |

Nem toda vantagem está do lado moderno. O Smalltalk oferece um núcleo mínimo, ortogonal e extensível, no qual seleção, repetição e funções definidas pelo usuário usam o mesmo mecanismo (mensagem e bloco), e, ao executar scripts, um ambiente que registra o erro e prossegue (como no caso do nil). O Kotlin, por sua vez, antecipa a detecção de erros e torna explícitas as garantias, mas depende de mais regras e de um compilador.

## Conclusão

*Quais decisões de projeto do Smalltalk ainda são interessantes hoje?* O modelo uniforme, em que tudo é objeto e toda computação é envio de mensagem, continua valendo. Ele permite que o programador crie novas estruturas de controle com o mesmo mecanismo das nativas (como vezes: no tópico 15), reduz o número de regras a aprender e garante ortogonalidade. Os blocos como objetos são o equivalente, no Smalltalk, das funções de primeira classe e lambdas que o Kotlin também oferece. A aritmética exata, com promoção automática de inteiros, evita que o programador pense na faixa de valores, ainda que a implementação testada tenha apresentado limitações na multiplicação. Por fim, o ambiente que carrega e atualiza definições sem o ciclo completo de compilar e religar favorece experimentação e ensino.

*Quais problemas ou limitações o Kotlin trata de maneira diferente?* O Kotlin trata, no sistema de tipos e no compilador, os erros que o Smalltalk só revela em execução: a ausência de valor (T?), a incompatibilidade de tipos, a atribuição acidental dentro de uma condição (if (x = 3) não compila), a reatribuição de constantes (val) e o acesso a membros fora da visibilidade declarada. O custo aparece em legibilidade e redigibilidade, com mais operadores e regras, e há saídas de emergência, como o !!, que devolvem ao programador a responsabilidade. Em outros pontos a solução moderna não é uma correção, e sim outro compromisso: o Int de tamanho fixo é previsível e rápido, mas transborda em silêncio, enquanto o Smalltalk preserva o valor (com a ressalva do tópico 8).

*Se uma nova linguagem fosse projetada hoje para um domínio semelhante, o que o grupo preservaria?* Para um domínio acadêmico e de ensino, o grupo manteria do Smalltalk o núcleo pequeno e uniforme, os blocos como valores, a possibilidade de definir estruturas de controle e o retorno rápido de uma execução interativa. Do Kotlin, manteria a tipagem estática com inferência, a ausência de nulos por padrão, a verificação de constantes, de visibilidade e de condicionais usadas como valor pelo compilador, além de pacotes e módulos para organizar sistemas maiores. A razão é que os dois conjuntos se complementam: a uniformidade reduz o custo de aprender, e as garantias estáticas reduzem o custo de errar e de manter o código. Essa avaliação é do grupo e se apoia nos experimentos registrados em cada tópico, que valem para as implementações e versões indicadas na seção Ambiente.

## Uso de Inteligência Artificial

O grupo utilizou ferramentas de IA generativa como apoio, conforme a política do enunciado (seção 12). Foram usados o *Codex (OpenAI)* e o *Claude (Anthropic)* para planejamento e organização inicial dos tópicos, configuração do Docker, elaboração e revisão dos exemplos de código, revisão da escrita e elaboração de comparações preliminares.

A IA não foi tratada como fonte bibliográfica. As informações técnicas sugeridas por essas ferramentas foram conferidas em fontes oficiais (especificação e documentação do Kotlin, manuais do GNU Smalltalk, documentação do JDK, livros de referência) e em execuções próprias dos exemplos, e as fontes estão em [docs/referencias.md](docs/referencias.md). O grupo é integralmente responsável por todo o conteúdo entregue.