## Why

Boas práticas de qualidade e performance estão pendentes: muitas imagens não têm `loading="lazy"` (138) nem `width/height` (12 logos), e não há rede de verificação automatizada. Isso afeta CLS, performance em rede móvel e consistência. Uma auditoria AA/SEO fecha o ciclo.

## What Changes

- **Imagens**: adicionar `loading="lazy"` nas imagens abaixo da dobra e `width`/`height` em todas (incluindo logos e ícones).
- **Verificação**: criar `scripts/verify.sh` (sem build) que checa links internos quebrados, `aria-current`, `og:image`, imgs sem `alt`, HTML balanceado.
- **Auditoria AA/SEO**: revisar foco visível, contraste, skip-link, alvos de toque, `title`/`description`, sitemap/robots/JSON-LD.
- **404**: padronizar (header/footer, links) mantendo `noindex`.
- **BREAKING**: nenhum.

## Capabilities

### New Capabilities

- `quality-verification`: script de verificação leve para consistência do site.

### Modified Capabilities

- `site-estatico-vitral`: imagens com lazy/width/height; verificação automatizada; auditoria AA/SEO.

## Impact

- Arquivos modificados: todos os HTMLs (imgs), `scripts/verify.sh` (novo), `404.html`.
- Sem mudanças de stack, dependências ou build.
- Publicação: GitHub Pages via branch homologacao.