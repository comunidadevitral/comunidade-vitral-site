# SEO — completar gaps e automatizar verificação

Status: ready-for-agent

## Problem Statement

A auditoria (2026-12-11) mostrou base SEO sólida (title, description, canonical,
Open Graph, JSON-LD Organization/WebPage/BreadcrumbList, Church na home,
sitemap, robots.txt, og-image 1200x630), mas com gaps: Twitter Cards sem
title/description/image em todas as páginas, sitemap sem
lastmod/changefreq/priority, `links.html` com 10 imagens sem `loading`,
`404.html` sem OG/Twitter, e nenhuma verificação automatizada de SEO no
`verify.sh` — regressões só seriam notadas manualmente.

## Solution

Completar os metadados faltantes em todas as páginas e estender o seam
existente (`scripts/verify.sh`) com uma seção SEO que falha se qualquer
requisito regredir. Sem build step, sem dependências novas.

## User Stories

1. Como visitante que compartilha um link da Vitral no X/WhatsApp, quero ver título, descrição e imagem corretos, para que o compartilhamento represente bem a comunidade.
2. Como mantenedor, quero o sitemap com lastmod/changefreq/priority, para que crawlers priorizem e reindexem as páginas certas.
3. Como mantenedor, quero o `links.html` com lazy loading, para que a página (acesso por QR Code, mobile) carregue rápido sem CLS.
4. Como mantenedor, quero o 404 com OG/Twitter consistentes, para nenhum compartilhamento fique sem preview.
5. Como mantenedor, quero o `verify.sh` falhando se meta tags, sitemap, JSON-LD ou imagens regredirem, para não depender de revisão manual.

## Scenarios

### Scenario: Twitter Card completa
- **Given** qualquer página de conteúdo ou o 404
- **When** inspeciono o `<head>`
- **Then** existem `twitter:card`, `twitter:title`, `twitter:description` e `twitter:image` (espelhando os OG)

### Scenario: Sitemap informativo
- **Given** o `sitemap.xml`
- **When** um crawler o lê
- **Then** cada URL tem `loc`, `lastmod` (data do último commit do arquivo), `changefreq` e `priority`, e 404/links ficam fora

### Scenario: links.html sob demanda
- **Given** o `links.html`
- **When** o navegador carrega a página
- **Then** todas as imagens abaixo do emblema têm `loading="lazy"` (e todas têm width/height)

### Scenario: Verificação automática
- **Given** uma regressão (ex.: remover uma meta tag, um `lastmod` ou um `loading`)
- **When** rodo `./scripts/verify.sh`
- **Then** ele sai com código != 0 e aponta a página/regra; sem regressões, passa

## Implementation Decisions

- Twitter title/description/image espelham og:title/og:description/og:image (fonte única por página, sem divergência).
- `lastmod` do sitemap = data do último commit de cada HTML (git log), não data manual editável.
- Prioridades: home 1.0/weekly; contato 0.8/monthly; demais 0.7/monthly.
- 404 ganha OG/Twitter (og:url = home), sem canonical (URL servida é arbitrária no GitHub Pages) e mantém `noindex`.
- Seam único de teste: seção SEO dentro de `scripts/verify.sh` (seam existente mais alto). Red primeiro: a seção falha no estado atual; depois as correções a fazem passar.

## Testing Decisions

- Bom teste = comportamento externo verificável no HTML publicado (presença/validade de tags, XML válido, JSON-LD parseável), não implementação.
- Prior art: seções atuais do `verify.sh` (links, aria-current, og:image, alt, HTML balanceado).

## Out of Scope

- Schemas específicos por página (Article/Event/Place) — rich results, rodada futura.
- Google Search Console, PageSpeed/CWV de campo e submissão de sitemap.
- Trocar o `<title>` curto do `links.html` (25 chars, marca intencional).
- Domínio customizado (URLs seguem no subpath do GitHub Pages).

## Further Notes

Requisito-fonte: `docs/specs/site-estatico-vitral.md` § "SEO e metadados por página" (atualizado para incluir Twitter completo e campos do sitemap).
