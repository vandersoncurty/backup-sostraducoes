#!/usr/bin/env python3
"""
Script para gerar PDFs de todas as postagens do backup do blog SOS Traduções.
Usa WeasyPrint para renderizar HTML + CSS + imagens em PDF.
"""

import os
import re
import sys
from pathlib import Path

# Adiciona o venv ao path para usar weasyprint
VENV_PYTHON = "/home/vanderson/Projetos/backup-sostraducoes/venv-pdf/bin/python3"

BASE_DIR = Path("/home/vanderson/Projetos/backup-sostraducoes/backup-sostradu")
PDF_DIR = Path("/home/vanderson/Projetos/backup-sostraducoes/PDFs")
CATALOGO = BASE_DIR / "metadata" / "catalogo.csv"

PDF_DIR.mkdir(parents=True, exist_ok=True)

def slugify(titulo):
    """Cria um nome de arquivo seguro a partir do título."""
    s = re.sub(r'[^\w\s-]', '', titulo.strip()).lower()
    s = re.sub(r'[-\s]+', '-', s)
    return s

def gerar_pdf(html_path, pdf_path):
    """Gera PDF de um arquivo HTML usando WeasyPrint."""
    # Ler HTML e ajustar caminhos de imagem para absolutos
    html_content = html_path.read_text(encoding="utf-8", errors="replace")

    # Converter caminhos relativos de imagem para absolutos (file://)
    base_dir = str(html_path.parent) + "/"
    html_content = re.sub(
        r'(src|href)=["\']([^"\']+)["\']',
        lambda m: f'{m.group(1)}="file://{base_dir}{m.group(2)}"' if not m.group(2).startswith(("http://", "https://", "file://", "#")) else f'{m.group(1)}="{m.group(2)}"',
        html_content
    )

    # Adicionar CSS básico para melhor impressão
    css = """
    <style>
        @page {
            size: A4;
            margin: 2cm;
            @bottom-center {
                content: "Página " counter(page) " de " counter(pages);
                font-family: sans-serif;
                font-size: 9pt;
                color: #666;
            }
        }
        body {
            font-family: "DejaVu Sans", sans-serif;
            font-size: 11pt;
            line-height: 1.5;
            color: #333;
        }
        h1, h2, h3 {
            color: #1a1a1a;
        }
        img {
            max-width: 100%;
            height: auto;
        }
        .post-content {
            max-width: 100%;
        }
    </style>
    """

    # Inserir CSS antes de </head> ou no início do body
    if "</head>" in html_content:
        html_content = html_content.replace("</head>", css + "</head>")
    else:
        html_content = css + html_content

    # Gerar PDF
    from weasyprint import HTML
    HTML(string=html_content, base_url=str(html_path.parent)).write_pdf(str(pdf_path))

def main():
    # Ler catálogo para obter títulos e pastas
    posts = []
    with open(CATALOGO, "r", encoding="utf-8") as f:
        header = f.readline()  # pular cabeçalho
        for linha in f:
            linha = linha.strip()
            if not linha:
                continue
            partes = linha.split("|")
            if len(partes) >= 4:
                titulo = partes[0]
                arquivo = partes[3]  # caminho relativo do index.html
                posts.append((titulo, arquivo))

    print(f"Encontradas {len(posts)} postagens no catálogo.\n")

    sucesso = 0
    falha = 0

    for i, (titulo, arquivo_rel) in enumerate(posts, 1):
        html_path = BASE_DIR / arquivo_rel
        if not html_path.exists():
            print(f"[{i}/{len(posts)}] ARQUIVO NÃO ENCONTRADO: {arquivo_rel}")
            falha += 1
            continue

        # Nome do PDF baseado no título
        nome_pdf = slugify(titulo) + ".pdf"
        pdf_path = PDF_DIR / nome_pdf

        try:
            gerar_pdf(html_path, pdf_path)
            tamanho = pdf_path.stat().st_size
            print(f"[{i}/{len(posts)}] OK: {nome_pdf} ({tamanho:,} bytes)")
            sucesso += 1
        except Exception as e:
            print(f"[{i}/{len(posts)}] FALHA: {titulo} -> {e}")
            falha += 1

    print(f"\n{'='*50}")
    print(f"RESULTADO: {sucesso} sucesso(s), {falha} falha(s)")
    print(f"PDFs salvos em: {PDF_DIR}")
    print(f"{'='*50}")

if __name__ == "__main__":
    main()