# Comunidade Vitral — Site Estático

> Novo site estático da **Comunidade Vitral** (Igreja Presbiteriana Independente Vitral), em substituição ao site Wix. Todo o site — HOME, subpáginas e 404 — usa a identidade **"Marca Nova"** (verde petróleo/verde acinzentado e Montserrat), com o emblema oficial da marca no hero e a tira de 4 cores no rodapé.

---

## 📋 Sumário

- [Visão geral](#visão-geral)
- [Tecnologias](#tecnologias)
- [Estrutura do projeto](#estrutura-do-projeto)
- [Como rodar localmente](#como-rodar-localmente)
- [Validação visual com Impeccable](#-validação-visual-com-impeccable)
- [Como contribuir](#como-contribuir)
- [Licença](#licença)
- [Contato](#contato)

---

## 🎯 Visão geral

Este repositório contém o código-fonte do site oficial da Comunidade Vitral, um projeto **estático** (HTML5 + CSS puro, sem build step) publicado via **GitHub Pages** (branch `homologacao`).  
A identidade visual "Marca Nova" é aplicada uniformemente em todas as páginas, garantindo consistência e acessibilidade (WCAG 2.1 AA).

**URL pública**: https://comunidadevitral.github.io/comunidade-vitral-site/  
**Versão atual**: v3.1.0  
**Branch de trabalho**: `homologacao`  
**Branch de produção**: `main` (atualizada via push de `homologacao`)

---

## 🛠️ Tecnologias

- **HTML5** – estrutura semântica
- **CSS puro** – variáveis de design em `css/tokens.css` (paleta Marca Nova)
- **JavaScript mínimo** – `js/menu.js` (menu mobile e dropdowns desktop)
- **Fonte**: Montserrat (via Google Fonts)
- **Imagens**: formato WebP, com `loading="lazy"` onde apropriado
- **Meta tags**: SEO, Open Graph, Twitter Cards, schema.org
- **Hospedagem**: GitHub Pages (branch `homologacao`)

---

## 📁 Estrutura do projeto

```
.
├── 404.html
├── index.html
├── links.html
├── quem-somos.html
├── no-que-cremos.html
├── jornada.html
├── grande-banquete.html
├── encontros-e-pgs.html
├── criancas-e-familia.html
├── causas-e-cidade.html
├── como-contribuir.html
├── contato.html
├── assets/
│   ├── img/          # fotografias (WebP)
│   └── logos/        # logotipos e ícones
├── css/
│   ├── tokens.css    # design tokens (Marca Nova)
│   ├── base.css      # reset e utilitários
│   └── estilo.css    # estilos específicos
├── js/
│   └── menu.js       # toggle do menu mobile e dropdowns desktop
├── docs/
│   ├── conteudo/                 # fonte da verdade do conteúdo
│   │   ├── homepage.md           # conteúdo da HOME
│   │   └── demais páginas (markdown)
│   ├── agents/                   # configurações de habilidades de agente (Matt Pocock)
│   ├── adr/                      # decisões de arquitetura (ADR)
│   │   ├── 0001-links-page-on-site.md
│   │   ├── 0002-implementacao-linkbio-nativa.md
│   │   └── 0003-menu-desktop-dropdowns.md
│   ├── specs/                    # especificações spec-driven
│   │   ├── config.yaml
│   │   ├── marca-nova.md
│   │   └── site-estatico-vitral.md
│   └── changes/                  # histórico de mudanças (archive)
│       └── archive/              # diretórios de changes por data
├── docs_old/                     # material histórico/referência (não usado em produção)
├── .scratch/                     # issue tracker local (markdown)
├── DESIGN.md                     # design system v1.1
├── PRODUCT.md                    # produto truth (Impeccable init)
├── .impeccable/
│   └── config.json               # ignores do detector
├── LINKBIO-IMPLEMENTATION-LOG.md # log de implementações linkbio
└── README.md                     # este documento
```

---

## ▶️ Como rodar localmente

Como o site é totalmente estático, basta abrir qualquer arquivo HTML diretamente no navegador:

```bash
# exemplo
open index.html   # macOS
xdg-open index.html # Linux
start index.html  # Windows
```

Não é necessário instalar dependências ou rodar um servidor de desenvolvimento. (Se desejar, pode usar `python3 -m http.server` ou qualquer servidor estático simples.)

**Antes de cada push**, rode a verificação de consistência:

```bash
./scripts/verify.sh
```

Se quiser que o hook rode automaticamente, instale o hook local (não versionado) com:

```bash
./scripts/setup.sh
```

---

---

## 🔍 Validação visual com Impeccable

O projeto usa o [Impeccable](https://github.com/pbakaus/impeccable) (Paul Bakaus) como ferramenta de detecção de anti-padrões de UI (contraste, slop, layout). A instalação **não é versionada** (skills copiadas por harness). Documentação completa em `docs/agents/impeccable-setup.md`.

### Comandos principais

```bash
# instalar (uma vez)
npx -y -p github:pbakaus/impeccable impeccable install --yes --providers claude,codex,pi

# context (carrega PRODUCT.md/DESIGN.md)
npx -y impeccable context

# detect em arquivo ou URL (exige Chrome para URL)
npx -y impeccable detect index.html
npx -y impeccable detect http://localhost:8100/index.html --viewport 390x844
```

### Ignores configurados (`.impeccable/config.json`)

Regras ignoradas (falsos positivos ou parte da identidade):
- `ai-color-palette`, `side-tab` — a tira de 4 cores é marca inegociável
- `hero-eyebrow-chip`, `kicker-above-heading` — padrões de marca
- `low-contrast` — a maioria dos casos são falsos positivos (fundo com imagem)

Valor ignorado:
- `overused-font=montserrat` — Montserrat é a fonte primária da marca

### Correções de acessibilidade aplicadas (2026-12-11)

- Contraste AA nos estados hover do skip-link e dos botões primários
- `.section-dark .section-label` usa branco (era `--sage-lighter` sobre fundo escuro)
- `text-wrap: pretty` (p, li, blockquote) e `text-wrap: balance` (h1-h4)
- `max-width: 65ch` nos parágrafos de seção

---

## 🤝 Como contribuir

1. **Fork** este repositório.
2. Crie uma **branch** a partir de `homologacao` para sua feature ou correção:
   ```bash
   git checkout -b minha-feature homologacao
   ```
3. Faça suas alterações, respeitando as convenções do projeto:
   - Mantenha o conteúdo em `docs/conteudo/novo/` (markdown) – fonte da verdade.
   - Atualize apenas os arquivos HTML/CSS/JS necessários; lembre-se de que o header e footer são duplicados em todas as páginas.
   - Não use build step ou dependências de runtime.
4. Commit com mensagem clara no padrão:
   ```
   tipo(scope): descrição
   ```
   Exemplo: `docs(conteudo): atualiza texto da página Sobre`.
5. Push para sua fork e abra um **Pull Request** para a branch `homologacao` deste repositório.
6. Após revisão e aprovação, o maintainer fará o merge e fará o push para `main` (produção) quando apropriado.

> **Nota**: a branch `main` é usada apenas para deploys explícitos. O workflow padrão é: desenvolver em `homologacao`, testar, então `push origin homologacao:main` para publicar.

---

## 🔗 Seção Linkbio

Esta seção documenta a página `/links` implementada como substituição nativa do Hopp.bio.

**Objetivo**: Página de links nativa, substituindo o serviço externo Hopp.bio, com foco em conversão rápida e identidade visual Marca Nova.

**Funcionalidades implementadas**:
- Acordeão nativo (`<details name="linkbio-items">`) — apenas 1 aberto por vez
- Botão "Copiar PIX" com feedback visual (Clipboard API + fallback)
- Ícones sociais: Instagram, YouTube, Site
- Seção WhatsApp última da página
- Botão Spotify com URL direta
- Expansão limpa (sem moldura ao abrir)
- Botão "Copiar PIX" nas seções Como Contribuir e Campanha Terrenos

**Commits relevantes**:
- `c4c0285`: ícone site via arquivo internet.png
- `e8f8f7f`: Spotify text simplified
- `4c310bd`: icone site com contornos pretos reais
- `bbb4bbc`: seção WhatsApp última, reordena navegação
- `647949a`: titulo Torre de Oração e botão atualizados
- `d541f2b`: ícone site, texto grupo WhatsApp, botão Spotify
- `c4660ff`: implementa pagina /links (linkbio) nativa com expansao limpa e design pílula

**Artefatos relacionados**:
- `links.html` — página final
- `css/links.css` — estilos isolados
- `assets/logos/icone-site.png` — ícone site
- `DESIGN.md` — Design System v1.1
- `docs/adr/0001-links-page-on-site.md` — decisão arquitetural
- `docs/adr/0002-implementacao-linkbio-nativa.md` — implementação detalhada
- `CONTEXT.md` — glossário atualizado
- `scripts/verify.sh` — validação estendida

**Validação**:
- `./scripts/verify.sh` → TODAS AS VERIFICACOES PASSARAM
- HTML balanceado, sem erros de links internos, og:image presente

**Branch**: `homologacao` (GitHub Pages)
**Versão**: v3.1.0

---

## 🔗 Seção Menu Desktop

Esta seção documenta o menu de navegação principal com dropdowns temáticos implementado nas 11 páginas institucionais.

**Objetivo**: Substituir a lista linear de 10 links por uma estrutura hierárquica com 3 dropdowns temáticos, melhorando a usabilidade e navegação no desktop.

**Funcionalidades implementadas**:
- **3 Dropdowns temáticos** (desktop >= 1024px):
  - **A Vitral**: Quem Somos, No Que Cremos
  - **A Jornada**: Jornada & Trilha de Novos, Grande Banquete
  - **Vida Comunitária**: Encontros & PGs, Crianças & Família, Causas & Cidade
- **CTA Destacado**: Botão "Visite-nos" à direita com estilo `btn btn-primary`
- **Link direto**: Início e Contribuir
- **Acessibilidade**: `aria-expanded`, `aria-haspopup="true"`, `aria-current="page"`
- **Navegação por teclado**: Enter/Space para abrir dropdowns, Escape para fechar
- **Mobile**: Hambúrguer e drawer laterais inalterados

**Commits relevantes**:
- `f192d04`: feat(menu): dropdowns temáticos desktop com CTA Visite-nos
- `35e7644`: feat(menu): texto dropdown em uma linha (white-space nowrap)
- `c4660ff`: implementa pagina /links (linkbio) nativa com expansao limpa e design pílula
- `3195ef1`: DESIGN.md v1.0 — Design System completo do projeto

**Artefatos relacionados**:
- `links.html` — página linkbio
- `css/estilo.css` — estilos desktop dropdowns
- `js/menu.js` — lógica dropdowns e menu mobile
- `DESIGN.md` — Design System v1.1
- `docs/adr/0003-menu-desktop-dropdowns.md` — decisão arquitetural

**Validação**:
- `./scripts/verify.sh` → TODAS AS VERIFICACOES PASSARAM
- HTML balanceado, sem erros de links internos, og:image presente

**Branch**: `homologacao` (GitHub Pages)
**Versão**: v3.1.0

---

## 📞 Contato

- **E-mail**: contato@comunidadevitral.com.br
- **WhatsApp**: https://wa.me/5517996195302
- **Endereço**: Rua Armando Cazari, 397 - Residencial e Empresarial Áscolo Martin, São José do Rio Preto - SP - CEP 15063-176
- **Redes sociais**:
  - Instagram: @comunidadevitral
  - YouTube: Canal Comunidade Vitral
  - Facebook: Comunidade Vitral
  - Spotify: show/1prjsrcxPho9otrP1VUWT4

---

*Atualizado em: 2024-12-09*