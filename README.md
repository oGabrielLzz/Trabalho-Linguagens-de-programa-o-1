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
| `tipos` | Inteiro, booleano, texto e coleção representam os dados de uma aluna. |

## Uso de Inteligência Artificial

O grupo utilizou o Codex como apoio ao planejamento, à configuração do Docker, à elaboração do exemplo e dos testes e à documentação dos resultados.
