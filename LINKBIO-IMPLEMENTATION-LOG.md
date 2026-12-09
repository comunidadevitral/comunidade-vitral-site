# Documentação Completa da Implementação do Linkbio - Comunidade Vitral

---

## Resumo Executivo

Implementação completa da página de links (`/links.html`) como substituição nativa do Hopp.bio, seguindo o Design System "Marca Nova" da Comunidade Vitral.

**Status:** ✅ Publicado em `homologacao` (GitHub Pages)
**Branch:** `homologacao`
**Último commit:** `c4c0285`

---

## Cronologia das Implementações

| Data | Commit | Descrição |
|------|--------|-----------|
| Dez/2024 | `c4660ff` | Implementação inicial da página `/links` nativa |
| Dez/2024 | `d47cb73` | Botão "Copiar PIX" nas seções Como Contribuir e Campanha Terrenos |
| Dez/2024 | `e608cd4` | Reordenação de botões, ícone site padrão, Spotify como primeiro |
| Dez/2024 | `e66dc90` | Une Campanha Terrenos na seção Como Contribuir |
| Dez/2024 | `647949a` | Título "Torre de Oração" → "Movimentos e Eventos" |
| Dez/2024 | `bbb4bbc` | Seção WhatsApp como última, reordena navegação |
| Dez/2024 | `e8f8f7f` | Texto Spotify simplificado |
| Dez/2024 | `4c310bd` | Ícone site com contornos pretos |
| Dez/2024 | `c4c0285` | Ícone site via arquivo internet.png |

---

## Arquitetura Final da Página `/links.html`

### Estrutura de Seções (Ordem Final)

```html
1. Hero + Ícones Sociais
   ├── Instagram
   ├── YouTube
   └── Site (comunidadevitral.com.br) - ícone internet.png

2. Navegação Rápida (nav.links-list)
   ├── 1. Spotify → "Ouvir mensagens no Spotify"
   ├── 2. Fique Por Dentro (Grupo WhatsApp)
   ├── 3. Conversar no WhatsApp (wa.me)
   └── 4. Canal WhatsApp

3. Vida Devocional Diária (section)
   ├── App da Bíblia — YouVersion (expandível)
   ├── App Lectio 365 (expandível)
   └── Bíblia para Crianças (expandível)

4. Como Contribuir (section)
   ├── Ofertas e Dízimos (expandível, com botão Copiar PIX)
   └── Campanha Terrenos (expandível, com botão Copiar PIX)

5. Movimentos e Eventos (section)
   └── Participar da Torre de Oração (expandível)

6. WhatsApp (section - ÚLTIMA)
   ├── Fique Por Dentro (Grupo)
   ├── Conversar no WhatsApp
   └── Canal WhatsApp

7. Footer
```

---

## Componentes e Padrões Implementados

### 1. Acordeão Nativo (`<details name="linkbio-items">`)
- **Comportamento:** Apenas 1 card aberto por vez (acordeão nativo do HTML5)
- **Sem JavaScript** — usa atributo nativo `name`
- **Acessibilidade** — funciona com teclado/leitores de tela

### 2. Expansão Limpa (CSS)
```css
.link-card--expands-plain {
  border: none; background: transparent;
}
.link-card--expands-plain:not([open]) summary {
  border: 2px solid var(--petroleo); border-radius: var(--radius-pill);
}
.link-card--expands-plain[open] summary {
  border: none; border-radius: 0;
}
```

### 3. Botão "Copiar PIX" (`.btn-copy-pix`)
- **API:** Clipboard API nativa + fallback `document.execCommand('copy')`
- **Feedback visual:** "Chave copiada!" por 2s + classe `.copied`
- **Estilo:** Botão pílula (`border-radius: var(--radius-pill)`)

### 4. Botões Padrão (`.link-btn`)
| Variação | Classes | Uso |
|----------|---------|-----|
| Primário | `.link-btn-primary` | CTAs principais (WhatsApp, Baixar, Copiar) |
| Secundário | `.link-btn` | Ações padrão |
| Copiar PIX | `.btn-copy-pix` | Específico para chaves PIX |

---

## Design System (Tokens Marca Nova)

| Token | Valor | Uso |
|-------|-------|-----|
| `--petroleo` | `#005f6b` | Primária, botões, bordas, foco |
| `--petroleo-deep` | `#00434d` | Hover/Active |
| `--sage` | `#94a69a` | Secundária, bordas sutis |
| `--sage-lighter` | `#c6d6cc` | Backgrounds sutis |
| `--safira` | `#2f5f92` | Gemas (tira de 4 cores) |
| `--esmeralda` | `#3f6f5a` | Gemas |
| `--ambar` | `#d99b2b` | Gemas |
| `--rubi` | `#b3493a` | Gemas |
| `--font-serif/sans` | `Montserrat` | Única fonte do projeto |
| `--radius-pill` | `999px` | Botões pílula |
| `--radius` | `10px` | Cards, containers |

---

## Ícones Sociais (Padrão)

| Ícone | Arquivo | Tamanho | Estilo |
|-------|---------|---------|--------|
| Instagram | `icone-instagram.png` | 200x200 | Transparente, glifo branco |
| YouTube | `icone-youtube.png` | 200x200 | Transparente, glifo branco |
| Spotify | `icone-spotify.png` | 201x201 | Transparente, glifo verde |
| Facebook | `icone-facebook-branco.png` | 200x200 | Transparente, glifo branco |
| **Site** | `icone-site.png` | 200x200 | **PNG do usuário (internet.png)** |

---

## Funcionalidades Principais

### Botão "Copiar PIX"
```javascript
// Clipboard API nativa + fallback
navigator.clipboard.writeText(pix).then(feedback).catch(feedback);
// Fallback para navegadores antigos
document.execCommand('copy')
```
- **Feedback:** Texto muda para "Chave copiada!" por 2s
- **Estilo:** `.copied` → fundo petróleo, texto branco

### Acordeão Nativo
```html
<details class="link-card link-card--expands-plain" name="linkbio-items">
  <summary>Título</summary>
  <div class="card-content">...</div>
</details>
```
- Atributo `name="linkbio-items"` garante **apenas 1 aberto por vez**
- Sem JavaScript, nativo do HTML5

### Botão Spotify
- **Texto:** "Ouvir mensagens no Spotify"
- **URL:** `https://open.spotify.com/show/1prjsrcxPho9otrP1VUWT4`
- **Comportamento:** `target="_blank" rel="noopener"`
- **Estilo:** Botão pílula Marca Nova

---

## Validação de Qualidade

### Script `./scripts/verify.sh`
```bash
== Links internos quebrados == quebrados: nenhum
== aria-current por pagina == ok
== og:image por pagina == ok
== imgs sem alt == sem alt: nenhum
== HTML balanceado == ok
== Página de links (links.html) == ok
TODAS AS VERIFICACOES PASSARAM
```

### Checklist de Deploy
- [x] `git status` limpo
- [x] `./scripts/verify.sh` → PASS
- [x] `git push origin homologacao` → OK
- [x] GitHub Pages deploy automático

---

## Artefatos Entregues

| Arquivo | Descrição |
|---------|-----------|
| `links.html` | Página final do linkbio |
| `css/links.css` | Estilos isolados do linkbio |
| `assets/links/` | Imagens dos cards (youversion, lectio, kids, terreno, mno) |
| `assets/logos/icone-site.png` | Ícone do site (internet.png redimensionado) |
| `DESIGN.md` | Design System completo (v1.0) |
| `docs/adr/0001-links-page-on-site.md` | ADR decisão arquitetura |
| `docs/adr/0002-implementacao-linkbio-nativa.md` | ADR implementação |
| `CONTEXT.md` | Glossário atualizado |
| `scripts/verify.sh` | Validação estendida |

---

## Decisões Arquiteturais (ADRs)

### ADR 0001 - Página de Links Hospedada no Próprio Site
- **Decisão:** `/links` nativo, layout mínimo, fora do menu, acesso via QR Code/bio
- **Consequência:** Fim da dependência Hopp/Wix, identidade unificada

### ADR 0002 - Implementação de Linkbio Nativa
- **Decisão:** Expansão limpa, acordeão nativo, botão copiar PIX, Marca Nova
- **Consequência:** Zero JS obrigatório, acessibilidade nativa, design system coeso

---

## Próximos Passos Sugeridos

1. **Deploy em produção** — `git push origin main` quando aprovado
2. **QR Code** — Gerar para `https://comunidadevitral.com.br/links` (ou subpath)
3. **Analytics leve** — Plausible/Umami opcional para medir cliques
3. **Página de Eventos** — Usar padrão `AccordionCard` já documentado

---

## Comandos Úteis

```bash
# Validar tudo
./scripts/verify.sh

# Deploy homologação
git add . && git commit -m "msg" && git push origin homologacao

# Deploy produção (quando aprovado)
git push origin main

# Ver estrutura
git log --oneline -10
```

---

*Documentação gerada em Dez/2024 — Versão 1.0*
*Projeto: Comunidade Vitral — Linkbio Nativo*
*Branch: homologacao → GitHub Pages*