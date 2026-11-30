#!/usr/bin/env python3
"""
Teste de integridade dos PDFs gerados.
Verifica se cada PDF pode ser aberto, tem páginas, e contém texto.
"""

import sys
from pathlib import Path
from pypdf import PdfReader

PDF_DIR = Path("/home/vanderson/Projetos/backup-sostraducoes/PDFs")

def testar_pdf(caminho):
    """Testa se um PDF é válido e contém conteúdo."""
    try:
        reader = PdfReader(str(caminho))
        num_paginas = len(reader.pages)
        # Tentar extrair texto da primeira página
        texto = ""
        if num_paginas > 0:
            texto = reader.pages[0].extract_text() or ""
        return {
            "valido": True,
            "paginas": num_paginas,
            "tem_texto": len(texto.strip()) > 0,
            "erro": None
        }
    except Exception as e:
        return {
            "valido": False,
            "paginas": 0,
            "tem_texto": False,
            "erro": str(e)
        }

def main():
    pdfs = sorted(PDF_DIR.glob("*.pdf"))
    total = len(pdfs)
    
    if total == 0:
        print("Nenhum PDF encontrado em", PDF_DIR)
        sys.exit(1)
    
    print(f"Testando integridade de {total} PDF(s)...\n")
    
    ok = 0
    falha = 0
    sem_texto = 0
    
    for pdf in pdfs:
        resultado = testar_pdf(pdf)
        nome = pdf.name
        
        if not resultado["valido"]:
            print(f"  FALHA: {nome} -> {resultado['erro']}")
            falha += 1
        elif not resultado["tem_texto"]:
            print(f"  AVISO: {nome} -> sem texto extraível (pode ser só imagem)")
            sem_texto += 1
        else:
            print(f"  OK: {nome} ({resultado['paginas']} página(s))")
            ok += 1
    
    print(f"\n{'='*50}")
    print(f"RESULTADO: {ok} válido(s), {falha} falha(s), {sem_texto} sem texto extraível")
    print(f"{'='*50}")
    
    if falha > 0:
        sys.exit(1)

if __name__ == "__main__":
    main()