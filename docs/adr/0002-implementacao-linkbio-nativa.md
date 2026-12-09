# ADR 0002 — Implementação de Página de Links (Linkbio) Nativa

## Status
Proposto (Aprovado em ambiente local)

## Contexto
A Comunidade Vitral utiliza o serviço externo "Hopp.bio" para concentrar links operacionais (WhatsApp, redes sociais, dízimos, apps). O Hopp impõe limitações visuais (fontes e cores fora da Marca Nova) e depende de plataforma de terceiros.

## Decisão
Implementar uma página nativa em `/links.html` (acessível via `comunidadevitral.com.br/links`) que substitui o Hopp integralmente.

### Especificações Visuais e Comportamentais:
1. **Design System:** Uso estrito da "Marca Nova" (Montserrat, Verde Petróleo, Tira de 4 cores).
2. **Layout "Pill":** Botões em formato de pílula (999px de radius) com bordas sólidas no estado fechado.
3. **Expansão Limpa (Plain Expansion):** Uso de `<details>` e `<summary>` sem bordas ou molduras ao redor do conteúdo expandido.
4. **Mídia Contextual:** Imagens aparecem apenas após a expansão, posicionadas no topo (largura total), acima do texto e botões de ação.
5. **Independência:** A página é isolada. Não possui o header/footer padrão do site para manter o foco operacional e carregar instantaneamente no celular.
6. **Acessibilidade:** Implementação sem JavaScript, utilizando elementos nativos do HTML5 para garantir compatibilidade com leitores de tela e navegação por teclado.

## Consequências
- **Positivas:** Identidade visual unificada, fim da dependência do Wix/Hopp, carregamento mais rápido, melhor controle sobre privacidade e links.
- **Neutras:** Manutenção manual de links (como o Hopp era mantido); acesso isolado (não indexado por padrão).
