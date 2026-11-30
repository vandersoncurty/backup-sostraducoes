# 📚 Backup — SOS Traduções (sostradu.blogspot.com)

Este repositório contém um **backup local completo** do blog *SOS Traduções*, dedicado à tradução amadora (fan translation) em português da light novel *Ascendance of a Bookworm* (*Honzuki no Gekokujou* / *Filha Adotiva de um Arquiduque*), bem como do canal de notificações da tradutora no Telegram.

> **⚠️ Nota importante:** A tradutora Karina, idealizadora do projeto SOS Traduções, infelizmente faleceu devido a problemas de saúde. Não haverá mais novas traduções ou atualizações do blog. Este backup foi feito com o propósito de **preservar e conservar todo o conteúdo que ela publicou**, incluindo as traduções dos capítulos, o editorial de encerramento do Livro 1, os áudios de tradução ao vivo gravados por ela e as notificações do canal do Telegram.

---

## 🗂️ Estrutura do Repositório

```
backup-sostraducoes/
├── README.md                      # Este guia
├── mapa-sostradu.blogspot.com.md  # Mapa detalhado de todo o conteúdo
├── backup-sostradu.sh             # Script de atualização do backup (wget + XML)
├── gerar_pdfs.py                  # Script para gerar PDFs das postagens
├── venv-pdf/                      # Ambiente virtual Python (WeasyPrint)
├── backup-sostradu/               # Dados brutos do backup (HTML, XML, imagens)
│   ├── xml/
│   │   └── feed-completo.xml      # Feed Atom oficial do Blogger (30 posts)
│   ├── html/
│   │   └── sostradu.blogspot.com/
│   │       └── index.html         # Espelho visual da homepage
│   ├── posts/                     # Cada postagem em sua própria pasta
│   │   ├── boas-vindas/
│   │   ├── editorial/
│   │   ├── livro-1/
│   │   │   ├── capitulo-01/ ... capitulo-23/
│   │   └── livro-2/
│   │       ├── prologo/
│   │       └── capitulo-02/ ... capitulo-05/
│   └── metadata/
│       └── catalogo.csv           # Índice: título, data, URL, caminho, imagens
├── canal-telegram/                # Backup do canal de notificações da tradutora
│   ├── css/                       # Estilos do canal
│   ├── images/                    # Imagens compartilhadas no canal
│   ├── js/                        # Scripts do canal
│   ├── photos/                    # Fotos publicadas no canal
│   └── voice_messages/            # Áudios de tradução ao vivo gravados pela tradutora
└── PDFs/                          # PDFs gerados (texto + imagens, um por postagem)
    ├── filha-adotiva-de-um-arquiduque-livro-1-capítulo-1.pdf
    ├── ... (30 PDFs no total, um por postagem)
```

---

## 📖 Conteúdo do Blog

O blog contém **30 postagens únicas** (o sitemap lista 31 URLs, mas uma é duplicata), divididas da seguinte forma:

| Seção | Quantidade | Detalhes |
|-------|-----------|----------|
| Boas-vindas | 1 | Apresentação do projeto pela tradutora Karina |
| Editorial | 1 | Fim do Livro 1 do arco da Filha Adotiva de um Arquiduque |
| Livro 1 | 23 | Capítulos 1 a 23 (jun/2022 a dez/2025) |
| Livro 2 | 5 | Prólogo + Capítulos 1 a 5 (jan/2026 a abr/2026) |

**Período coberto:** junho de 2022 a abril de 2026  
**Autora:** Karina (SOS Traduções)  
**Status:** ⚠️ A tradutora faleceu devido a problemas de saúde. Não haverá novas postagens. Este backup é para preservação do conteúdo já publicado.

---

## 📄 Como Ler o Conteúdo

### Opção 1: HTML (navegador)
Cada postagem está salva como `index.html` dentro de sua respectiva pasta em `backup-sostradu/posts/`. Abra qualquer arquivo `index.html` em seu navegador para ler a postagem com formatação e imagens.

Exemplo:
```
backup-sostradu/posts/livro-1/capitulo-01/index.html
```

### Opção 2: PDF (impressão / leitura offline)
Os PDFs gerados estão na pasta `PDFs/`. Cada PDF contém o texto completo e as imagens da postagem correspondente, formatados em tamanho A4 com numeração de páginas. Todos os 30 PDFs foram testados e validados (integridade, texto extraível, presença de imagens quando aplicável).

Exemplo:
```
PDFs/filha-adotiva-de-um-arquiduque-livro-1-capítulo-1.pdf
```

Para regenerar os PDFs após atualizar o backup:

```bash
/home/vanderson/Projetos/backup-sostraducoes/venv-pdf/bin/python3 gerar_pdfs.py
```

Para testar a integridade dos PDFs:

```bash
/home/vanderson/Projetos/backup-sostraducoes/venv-pdf/bin/python3 testar_pdfs.py
```

### Opção 3: Mapa de conteúdo
Consulte o arquivo `mapa-sostradu.blogspot.com.md` para ver a lista completa ordenada de todas as postagens, com títulos, datas e links diretos. Inclui também uma **ordem de leitura recomendada** (do Capítulo 1 do Livro 1 até o Capítulo 5 do Livro 2).

### Opção 4: Canal do Telegram (notificações e áudios da tradutora)
A pasta `canal-telegram/` contém o backup completo do canal de notificações da tradutora, incluindo:
- **css/**, **images/**, **js/**: recursos visuais e scripts do canal
- **photos/**: fotos publicadas no canal
- **voice_messages/**: áudios de tradução ao vivo gravados pela própria Karina
- **messages.html**: index do hitórico de chat na íntegra. abra com seu navegador

Os áudios em `voice_messages/` são registros preciosos da tradutora traduzindo e comentando a obra ao vivo. Eles fazem parte deste backup como forma de preservar sua voz e seu trabalho.

---

## 🔄 Sobre Atualizações

⚠️ Como a tradutora Karina faleceu, **não haverá mais novas postagens** no blog nem no canal do Telegram. Este backup é definitivo para fins de preservação.

Os scripts `backup-sostradu.sh` e `gerar_pdfs.py` permanecem disponíveis caso seja necessário rebaixar ou regenerar o conteúdo existente, mas não haverá novos dados para capturar.

---

## 🧪 Como Verificar a Integridade

### 1. Contar postagens
```bash
find backup-sostradu/posts -name "index.html" | wc -l
# Deve retornar 30
```

### 2. Verificar o feed XML
```bash
grep -c '<entry>' backup-sostradu/xml/feed-completo.xml
# Deve retornar 30
```

### 3. Verificar os PDFs
```bash
ls PDFs/ | wc -l
# Deve retornar 30
```

### 4. Testar integridade dos PDFs
```bash
/home/vanderson/Projetos/backup-sostraducoes/venv-pdf/bin/python3 testar_pdfs.py
# Deve retornar: 30 válido(s), 0 falha(s), 0 sem texto extraível
```

### 5. Verificar tamanho dos arquivos HTML
Todos os `index.html` devem ter mais de 5.000 bytes (indica conteúdo real, não página de erro).

---

## ⚠️ Avisos Importantes

- Este é um **backup amador/fan-made**. O conteúdo original pertence à autora Mitsuki Mihara e à editora J-Novel Club / Hobby Japan.
- A tradutora Karina (SOS Traduções) faleceu devido a problemas de saúde. Não haverá mais novas traduções.
- Ela solicitava que os leitores **apoiem os lançamentos oficiais** quando estiverem disponíveis em português.
- Este backup tem o propósito exclusivo de **preservar e conservar** todo o conteúdo que ela publicou.

---

## 📬 Contato

- **Blog:** https://sostradu.blogspot.com/
- **Perfil da autora:** https://www.blogger.com/profile/09631997865292077582
- **Backup mantido em:** `/home/vanderson/Projetos/backup-sostraducoes/`

---

*Última atualização do backup: 30 de novembro de 2026*
