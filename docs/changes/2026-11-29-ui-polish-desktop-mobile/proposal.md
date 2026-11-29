## Why

A base visual Marca Nova está consistente, mas há oportunidades de polish que elevam a estética geral sem trocar a identidade: hierarquia tipográfica pode ganhar contraste, densidade de seções pode ser mais respirable, cards podem ter melhor alinhamento e imagens podem ganhar tratamento mais coeso. O objetivo é mobile-first com qualidade equivalente no desktop.

## What Changes

- **Tipografia**: reforçar hierarquia (eyebrow/section-label, H1/H2/H3, lead) com escala e espaçamentos mais consistentes; melhorar `line-height` de corpo e `letter-spacing` de labels.
- **Densidade de seções**: ajustar `--section` e paddings para respiro mais equilibrado; garantir que seções alternadas (`.section-alt`) e escuras (`.section-dark`) tenham ritmo consistente.
- **Cards**: alinhar altura mínima, espaçamento interno e hover; padronizar sombra/borda; garantir grid responsivo coeso (3 colunas desktop, 1 mobile).
- **Imagens**: padronizar `object-fit`, raios e espaçamento; garantir `width/height` e `loading="lazy"` onde aplicável; tratamento consistente de banner/hero.
- **Desktop**: revisar largura máxima (`--maxw`), gaps de grid e alinhamento de cabeçalhos de seção (`.section-head`) para leitura confortável em telas grandes.
- **BREAKING**: nenhum. Sem mudança de paleta, fonte ou marca.

## Capabilities

### New Capabilities

(nenhuma)

### Modified Capabilities

- `site-estatico-vitral`: padrão visual Marca Nova ganha refinamento de tipografia, densidade, cards e imagens, mantendo paleta/fonte/marca.

## Impact

- Arquivos modificados: `css/tokens.css`, `css/estilo.css` (tipografia, seções, cards, imagens, desktop).
- Sem mudanças de stack, dependências ou build.
- Publicação: GitHub Pages via branch homologacao.