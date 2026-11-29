## Why

Blocos de convite (`.hero-cta`) em várias páginas estão visualmente colados: a tira de 4 cores inline encosta no texto acima e nos botões abaixo, sem respiro. O alinhamento dos CTAs é inconsistente (alguns à esquerda, outros centralizados) e a hierarquia de botões varia (`.btn-gold` usado como primário em algumas páginas, `.btn-primary` em outras), contrariando a "Gramática de chamada para ação" da spec.

## What Changes

- **Nova camada CSS** `.concluding-cta` (em `css/estilo.css`) que:
  - dá `margin-top` à tira de 4 cores inline (respiro acima);
  - centraliza o `.hero-cta` (`.concluding-cta .hero-cta { justify-content: center; }`);
  - adiciona `margin-top` ao `.hero-cta` (respiro abaixo da tira).
- **Aplicar `.concluding-cta`** nos blocos de convite final das páginas que têm a tira inline: `contato`, `causas-e-cidade`, `quem-somos`, `encontros-e-pgs`, `criancas-e-familia`, `grande-banquete`, `jornada`, `como-contribuir`.
- **Padronizar hierarquia**: 1 botão primário + 1 secundário outline por bloco; eliminar `.btn-gold` como primário (trocar por `.btn-primary`) em `encontros-e-pgs`, `criancas-e-familia`, `grande-banquete`.
- **Centralizar** todos os `.hero-cta` via CSS (afeta HOME e demais páginas).
- **BREAKING**: nenhum.

## Capabilities

### New Capabilities

(nenhuma)

### Modified Capabilities

- `site-estatico-vitral`: padrão de CTA passa a exigir espaçamento mínimo entre tira de 4 cores e botões, alinhamento centralizado e hierarquia 1 primário + 1 secundário por bloco de convite.

## Impact

- Arquivos modificados: `css/estilo.css` (nova camada), 8 HTMLs com `.concluding-cta` e ajuste de `.btn-gold` → `.btn-primary`.
- Sem mudanças de stack, dependências ou build.
- Publicação: GitHub Pages via branch homologacao.