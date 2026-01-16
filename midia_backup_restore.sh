#!/bin/bash
#
# Script: midia_backup_restore.sh
# Descrição: Backup e restauração do diretório Midia do Vault Obsidian
# Autor: Sidney Crivellari
# Compatível: Ubuntu 24.04
#

set -euo pipefail

ORIGEM="/home/crivellari/vault_obsidian/CrivellariVault/Midia/"
DESTINO="/media/crivellari/HD_BACKUP/vault_obsidian/CrivellariVault.Midia"

DATA="$(date +%F_%H-%M-%S)"
ERRLOG="$HOME/midia_backup_${DATA}_erro.log"

usage() {
    echo "Uso:"
    echo "  $0 backup    -> copia Midia para o HD externo"
    echo "  $0 restore   -> restaura Midia do HD externo para o Vault"
}

# =======================
# Verificações
# =======================
if [[ ! -d "$(dirname "$ORIGEM")" ]]; then
    echo "Erro: Vault não encontrado." | tee "$ERRLOG"
    exit 1
fi

if [[ ! -d "$(dirname "$DESTINO")" ]]; then
    echo "Erro: HD externo não montado." | tee "$ERRLOG"
    exit 1
fi

if [[ $# -ne 1 ]]; then
    usage
    exit 1
fi

# =======================
# Execução
# =======================
case "$1" in
    backup)
        rsync -av --delete \
            "$ORIGEM" \
            "$DESTINO" \
            2> >(tee "$ERRLOG")
        ;;
    restore)
        rsync -av --delete \
            "$DESTINO" \
            "$ORIGEM" \
            2> >(tee "$ERRLOG")
        ;;
    *)
        usage
        exit 1
        ;;
esac

# =======================
# Pós-execução
# =======================
# Remove o arquivo de erro se estiver vazio
if [[ ! -s "$ERRLOG" ]]; then
    rm -f "$ERRLOG"
fi

