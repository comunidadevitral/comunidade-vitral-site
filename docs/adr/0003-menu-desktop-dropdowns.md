# 3. Menu de Links Desktop com Dropdowns Temáticos

Status: aceito

## Contexto

O menu de navegação principal da Comunidade Vitral era uma lista linear de 10 links
(Home, Quem Somos, No Que Cremos, Jornada, Grande Banquete, Encontros & PGs,
Crianças & Família, Causas & Cidade, Como Contribuir, Visite-nos). Esse formato
poluía o header em telas maiores e dificultava a navegação rápida por tema.

O site segue o sistema de design "Marca Nova" e é publicado em GitHub Pages na
branch `homologacao`. O JavaScript é limitado a `js/menu.js` para mobile menu
toggle e dropdowns desktop.

## Decisão

Implementar 3 dropdowns temáticos no desktop (>= 1024px), mantendo o CTA
"Visite-nos" como botão destacado à direita:

| Grupo | Itens | Tipo |
|-------|-------|------|
| **—** | Início | Link direto |
| **A Vitral** | Quem Somos, No Que Cremos | Dropdown |
| **A Jornada** | Jornada & Trilha de Novos, Grande Banquete | Dropdown |
| **Vida Comunitária** | Encontros & PGs, Crianças & Família, Causas & Cidade | Dropdown |
| **—** | Contribuir | Link direto |
| **CTA** | Visite-nos | Botão destacado |

## Consequências

- **Desktop (>= 1024px):** Menu em uma única linha (`flex-wrap: nowrap`), dropdowns
  abrem por clique ou teclado (Enter/Space), fecham com Escape ou clique fora.
  `aria-expanded`, `aria-haspopup="true"` nos triggers.
- **Mobile (< 1024px):** Inalterado. Hambúrguer e drawer laterais continuam
  funcionando normalmente.
- **Acessibilidade:** `aria-current="page"` no item ativo; foco visível
  (`--petroleo`); navegação por teclado completa.
- **Manutenção:** Header e footer são duplicados em 10 arquivos `.html` +
  `404.html`. Qualquer alteração visual/estrutural deve ser replicada
  manualmente em todos os arquivos.
- **`/links.html`:** Não herda header/footer institucional. Permanece isolado
  como página operacional de conversão.

## Arquivos afetados

- `css/estilo.css` — Dropdowns desktop (`@media (min-width: 1024px)`), `flex-wrap: nowrap`, `white-space: nowrap`.
- `js/menu.js` — Lógica de abertura/fechamento de dropdowns (clique + teclado).
- 11 páginas HTML (`index.html`, `quem-somos.html`, `no-que-cremos.html`,
  `jornada.html`, `grande-banquete.html`, `encontros-e-pgs.html`,
  `criancas-e-familia.html`, `causas-e-cidade.html`, `como-contribuir.html`,
  `contato.html`, `404.html`) — substituído o `<nav>` completo.

## Decisões de Teste

- `./scripts/verify.sh` → Links internos quebrados, aria-current, og:image,
  imgs sem alt, HTML balanceado, página de links.
- Teste visual em desktop e mobile.
- Teste de teclado (Tab, Escape, Enter, Space) nos dropdowns desktop.
