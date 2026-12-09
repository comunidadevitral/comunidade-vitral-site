# Especificação: Checklist Futuro — Ajustes e Melhorias Pendentes

## Problema
Durante ajustes na página `/links.html` e no menu de navegação, foram identificados itens que precisam ser revisados ou corrigidos no futuro, mas que não bloqueiam o deploy atual. Este documento serve como registro para não esquecer.

## Itens Pendentes

| ID | Item | Status | Descrição | Local |
|----|------|--------|-----------|-------|
| 001 | Ícone do site (`icone-site.png`) | ✅ Concluído | Substituído pelo arquivo `internet.png` do usuário. Funcionando na seção de links sociais do `/links.html`. | `links.html` linha 33 |
| 002 | Botão Spotify — texto simplificado | ✅ Concluído | Texto alterado para "Ouvir mensagens no Spotify" (sem repetir "Spotify" duas vezes). | `links.html` |
| 003 | Botão Spotify — ícone no header | ✅ Concluído | Ícone do Spotify na seção social do `/links.html` funciona. | `links.html` |
| 004 | Botão Fique Por Dentro | ✅ Concluído | Texto alterado de "Grupo WhatsApp" para "Fique Por Dentro". | `links.html` |
| 005 | Botão Conversar no WhatsApp | ✅ Concluído | Posição mantida no final da pilha de botões. | `links.html` |
| 006 | Botão Canal WhatsApp | ✅ Concluído | Posição mantida como último botão da pilha. | `links.html` |
| 007 | Menu desktop — dropdowns | ✅ Concluído | 3 dropdowns implementados: A Vitral, A Jornada, Vida Comunitária. CTA "Visite-nos" à direita. | `css/estilo.css`, `js/menu.js` |
| 008 | Menu desktop — texto em uma linha | ✅ Concluído | `white-space: nowrap` aplicado aos botões dropdown para evitar quebra de linha ("A Vitral" não quebra mais). | `css/estilo.css` |
| 009 | Menu desktop — `flex-wrap: nowrap` | ✅ Concluído | `.nav-menu` no desktop mantém todos os itens em uma linha. | `css/estilo.css` |
| 010 | Menu mobile | ✅ Inalterado | Hambúrguer e drawer funcionam normalmente. Não foi alterado. | `css/estilo.css`, `js/menu.js` |
| 011 | Ícone do site `terreno.jpg` | ✅ Concluído | Baixado e referenciado corretamente no `links.html`. | `assets/links/terreno.jpg` |
| 012 | Ícone do site `mno.png` (Torre de Oração) | ✅ Concluído | Baixado e referenciado corretamente no `links.html`. | `assets/links/mno.png` |
| 013 | `verify.sh` — checagem do linkbio | ✅ Concluído | Script verifica existência de WhatsApp, grupo, canal, Spotify, Instagram, YouTube, PIX Terrenos, Torre de Oração, ausência de formulários/eventos, ausência de links internos para `links.html`. | `scripts/verify.sh` |

## Itens em Aberto (Futuro)

| ID | Item | Prioridade | Observações |
|----|------|------------|-------------|
| F01 | Análise de métricas/analytics | Baixo | Não há analytics (Google Analytics, Plausible, etc.) instalado. Se necessário, adicionar. |
| F02 | Redirecionamentos de URLs antigas | Baixo | Se nomes de páginas mudarem no futuro, links externos quebrarão. Considerar arquivo `_redirects` ou similar. |
| F03 | Teste em dispositivo móvel real | Médio | Testar em celular físico, não apenas simulação no navegador. |
| F04 | Backup local do repositório | Médio | Verificar se há cópia local dos arquivos fora do GitHub. |
| F05 | Privacidade/LGPD | Baixo | O site não coleta dados, mas se adicionar formulário ou analytics, será necessário política de privacidade. |
| F06 | Domínio próprio (`comunidadevitral.com.br`) | Médio | Quando o domínio estiver configurado, atualizar canonical/OG nas páginas. O QR Code já divulgado aponta para o subpath do GitHub Pages. |

## Prioridade de Execução

1. **Alta**: Nenhum item crítico pendente no momento.
2. **Média**: Teste em dispositivo móvel real, backup local.
3. **Baixa**: Analytics, redirecionamentos, LGPD.

---

**Nota**: Este documento deve ser revisado periodicamente para garantir que nenhum item fique esquecido.