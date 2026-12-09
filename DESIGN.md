# DESIGN.md — Comunidade Vitral

**Design System Oficial do Site Estático**  
Última atualização: Dez/2024  
Versão: 1.0

---

## 1. Princípios

Estes princípios regem **todas** as decisões visuais e de interação do site.

| Princípio | O que significa na prática |
| :--- | :--- |
| **Marca Nova é Lei** | Verde Petróleo (`#005f6b`) + Sálvia (`#94a69a`) + Montserrat. Nenhuma outra cor/fonte sem aprovação. |
| **Mobile-First Real** | Layouts pensados para 375px primeiro. Desktop é progressão, não exceção. |
| **Sem JS Obrigatório** | HTML/CSS nativos (`<details>`, `:target`, Clipboard API) antes de scripts. JS só para *enhancement*. |
| **Acessibilidade AA** | Contraste, foco visível (`outline`), semântica HTML, `alt` em toda imagem, labels em inputs. |
| **Expansão Limpa** | Acordeões (`<details name="...">`) sem bordas/boxes ao redor do conteúdo expandido. Imagem no topo. |
| **Feedback Imediato** | Ações (Copiar, Enviar) têm estado visual instantâneo ("Copiado!", loading). |
| **Isolamento Operacional** | Páginas de ação (ex.: `/links`) não herdam header/footer institucional. Foco na conversão. |
| **Zero Build Step** | HTML + CSS puros. Tokens via CSS Custom Properties. Deploy = `git push homologacao`. |

---

## 2. Tokens (Referência Rápida)

*Fonte da verdade: `css/tokens.css`. Valores abaixo são para consulta rápida.*

### Cores (Marca Nova)

| Token | Hex | Uso |
| :--- | :--- | :--- |
| `--petroleo` | `#005f6b` | **Primária**: Botões primários, links, bordas de foco, títulos de seção. |
| `--petroleo-deep` | `#00434d` | Hover/Active primário, textos fortes. |
| `--sage` | `#94a69a` | **Secundária**: Bordas de botões secundários, backgrounds sutis, ícones. |
| `--sage-lighter` | `#c6d6cc` | Backgrounds de seção, hover de botões outline. |
| `--sage-claro` | `#e9ede9` | Background principal de páginas claras. |
| `--off-black` | `#1f2421` | Textos principais (quase preto). |
| `--muted-nova` | `#5b6b63` | Textos secundários, descrições. |
| `--border-nova` | `#d7ded9` | Bordas de cards, inputs, divisores. |
| `--surface` | `#ffffff` | Background de cards, botões, áreas de conteúdo. |

**Gemas (Tira de 4 cores — Inegociável)**
| Token | Hex | Ordem |
| :--- | :--- | :--- |
| `--safira` | `#2f5f92` | 1 |
| `--esmeralda` | `#3f6f5a` | 2 |
| `--ambar` | `#d99b2b` | 3 |
| `--rubi` | `#b3493a` | 4 |

### Tipografia
| Token | Valor | Uso |
| :--- | :--- | :--- |
| `--font-serif` / `--font-sans` | `"Montserrat", system-ui, sans-serif` | **Única fonte do projeto**. Pesos: 400, 600, 700. |
| `--h1` | `clamp(2.1rem, 5vw, 3.6rem)` | Títulos de página (Hero). |
| `--h2` | `clamp(1.6rem, 3.4vw, 2.4rem)` | Títulos de seção (`h2`). |
| `--h3` | `clamp(1.2rem, 2.2vw, 1.5rem)` | Subtítulos (`h3`). |
| `--body` | `clamp(1.02rem, 1.5vw, 1.15rem)` | Corpo de texto padrão (`p`). |
| `--small` | `0.9rem` | Metadados, rodapés, legendas. |
| `--label` | `0.74rem` | Eyebrows, badges, textos miúdos (uppercase + letter-spacing). |

### Espaçamento & Raio
| Token | Valor | Uso |
| :--- | :--- | :--- |
| `--radius` | `10px` | Cards, containers, inputs. |
| `--radius-pill` | `999px` | **Botões (pill)**, badges, avatares. |
| `--space` | `clamp(1.25rem, 3.4vw, 2.5rem)` | Padding lateral padrão (`.container`). |
| `--section` | `clamp(3.25rem, 8vw, 6.5rem)` | Espaçamento vertical entre seções grandes. |
| `--maxw` | `1120px` | Largura máxima de conteúdo (`.container`). |
| `--bp-mobile` | `760px` | Breakpoint mobile/desktop. |

---

## 3. Componentes (Catálogo)

*Cada componente tem: HTML de referência + Classes CSS obrigatórias + Variações.*

### 3.1 Button
**Base:** `.btn` (mínimo 48px altura, `border-radius: var(--radius-pill)`, `font-weight: 700`, `transition: 0.15s`).

| Variação | Classes | Uso |
| :--- | :--- | :--- |
| **Primário (Petróleo)** | `.btn .btn-primary` | CTAs principais (WhatsApp, Baixar, Copiar). Fundo `--petroleo`, texto branco. |
| **Secundário (Outline Sálvia)** | `.btn .btn-outline` | Ações secundárias. Borda `--sage`, texto `--petroleo-deep`, fundo transparente. |
| **Escuro (Outline Petróleo)** | `.btn .btn-outline-dark` | Ações terciárias em fundos escuros. Borda `--petroleo`, texto `--petroleo`. |
| **Dourado** | `.btn .btn-gold` | **Apenas** destaque especial (ex.: botão "Inscreva-se" no Hero). Fundo `--ambar`. |
| **Copiar PIX** | `.btn-copy-pix` | Específico para chaves PIX. Borda `--sage`, estado `.copied` → `--petroleo` + "Chave copiada!". |

**HTML Referência:**
```html
<!-- Primário -->
<a class="btn btn-primary" href="...">Conversar no WhatsApp</a>

<!-- Copiar PIX -->
<button type="button" class="btn-copy-pix" data-pix="chave@exemplo.com">Copiar chave PIX</button>
```

### 3.2 AccordionCard (LinkCard Expansível)
**Padrão único do `/links` e futuras páginas operacionais.**

- **Comportamento:** `<details name="grupo-unico">` → Apenas 1 aberto por vez (acordeão nativo).
- **Fechado:** Apenas botão pílula (`.link-card:not([open]) summary` → `border: 2px solid var(--petroleo); border-radius: var(--radius-pill);`).
- **Aberto:** Sem borda/moldura (`.link-card[open]` → `border: none; border-radius: 0;`). Conteúdo expande limpo.
- **Estrutura Interna:** Imagem (largura total) → Texto → Botão de ação.

**HTML Referência:**
```html
<details class="link-card link-card--expands-plain" name="linkbio-items">
  <summary>
    <span class="link-card-title">Título do Card</span>
  </summary>
  <div class="card-content">
    <img src="assets/links/imagem.jpg" alt="" width="960" height="540">
    <p>Texto descritivo...</p>
    <a class="btn btn-primary" href="...">Ação</a>
  </div>
</details>
```

**CSS Chave (em `css/links.css`):**
```css
.link-card--expands-plain { border: none; background: transparent; }
.link-card--expands-plain:not([open]) summary { /* estilo pílula */ }
.link-card--expands-plain[open] summary { /* limpo, sem borda */ }
.card-content img { width: 100%; max-width: 100%; margin: 0 0 1rem; }
```

### 3.3 InfoCard (Estático)
Usado em páginas institucionais (ex.: Campanha Terrenos antiga, Torre de Oração antiga). **Não expande.**

- Container com `border: 1px solid var(--border); border-radius: var(--radius); padding: 1.25rem; text-align: center;`
- Imagem max-width 200px, margem auto.
- Texto `--muted`.

### 3.4 Hero (Home)
- Background: `linear-gradient(180deg, var(--sage-claro) 55%, #fff 100%)`.
- **Tira de 4 cores** (6px height) no rodapé do hero: `linear-gradient(90deg, var(--safira) 25%, var(--esmeralda) 25% 50%, var(--ambar) 50% 75%, var(--rubi) 75%)`.
- Emblema centralizado (`.hero-eyebrow` + `h1` + `.hero-sub`).
- CTAs: `.btn-primary` + `.btn-outline` lado a lado.

### 3.5 Header / Nav / Footer (Páginas Institucionais)
> **⚠️ Estado Atual:** Duplicados em 10 arquivos `.html`. Não componentizados tecnicamente.  
> **Regra:** Qualquer alteração visual/estrutural deve ser replicada **manualmente** em todos os 10 arquivos + `404.html` + `links.html` (se aplicável).  
> **Futuro:** Migrar para include/SSI ou build step quando viável.

**Estrutura Header:**
- `.site-header` (sticky, backdrop-blur, border-bottom `--border`).
- `.brand` (logo `logo-vitral-header.png` 44px + texto).
- `.nav-menu` (links com `aria-current="page"` no ativo).
- `.nav-toggle` (mobile, JS `js/menu.js`).
- `.nav-dropdown` (desktop >= 1024px): card com título e seta (▾).
- `.nav-dropdown-menu` (desktop): dropdown aberto por clique/teclado, com itens internos.
- `.nav-cta` (desktop): botão CTA destacado à direita (`Visite-nos`).

**Dropdown Desktop (>= 1024px):**
- Menu em uma única linha (`flex-wrap: nowrap`).
- `white-space: nowrap` nos itens para evitar quebra de texto.
- Dropdowns abrem por clique ou teclado (Enter/Space).
- Fechamento com Escape ou clique fora.
- `aria-expanded`, `aria-haspopup="true"` nos triggers.
- `aria-current="page"` no item ativo.

**Exemplo de card dropdown:**
```html
<li class="nav-dropdown">
  <button class="nav-dropdown-trigger" aria-expanded="false" aria-haspopup="true">
    A Vitral <span class="dropdown-arrow">▾</span>
  </button>
  <ul class="nav-dropdown-menu" aria-label="A Vitral">
    <li><a href="quem-somos.html">Quem Somos</a></li>
    <li><a href="no-que-cremos.html">No Que Cremos</a></li>
  </ul>
</li>
```

**Estrutura Footer:**
- `.site-footer` (bg `--off-black`, texto branco).
- Grid: Logo + Redes sociais (ícones 34px) + Contatos + Copyright.
- Ícones: `assets/logos/icone-{instagram,youtube,facebook,spotify}.png`.

### 3.6 SocialIcons (Rodapé + Linkbio)
- Tamanho: 34px (footer) / 38px (linkbio).
- Formato: PNG com fundo transparente.
- Wrapper: `<a aria-label="..."><img src="..." alt=""></a>`.
- Hover: `opacity: 0.8` (CSS padrão).

### 3.7 LinkBio Page (`/links.html`)
**Página Operacional Isolada:**
- **Não herda** Header/Footer institucional.
- `noindex`, fora do sitemap.
- Layout: Hero (Emblema + Bio + SocialIcons) → WhatsApp (3 botões) → AccordionCards (Apps, Contribuir, Terrenos, Torre).
- Acordeão global: `name="linkbio-items"`.
- Tokens: Herda `css/tokens.css` + `css/base.css` + `css/links.css` (isolado).

---

## 4. Padrões de UX Comportamental

| Padrão | Implementação | Onde Aplica |
| :--- | :--- | :--- |
| **Acordeão Nativo** | `<details name="grupo">` | Qualquer lista de cards expansíveis (ex.: FAQ, Eventos, Linkbio). |
| **Expansão Limpa** | CSS: `.card[open] { border: none; } .card-content { border-top: none; }` | Todos os `<details>` de conteúdo. |
| **Feedback "Copiado!"** | Clipboard API + `setTimeout(2000)` + classe `.copied` | Botões de cópia (PIX, e-mail, link). |
| **WhatsApp Direto** | `https://wa.me/5517996195302` + `target="_blank" rel="noopener"` | Todos os CTAs de conversa. |
| **Foco Visível** | `:focus-visible { outline: 3px solid var(--petroleo); outline-offset: 2px; box-shadow: 0 0 0 5px var(--surface); }` | **Todos** elementos interativos. |
| **Reduced Motion** | `@media (prefers-reduced-motion: reduce) { * { animation: none !important; transition: none !important; } }` | Global (`css/base.css`). |

---

## 5. Exceções Conhecidas

> Registre aqui **apenas** desvios intencionais e justificados do sistema.  
> Formato: `Data | Componente | Desvio | Justificativa | Responsável`

| Data | Componente | Desvio | Justificativa |
| :--- | :--- | :--- | :--- |
| 2024-12-09 | `/links.html` | Não usa Header/Footer institucional | Página operacional de conversão; foco 100% na ação, sem distração. |
| 2024-12-09 | `links.css` | Classes `.link-card--expands-plain`, `.btn-copy-pix` | Componentes novos, específicos do linkbio. Devem ser promovidos ao catálogo principal se reutilizados. |
| 2024-12-09 | Header/Footer | Duplicados em 10 arquivos HTML | Limitação técnica atual (HTML puro sem build/SSI). Documentado para futura refatoração. |
| 2024-12-09 | Menu Desktop | 3 Dropdowns temáticos + CTA "Visite-nos" | Substitui lista linear de 10 links por estrutura hierárquica. Melhora usabilidade e navegação. |
| 2024-12-09 | `js/menu.js` | Lógica de dropdowns desktop | Adicionada lógica de abertura/fechamento de dropdowns apenas para desktop. Mobile inalterado. |

---

## 6. Como Usar Este Documento (Guia Rápido)

### Para Implementar Nova Funcionalidade
1.  **Consulte a Seção 3 (Componentes)** → Existe componente pronto? Use-o (HTML + Classes).
2.  **Consulte a Seção 2 (Tokens)** → Cores, fontes, espaçamentos, raio. Não invente valores.
3.  **Consulte a Seção 4 (Padrões UX)** → Comportamento já definido? Siga o padrão.
4.  **Se precisar criar algo novo:**
    - Escreva o HTML seguindo a semântica e nomenclatura existente (`.btn-`, `.link-card-`, `.info-card`).
    - Adicione CSS em arquivo próprio (`css/nome.css`) importando `tokens.css`.
    - **Atualize este DESIGN.md** na Seção 3 com o novo componente.
    - Se for exceção, registre na Seção 5.

### Antes de Dar "Salva" (Commit + Push homologacao)
- [ ] Novos estilos usam tokens do `css/tokens.css`?
- [ ] Novos componentes seguem nomenclatura e estrutura da Seção 3?
- [ ] Comportamentos seguem padrões da Seção 4?
- [ ] `./scripts/verify.sh` passa sem erros?
- [ ] Se houver exceção visual/comportamental, ela está registrada na Seção 5?

---

## 7. Versionamento

| Versão | Data | Alterações | Autor |
| :--- | :--- | :--- | :--- |
| 1.0 | Dez/2024 | Criação inicial: Tokens, Componentes (Button, AccordionCard, InfoCard, Hero, Header, Footer, Social, LinkBio), Padrões UX, Exceções. | Agente + Ismael |
| 1.1 | Dez/2024 | Menu Desktop: 3 Dropdowns temáticos (A Vitral, A Jornada, Vida Comunitária), CTA "Visite-nos", lógica JS de dropdown, CSS para desktop >= 1024px. | Agente + Ismael |

---

**Fim do DESIGN.md v1.0**  
*Este documento vive na raiz do repositório. Deve ser lido antes de qualquer alteração visual/comportamental.*