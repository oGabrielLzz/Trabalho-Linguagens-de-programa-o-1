## Como executar os experimentos (via Docker)

Os ambientes de execução ficam isolados em contêineres Docker com **Kotlin 2.4.21 (JVM)** e **GNU Smalltalk 3.2.5**.

### 1. Construir as imagens Docker (uma vez)

```bash
docker build -t tp-kotlin docker/kotlin
docker build -t tp-smalltalk docker/smalltalk
```

____________________________________________________________________________________________________________________________

### 2. Linux / WSL (Bash)

#### Comando  (Kotlin / JVM)

```bash
docker run --rm -v "$PWD/linguagem-contemporanea:/codigo" tp-kotlin /codigo/executar.sh <alvo>
```

#### Exemplos de uso (Kotlin / JVM)

```bash
# Por número do tópico (ex.: tópico 02 - Paradigmas)
docker run --rm -v "$PWD/linguagem-contemporanea:/codigo" tp-kotlin /codigo/executar.sh 02

# Por caminho relativo do arquivo (ex.: tópico 05 - Identificadores e amarrações)
docker run --rm -v "$PWD/linguagem-contemporanea:/codigo" tp-kotlin /codigo/executar.sh escopo/05-identificadores-e-amarracoes.kt

# Todos os exemplos da linguagem de uma vez
docker run --rm -v "$PWD/linguagem-contemporanea:/codigo" tp-kotlin /codigo/executar.sh all
```

#### Comando genérico (GNU Smalltalk)

```bash
docker run --rm -v "$PWD/linguagem-historica:/codigo" tp-smalltalk /codigo/executar.sh <alvo>
```

#### Exemplos de uso (GNU Smalltalk)

```bash
# Por número do tópico (ex.: tópico 02 - Paradigmas)
docker run --rm -v "$PWD/linguagem-historica:/codigo" tp-smalltalk /codigo/executar.sh 02

# Por caminho relativo do arquivo (ex.: tópico 05 - Identificadores e amarrações)
docker run --rm -v "$PWD/linguagem-historica:/codigo" tp-smalltalk /codigo/executar.sh escopo/05-identificadores-e-amarracoes.st

# Todos os exemplos da linguagem de uma vez
docker run --rm -v "$PWD/linguagem-historica:/codigo" tp-smalltalk /codigo/executar.sh all
```

____________________________________________________________________________________________________________________________

### 3. Windows (PowerShell)

#### Comando  (Kotlin / JVM)

```powershell
docker run --rm -v "${PWD}/linguagem-contemporanea:/codigo" tp-kotlin /codigo/executar.sh <alvo>
```

#### Exemplos de uso (Kotlin / JVM)

```powershell
# Por número do tópico (ex.: tópico 02 - Paradigmas)
docker run --rm -v "${PWD}/linguagem-contemporanea:/codigo" tp-kotlin /codigo/executar.sh 02

# Por caminho relativo do arquivo (ex.: tópico 05 - Identificadores e amarrações)
docker run --rm -v "${PWD}/linguagem-contemporanea:/codigo" tp-kotlin /codigo/executar.sh escopo/05-identificadores-e-amarracoes.kt

# Todos os exemplos da linguagem de uma vez
docker run --rm -v "${PWD}/linguagem-contemporanea:/codigo" tp-kotlin /codigo/executar.sh all
```

#### Comando genérico (GNU Smalltalk)

```powershell
docker run --rm -v "${PWD}/linguagem-historica:/codigo" tp-smalltalk /codigo/executar.sh <alvo>
```

#### Exemplos de uso (GNU Smalltalk)

```powershell
# Por número do tópico (ex.: tópico 02 - Paradigmas)
docker run --rm -v "${PWD}/linguagem-historica:/codigo" tp-smalltalk /codigo/executar.sh 02

# Por caminho relativo do arquivo (ex.: tópico 05 - Identificadores e amarrações)
docker run --rm -v "${PWD}/linguagem-historica:/codigo" tp-smalltalk /codigo/executar.sh escopo/05-identificadores-e-amarracoes.st

# Todos os exemplos da linguagem de uma vez
docker run --rm -v "${PWD}/linguagem-historica:/codigo" tp-smalltalk /codigo/executar.sh all
```

> **Observação no Windows:** caso `${PWD}` falhe na montagem de volume em versões mais antigas do PowerShell, substitua por `${pwd.Path}`.

____________________________________________________________________________________________________________________________