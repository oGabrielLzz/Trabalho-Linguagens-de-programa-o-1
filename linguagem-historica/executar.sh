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

    # 1) Caminho exato relativo a BASE_DIR (ex.: fundamentos/02-paradigmas.st)
    if [ -f "$BASE_DIR/$alvo" ]; then
        printf '%s\n' "$BASE_DIR/$alvo"
        return 0
    fi

    # 2) Caminho sem extensão .st
    if [ -f "$BASE_DIR/$alvo.st" ]; then
        printf '%s\n' "$BASE_DIR/$alvo.st"
        return 0
    fi

    # 3) Busca por prefixo numérico (ex.: "2" ou "02" -> 02-*.st) ou nome parcial
    num="$(printf '%s' "$alvo" | sed -n 's/^0*\([0-9][0-9]*\)$/\1/p')"
    if [ -n "$num" ]; then
        padded="$(printf '%02d' "$num")"
        encontrado="$(find "$BASE_DIR" -maxdepth 2 -type f -name "${padded}-*.st" | sort | head -n 1)"
        if [ -n "$encontrado" ]; then
            printf '%s\n' "$encontrado"
            return 0
        fi
    fi

    encontrado="$(find "$BASE_DIR" -maxdepth 2 -type f -name "*${alvo}*.st" | sort | head -n 1)"
    if [ -n "$encontrado" ]; then
        printf '%s\n' "$encontrado"
        return 0
    fi

    return 1
}

rodar_st() {
    arquivo="$1"
    echo "=== Smalltalk: ${arquivo#"$BASE_DIR/"} ==="
    gst -q "$arquivo"
    echo ""
}

if [ "$TARGET" = "all" ] || [ "$TARGET" = "--all" ]; then
    arquivos="$(find "$BASE_DIR" -maxdepth 2 -type f -name "*.st" | sort)"
    if [ -z "$arquivos" ]; then
        echo "Nenhum arquivo .st encontrado em $BASE_DIR" >&2
        exit 1
    fi
    for arq in $arquivos; do
        rodar_st "$arq"
    done
    exit 0
fi

resolvido="$(resolver_arquivo "$TARGET" || true)"
if [ -z "$resolvido" ]; then
    echo "Exemplo Smalltalk não encontrado para: '$TARGET'" >&2
    echo "Exemplos de uso:" >&2
    echo "  $0 all" >&2
    echo "  $0 02" >&2
    echo "  $0 fundamentos/02-paradigmas.st" >&2
    echo "  $0 modularizacao/25-compilacao-separada.st" >&2
    exit 2
fi

rodar_st "$resolvido"