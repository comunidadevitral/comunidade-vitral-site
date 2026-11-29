## 1. Conteúdo e documentação

- [x] 1.1 Criar `docs/conteudo/novo/como_contribuir.md` com o conteúdo aprovado (princípios, urna, PIX, Itaú Ag 8299 C/C 24420-5, CNPJ; tom acolhedor; sem emojis; sem ASAAS/cartão)
- [x] 1.2 Revisar `docs/conteudo/novo/cidade.md` (fonte da verdade) reposicionando "3 eixos de atuação" → "nosso modo de servir", sem sugerir causas em andamento

## 2. Nova página Como Contribuir

- [x] 2.1 Criar `como-contribuir.html`: head completo (title, description, canonical, OG/twitter, favicon, Montserrat, 3 CSS), skip-link, header com nav (10 itens, `aria-current="page"`), JSON-LD Organization + WebPage + BreadcrumbList
- [x] 2.2 Implementar as seções: hero (`.page-banner`), princípios (`.grid`/`.card` ou `.feature-list`), formas de contribuir (urna, PIX, banco), dados institucionais, FAQ (`.faq`), convite final com a tira de 4 cores corrigida
- [x] 2.3 Footer idêntico às demais páginas + `js/menu.js`

## 3. Integração e navegação

- [x] 3.1 Renomear "Contato" → "Visite-nos" no menu das 10 páginas HTML (9 + 404)
- [x] 3.2 Inserir "Como Contribuir" no menu das 10 páginas HTML (após "Causas & Cidade", antes de "Visite-nos")
- [x] 3.3 Atualizar `sitemap.xml` com `como-contribuir.html` (9 URLs)
- [x] 3.4 Adicionar bloco de divulgação/convite na HOME (`index.html`) linkando a nova página (opcional, se couber sem CTA concorrente)

## 4. Revisão de Causas & Cidade

- [x] 4.1 Atualizar `causas-e-cidade.html` conforme `docs/conteudo/novo/cidade.md` revisado: reposicionar cards/seções para "modo de servir", sem "3 eixos de atuação", sem ações em andamento
- [x] 4.2 Ajustar `meta description` e OG da página para não prometer "3 eixos"

## 5. Correções técnicas

- [x] 5.1 Corrigir a tira de 4 cores malformada em 7 arquivos (`quem-somos`, `encontros-e-pgs`, `causas-e-cidade`, `contato`, `criancas-e-familia`, `grande-banquete`, `jornada`)
- [x] 5.2 Subir o breakpoint do drawer mobile de `1024px` para `1100px` em `css/estilo.css`

## 6. Spec e verificação

- [x] 6.1 Atualizar `docs/specs/site-estatico-vitral.md` (10 páginas, "Visite-nos", "Como Contribuir", sitemap 9 URLs, nova Requirement Como Contribuir, Causas como postura)
- [x] 6.2 Validar links relativos internos, `aria-current`, og:image, contraste AA, responsividade 320px+ e menu com 10 itens em 1024-1100px
- [x] 6.3 Atualizar checkboxes deste tasks.md conforme execução