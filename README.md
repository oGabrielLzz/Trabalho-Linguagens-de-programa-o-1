# Trabalho-Linguagens-de-programa-o-1
Trabalho-Linguagens-de-programação-1

O grupo:
   Gabriel Lázaro Guimarães Marques - 5800
   Francyelle de Oliveira Serrano - 5908
   Rayanne Christina Papini de Melo Souza - 5929
   Gabriel Luiz Magalhães Amorim - 5560
   Matheus Silva Palhares - 4249


Linguagem Histórica: Smalltalk
Linguagem Contemporânea: Kotlin

Breve justificativa: Escolhemos o par Smalltalk e Kotlin para contrapor o modelo clássico de orientação a objetos pura,
fundamentado em envio dinâmico de mensagens, tipagem dinâmica e um ambiente de execução unificado, com a abordagem contemporânea 
multiparadigma do Kotlin, que aposta em tipagem estática avançada, inferência de tipos, suporte a programação funcional e interoperabilidade moderna,
permitindo assim comparar diretamente como a evolução das decisões de projeto transformou os trade-offs entre flexibilidade em tempo de execução e a segurança de tipos,
previsibilidade e confiabilidade no paradigma orientado a objetos.

## Estudo comparativo

O [relatório](docs/relatorio/main.tex) reúne os 29 tópicos da disciplina. A abertura apresenta contexto histórico, paradigmas, implementação, propriedades desejáveis e amarrações. Os experimentos investigam quando uma mudança pode ser verificada na compilação e quando seu efeito só aparece ao executar o programa.

Smalltalk surgiu da pesquisa do Xerox PARC sobre computação pessoal como meio de expressão e aprendizagem. Kotlin nasceu da necessidade de evoluir produtos Java da JetBrains preservando bibliotecas e ferramentas. A síntese final compara três decisões nos exemplos do grupo: como introduzir novas regras, como carregar ou distribuir código e como lidar com inteiros que crescem além da representação inicial. Para sistemas acadêmicos, a conclusão propõe combinar a experimentação interativa de Smalltalk com os contratos de tipos e módulos de Kotlin. As [fontes históricas](docs/referencias.md) fundamentam o contexto.

## Como executar os exemplos

Na raiz do repositório, com o Docker em execução, confira o acesso ao motor e ao Compose. O primeiro build precisa de internet para baixar as ferramentas.

```sh
docker info
docker compose version
docker compose build
```

O serviço `smalltalk` usa GNU Smalltalk 3.2.5 (pacote Debian 3.2.5-1.3+b2). O serviço `kotlin` usa Kotlin/JVM 2.4.21 e Eclipse Temurin JDK 21.0.13.1+2. As duas imagens-base estão fixadas por digest. Os programas são lidos diretamente das pastas locais e o Kotlin é compilado dentro do contêiner. Basta repetir o comando depois de editar o código.

**Executar Kotlin**

```sh
docker compose run --rm kotlin exemplo
```

O arquivo [Exemplo.kt](linguagem-contemporanea/conta-bancaria/Exemplo.kt) contém apenas a função `main`. Ela mostra cada operação no terminal:

```text
Saldo inicial: 0
Depósito de 100. Saldo: 100
Saque de 30. Saldo: 70
Saque de 80 recusado: saldo insuficiente.
Saldo final: 70
```

**Executar Smalltalk**

```sh
docker compose run --rm smalltalk exemplo
```

O GNU Smalltalk executa [Exemplo.st](linguagem-historica/conta-bancaria/Exemplo.st) de cima para baixo. A saída é a mesma do Kotlin, mostrada acima. Para executar as duas demonstrações em sequência, use `sh testar.sh`.

Consulte a [comparação da conta bancária](comparacoes/experimentos/conta-bancaria.md) e as [referências de instalação](docs/referencias.md).

## Exemplos por tema

Depois do build, passe o nome da pasta ao serviço da linguagem. Por exemplo:

```sh
docker compose run --rm smalltalk memoria
docker compose run --rm kotlin memoria
```

| Nome da pasta | O que observar |
|---|---|
| `escopo` | O bloco acessa a turma externa e declara um aluno local. |
| `expressoes` | A média das notas alimenta uma comparação e uma condição lógica com a frequência. |
| `memoria` | Duas referências compartilham uma lista. Remover um item da cópia preserva a original. |
| `modularizacao` | O programa usa um cálculo definido em outro arquivo. Kotlin importa a função de um pacote e GNU Smalltalk carrega a classe com `fileIn:`. |
| `tipos` | A média das notas 7 e 8 com inteiros, frações ou reais, booleano e caractere; `3 + 'a'` falha na execução em Smalltalk e na compilação em Kotlin. |
| `representacao` | O maior `Int` somado a 1 dá a volta em Kotlin; o maior `SmallInteger` somado a 1 vira `LargePositiveInteger`. Fatorial de 25 com `Int`, `Long`, `BigInteger` e em Smalltalk. |
| `tipos-compostos` | Cadastro (`data class` × classe), índice por matrícula (`Map` × `Dictionary`) e figuras (`sealed` × subclasses). |
| `strings` | Tamanho de Ana, A(emoji) e ação; alteração de Ana para Eva; concatenação repetida; `Symbol`. |
| `variaveis` | Inscrições com `val`/`var`/`const val` × temporárias; literal somente leitura; objeto que sobrevive à variável local. |
| `coleta` | A lista anterior continua acessível por outra referência após a reatribuição. |
| `comandos` | Busca a primeira nota maior ou igual a 7 com seleção, repetição e retorno antecipado. |
| `expressoes-comandos` | Compara o valor de uma atribuição, de uma condicional e de um bloco no cálculo de notas. |
| `subprogramas` | Uma função ou método recebe uma nota e devolve a situação para quem fez a chamada. |
| `boletim` | Tópicos 18 a 29: parâmetros, funções como valores, abstração, TADs, encapsulamento, módulos, compilação separada, polimorfismo, genéricos, sobrecarga e exceções. |

Para executar o boletim nas duas linguagens:

```sh
docker compose run --rm smalltalk boletim
docker compose run --rm kotlin boletim
```

Em Kotlin, o serviço compila a biblioteca e o cliente em JARs distintos. Em Smalltalk, o cliente carrega as definições do boletim antes das chamadas. A saída termina com `Registradas após a falha: 1` nas duas versões. A análise está no [relatório](docs/relatorio/main.tex).


Para reproduzir a comparação de strings:

```sh
docker compose run --rm smalltalk strings
docker compose run --rm kotlin strings
```


## Uso de Inteligência Artificial

O grupo usou ferramentas de IA generativa como apoio, conforme a política do enunciado (seção 12). As informações foram buscadas em fontes bibliográfica. E cada afirmação técnica dos tópicos foi conferida na documentação oficial (especificação e documentação de Kotlin, manuais do GNU Smalltalk, Blue Book) ou em execução própria dos exemplos, e as fontes estão em [`docs/referencias.md`](docs/referencias.md). O grupo é responsável por todo o conteúdo entregue.

Uso do Codex (OpenAI) e Claude (Anthropic) para apoio ao planejamento e organização inicial, à configuração do Docker, à elaboração dos exemplos e à documentação dos resultados.
