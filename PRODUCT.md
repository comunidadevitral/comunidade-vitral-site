# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users
Visitantes da comunidade e pessoas da cidade que pesquisam na internet sobre espiritualidade.

## Product Purpose
O site da Comunidade Vitral informa e acolhe: apresenta quem somos, o que cremos, a jornada, encontros, grandes banquetes, programa para crianças e família, causas e cidade, contato com localização, além de páginas institucionais (quem-somos, no-que-cremos, jornada, encontros-e-pgs, grande-banquete, criancas-e-familia, causas-e-cidade, contato) e a página 404.

## Positioning
O site é a forma, visão, DNA e identidade específica da Comunidade Vitral: uma igreja de tradição histórica em São José do Rio Preto, cujo propósito declarado é "Existimos para que pessoas cansadas de fingir encontrem um lugar à mesa".

## Operating Context
Site estático (HTML5 + CSS puros, sem build step), publicado via GitHub Pages a partir da branch `homologacao`. Conteúdo fonte da verdade em `docs/conteudo/novo/*.md`. Design tokens em `css/tokens.css`.

## Capabilities and Constraints
- 9 páginas de conteúdo na raiz + `404.html`.
- Identidade visual "Marca Nova" (verde petróleo, verde sálvia, Montserrat) em todo o site; tira de 4 cores é inegociável.
- Preservar verbatim: textos, telefone 17 99619-5302, e-mail contato@comunidadevitral.com.br, endereço, CNPJ 49.075.286/0001-63, PIX financeiro@comunidadevitral.com.br, banco Itaú Ag 8299.
- Botões de WhatsApp usam `https://wa.me/5517996195302`.
- Manter acessibilidade AA e mobile-first.

## Brand Commitments
Identidade "Marca Nova" é lei: nenhuma outra cor ou fonte sem aprovação. Componentes e tokens documentados em `DESIGN.md`.

## Evidence on Hand
Conteúdo das páginas em `docs/conteudo/novo/*.md`; specs em `docs/specs/` (site-estatico-vitral, marca-nova).

## Product Principles
- A identidade "Marca Nova" é lei para todo o site.
- O conteúdo é a fonte da verdade; mudanças visuais não alteram textos.
- Sem JS obrigatório: HTML/CSS nativos antes de scripts.
- Acessibilidade AA como padrão.

## Accessibility & Inclusion
Contraste AA, foco visível, semântica HTML, alt em imagens, labels em inputs — conforme `DESIGN.md`.
