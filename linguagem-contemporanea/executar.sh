#!/bin/sh
set -eu

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
if [ -d "/codigo/fundamentos" ] || [ -d "/codigo/escopo" ] || [ -d "/codigo/modularizacao" ]; then
    BASE_DIR="/codigo"
else
    BASE_DIR="$SCRIPT_DIR"
fi

TARGET="${1:-all}"

resolver_arquivo() {
    alvo="$1"

    # 1) Caminho exato relativo a BASE_DIR (ex.: fundamentos/02-paradigmas.kt)
    if [ -f "$BASE_DIR/$alvo" ]; then
        printf '%s\n' "$BASE_DIR/$alvo"
        return 0
    fi

    # 2) Caminho sem extensão .kt
    if [ -f "$BASE_DIR/$alvo.kt" ]; then
        printf '%s\n' "$BASE_DIR/$alvo.kt"
        return 0
    fi

    # 3) Busca por prefixo numérico (ex.: "2" ou "02" -> 02-*.kt) ou nome parcial
    num="$(printf '%s' "$alvo" | sed -n 's/^0*\([0-9][0-9]*\)$/\1/p')"
    if [ -n "$num" ]; then
        padded="$(printf '%02d' "$num")"
        encontrado="$(find "$BASE_DIR" -maxdepth 2 -type f -name "${padded}-*.kt" | sort | head -n 1)"
        if [ -n "$encontrado" ]; then
            printf '%s\n' "$encontrado"
            return 0
        fi
    fi

    encontrado="$(find "$BASE_DIR" -maxdepth 2 -type f -name "*${alvo}*.kt" | sort | head -n 1)"
    if [ -n "$encontrado" ]; then
        printf '%s\n' "$encontrado"
        return 0
    fi

    return 1
}

rodar_kt() {
    arquivo="$1"
    jar_out="/tmp/kt_exemplo.jar"
    rm -f "$jar_out"

    echo "=== Kotlin: ${arquivo#"$BASE_DIR/"} ==="
    kotlinc "$arquivo" -include-runtime -d "$jar_out"
    java -jar "$jar_out"
    echo ""
}

if [ "$TARGET" = "all" ] || [ "$TARGET" = "--all" ]; then
    arquivos="$(find "$BASE_DIR" -maxdepth 2 -type f -name "*.kt" | sort)"
    if [ -z "$arquivos" ]; then
        echo "Nenhum arquivo .kt encontrado em $BASE_DIR" >&2
        exit 1
    fi
    for arq in $arquivos; do
        rodar_kt "$arq"
    done
    exit 0
fi

resolvido="$(resolver_arquivo "$TARGET" || true)"
if [ -z "$resolvido" ]; then
    echo "Exemplo Kotlin não encontrado para: '$TARGET'" >&2
    echo "Exemplos de uso:" >&2
    echo "  $0 all" >&2
    echo "  $0 02" >&2
    echo "  $0 fundamentos/02-paradigmas.kt" >&2
    echo "  $0 modularizacao/25-compilacao-separada.kt" >&2
    exit 2
fi

rodar_kt "$resolvido"