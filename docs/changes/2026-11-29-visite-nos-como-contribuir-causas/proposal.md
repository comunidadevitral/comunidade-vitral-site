## Why

Três ajustes de conteúdo e navegação alinham o site à realidade atual da comunidade:

1. O item de menu "Contato" não descreve o destino — a página é um guia do visitante ("Sua primeira visita sem frio na barriga"). Renomear para "Visite-nos" melhora a clareza e conversa com os CTAs já existentes ("Venha nos visitar este domingo").
2. Não há página "Como Contribuir" no site novo, embora o Wix atual tenha esse conteúdo e a contribuição financeira seja parte declarada da espiritualidade da comunidade. Sem ela, o visitante não encontra como contribuir (urna, PIX, dados bancários).
3. A página "Causas & Cidade" afirma "3 eixos de atuação" em tempo presente, sugerindo ações sociais em andamento que não existem no momento. Isso compromete a credibilidade e soa a conteúdo institucional genérico. A página deve comunicar o **modo de servir** da Vitral, não um portfólio de projetos ativos.

## What Changes

- **Renomear** o item de menu "Contato" → "Visite-nos" em TODAS as páginas (10 arquivos HTML, incluindo 404). O `<title>`, o `<h3>Contato</h3>` do rodapé, o e-mail e a eyebrow permanecem inalterados (dados/conteúdo, não rótulo de navegação).
- **Nova página** `como-contribuir.html` (10ª página de conteúdo) com o conteúdo de `docs_old/como-contribuir.md` e do Wix atual: princípios de contribuição (alegria, condição, regularidade, compromisso), formas de contribuir (urna, PIX `financeiro@comunidadevitral.com.br`, Banco Itaú Ag 8299 C/C 24420-5), dados institucionais (CNPJ 49.075.286/0001-63) e tom acolhedor. **Sem** fluxo de pagamento ASAAS/cartão — o site permanece estático.
- **Nova fonte da verdade** `docs/conteudo/novo/como_contribuir.md`.
- **Revisar** `causas-e-cidade.html`: reposicionar de "3 eixos de atuação" para "nosso modo de servir", explicitando que não há causas em andamento no momento e que a Vitral serve por diaconia, parcerias e transparência. Atualizar `docs/conteudo/novo/cidade.md` (fonte da verdade) antes do HTML.
- **Correções técnicas no lote**:
  - Corrigir a tira de 4 cores malformada (`.hero-cta` inline `linear-gradient` inválido) em 7 arquivos: `quem-somos`, `encontros-e-pgs`, `causas-e-cidade`, `contato`, `criancas-e-familia`, `grande-banquete`, `jornada`.
  - Subir o breakpoint do drawer mobile de `1024px` para `1100px` em `css/estilo.css` (menu passa a 10 itens).
- **Navegação**: inserir "Como Contribuir" no menu em TODAS as páginas (após "Causas & Cidade", antes de "Visite-nos"). Menu passa de 9 para 10 itens.
- **SEO**: `sitemap.xml` atualizado com a 9ª URL (10 páginas + 404); nova página com head completo (title, description, canonical, OG, twitter, JSON-LD WebPage + BreadcrumbList).
- **BREAKING**: nenhum.

## Capabilities

### New Capabilities

(nenhuma)

### Modified Capabilities

- `site-estatico-vitral`: arquitetura passa de 9 para 10 páginas de conteúdo (+ `como-contribuir.html`); item de menu "Contato" renomeado para "Visite-nos"; menu ganha o item "Como Contribuir" (10 itens); sitemap lista 9 URLs; nova exigência de conteúdo e integração da página Como Contribuir; página Causas & Cidade passa a comunicar postura (modo de servir) em vez de ações em andamento.

## Impact

- Arquivos criados: `como-contribuir.html`, `docs/conteudo/novo/como_contribuir.md`, artefatos OpenSpec deste change.
- Arquivos modificados: nav nas 10 páginas HTML existentes (9 + 404), `css/estilo.css` (breakpoint do drawer), 7 arquivos com a tira de 4 cores corrigida, `sitemap.xml`, `docs/conteudo/novo/cidade.md`, `docs/specs/site-estatico-vitral.md`.
- Sem mudanças de stack, dependências ou build. CSS reutiliza tokens/componentes existentes (Marca Nova); JS intocado.
- Publicação: GitHub Pages via branch homologacao (subpath `/comunidade-vitral-site/`).