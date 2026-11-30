#!/bin/bash

# ============================================================
# Script de backup do blog SOS Traduções (sostradu.blogspot.com)
# ============================================================

set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BLOG_URL="https://sostradu.blogspot.com"
BACKUP_DIR="$BASE_DIR/backup-sostradu"

# Pastas
XML_DIR="$BACKUP_DIR/xml"
POSTS_DIR="$BACKUP_DIR/posts"
IMAGES_DIR="$BACKUP_DIR/images"
HTML_DIR="$BACKUP_DIR/html"
META_DIR="$BACKUP_DIR/metadata"

mkdir -p "$XML_DIR" "$POSTS_DIR" "$IMAGES_DIR" "$HTML_DIR" "$META_DIR"

CATALOGO="$META_DIR/catalogo.csv"
echo "titulo,data,url,arquivo" > "$CATALOGO"

log() { echo "[$(date '+%H:%M:%S')] $*"; }

# -----------------------------------------------------------
# 1. Backup oficial XML (feed Atom completo)
# -----------------------------------------------------------
log "Baixando feed XML oficial..."
curl -sL "$BLOG_URL/feeds/posts/default?max-results=500" -o "$XML_DIR/feed-completo.xml"
log "Feed XML salvo em $XML_DIR/feed-completo.xml"

# -----------------------------------------------------------
# 2. Backup das postagens (lista do mapa)
# -----------------------------------------------------------
# Formato: "Título|Data|URL|Pasta"
declare -a POSTS=(
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 2 - Capítulo 5|2026-04-15|$BLOG_URL/2026/04/ascendance-of-bookworm-filha-adotiva-de.html|livro-2/capitulo-05"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 2 - Capítulo 4|2026-02-11|$BLOG_URL/2026/02/ascendance-of-bookworm-filha-adotiva-de.html|livro-2/capitulo-04"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 2 - Capítulo 3|2026-01-26|$BLOG_URL/2026/01/ascendance-of-bookworm-filha-adotiva-de_26.html|livro-2/capitulo-03"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 2 - Capítulo 2|2026-01-14|$BLOG_URL/2026/01/ascendance-of-bookworm-filha-adotiva-de_14.html|livro-2/capitulo-02"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 2 - Capítulo 1 (Prólogo)|2026-01-12|$BLOG_URL/2026/01/ascendance-of-bookworm-filha-adotiva-de.html|livro-2/prologo"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 23|2025-12-22|$BLOG_URL/2025/12/ascendance-of-bookworm-filha-adotiva-de_22.html|livro-1/capitulo-23"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 22|2025-12-17|$BLOG_URL/2025/12/ascendance-of-bookworm-filha-adotiva-de_17.html|livro-1/capitulo-22"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 21|2025-12-10|$BLOG_URL/2025/12/ascendance-of-bookworm-filha-adotiva-de_10.html|livro-1/capitulo-21"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 20|2025-12-08|$BLOG_URL/2025/12/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-20"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 19|2025-11-07|$BLOG_URL/2025/11/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-19"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 18|2025-10-04|$BLOG_URL/2025/10/ascendance-of-bookworm-filha-adotiva-de_4.html|livro-1/capitulo-18"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 17|2025-10-02|$BLOG_URL/2025/10/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-17"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 16|2025-09-12|$BLOG_URL/2025/09/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-16"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 15|2025-08-29|$BLOG_URL/2025/08/ascendance-of-bookworm-filha-adotiva-de_29.html|livro-1/capitulo-15"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 14|2025-08-21|$BLOG_URL/2025/08/ascendance-of-bookworm-filha-adotiva-de_21.html|livro-1/capitulo-14"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 13|2025-08-18|$BLOG_URL/2025/08/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-13"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 12|2024-01-14|$BLOG_URL/2024/01/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-12"
"ASCENDANCE OF A BOOKWORM - FILHA ADOTIVA DE UM ARQUIDUQUE - LIVRO 1 - CAPÍTULO 11|2023-10-21|$BLOG_URL/2023/10/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-11"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 10|2023-02-01|$BLOG_URL/2023/02/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-10"
"Ascendance of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 9|2022-11-08|$BLOG_URL/2022/11/ascendance-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-09"
"Ascendence of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 8|2022-11-05|$BLOG_URL/2022/11/ascendence-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-08"
"Ascendence of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 7|2022-08-28|$BLOG_URL/2022/08/ascendence-of-bookworm-filha-adotiva-de_28.html|livro-1/capitulo-07"
"Ascendence of a Bookworm - Filha Adotiva de Um Arquiduque - Livro 1 - Capítulo 6|2022-08-15|$BLOG_URL/2022/08/ascendence-of-bookworm-filha-adotiva-de_15.html|livro-1/capitulo-06"
"Ascendence of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 5|2022-08-15|$BLOG_URL/2022/08/ascendence-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-05"
"Ascendence of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 4|2022-07-18|$BLOG_URL/2022/07/ascendence-of-bookworm-filha-adotiva-de.html|livro-1/capitulo-04"
"Ascendence of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 3|2022-06-28|$BLOG_URL/2022/06/ascendence-of-bookworm-filha-adotiva-de_28.html|livro-1/capitulo-03"
"Ascendence of a Bookworm - Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 2|2022-06-21|$BLOG_URL/2022/06/ascendence-of-bookworm-filha-adotiva-de_21.html|livro-1/capitulo-02"
"Filha Adotiva de um Arquiduque - Livro 1 - Capítulo 1|2022-06-16|$BLOG_URL/2022/06/filha-adotiva-de-um-arquiduque-livro-1.html|livro-1/capitulo-01"
"Editorial: Fim do Livro 1 do arco da Filha Adotiva de um Arquiduque!|2025-12-22|$BLOG_URL/2025/12/editorial-fim-do-livro-1-do-arco-da.html|editorial"
"Bem vindo!|2022-06-14|$BLOG_URL/2022/06/bem-vindo.html|boas-vindas"
)

log "Iniciando download de ${#POSTS[@]} postagens..."

for entry in "${POSTS[@]}"; do
    IFS='|' read -r titulo data url pasta <<< "$entry"
    
    DEST_DIR="$POSTS_DIR/$pasta"
    mkdir -p "$DEST_DIR"
    
    log "Baixando: $titulo"
    
    # Baixa página com recursos necessários (CSS, imagens inline)
    wget -q \
        --page-requisites \
        --convert-links \
        --adjust-extension \
        --no-parent \
        --directory-prefix="$DEST_DIR" \
        --timeout=30 \
        --tries=2 \
        "$url" 2>/dev/null || true
    
    # Renomeia o arquivo principal para index.html se necessário
    if [ -f "$DEST_DIR/$(basename "$url")" ]; then
        mv "$DEST_DIR/$(basename "$url")" "$DEST_DIR/index.html" 2>/dev/null || true
    fi
    
    # Adiciona ao catálogo
    echo "$titulo|$data|$url|$pasta/index.html" >> "$CATALOGO"
done

log "Download de postagens concluído."

# -----------------------------------------------------------
# 3. Backup da página inicial (espelho visual)
# -----------------------------------------------------------
log "Baixando página inicial (espelho visual)..."
wget -q \
    --page-requisites \
    --convert-links \
    --adjust-extension \
    --no-parent \
    --directory-prefix="$HTML_DIR" \
    --timeout=30 \
    --tries=2 \
    "$BLOG_URL/" 2>/dev/null || true
log "Página inicial salva em $HTML_DIR"

# -----------------------------------------------------------
# 4. Resumo
# -----------------------------------------------------------
echo ""
echo "=============================================="
echo "  BACKUP CONCLUÍDO"
echo "=============================================="
echo "XML oficial:      $XML_DIR/feed-completo.xml"
echo "Postagens:        $POSTS_DIR/"
echo "Espelho visual:   $HTML_DIR/"
echo "Imagens/mídia:    $IMAGES_DIR/"
echo "Catálogo:         $CATALOGO"
echo "=============================================="

# Contagem final
TOTAL=$(find "$POSTS_DIR" -name "index.html" | wc -l)
echo "Total de postagens baixadas: $TOTAL (esperado: 31)"
