# Especificação: Página de Links (Linkbio) no próprio site — Comunidade Vitral

Status: ready-for-agent

## Problema

A Comunidade Vitral mantém sua página link-in-bio fora do site, no Hopp by Wix (`hopp.bio/comunidade-vitral`), com foco operacional: conversar no WhatsApp, entrar no grupo/canal, ouvir mensagens no Spotify, usar apps devocionais, contribuir para a Campanha Terrenos e conhecer a Torre de Oração. O Hopp não segue a identidade Marca Nova, é renderizado via JavaScript do Wix, parte dos links ainda aponta para o site Wix legado (ex.: `/templo`, `/grande-banquete` antigos) e seu painel é a única fonte da verdade desses destinos — dois lugares para atualizar, com risco de divergência. O site atual não expõe grupo/canal de WhatsApp, apps devocionais, Campanha Terrenos nem Torre de Oração.

## Solução

Criar a página de links como página estática do próprio repositório em `/links`, com layout mínimo próprio em Marca Nova (logo/emblema, bio curta igual à do Hopp e pilha de botões), sem nenhum link a partir das demais páginas do site — o acesso é isolado, somente pela URL divulgada externamente (bio das redes, QR Code na parede etc.). O inventário permanente da v1 traz apenas canais duradouros, nessa ordem: WhatsApp institucional (1:1) como CTA principal, grupo de WhatsApp, canal de WhatsApp, ícones de Instagram, YouTube e Spotify logo abaixo da bio (sem botões de rede social), seção "Vida devocional diária" (YouVersion, Lectio 365, Bíblia para Crianças), Campanha Terrenos (PIX `terreno@comunidadevitral.com.br`, sem formulário até confirmação) e Torre de Oração como card apenas informativo, sem botão/link. Após teste manual no GitHub Pages, a bio das redes passa a apontar para `/links` e o Hopp é aposentado. Sem medição de cliques na v1.

## Histórias de Usuário

1. Como visitante vindo da bio do Instagram, quero abrir `/links` e ver logo, bio curta e um primeiro botão de WhatsApp, para conversar sem fricção.
2. Como visitante, quero entrar no grupo de WhatsApp pelo botão "Fique por dentro e caminhe conosco", para acompanhar a vida da comunidade nos pequenos grupos.
3. Como visitante, quero seguir o canal de WhatsApp ("ative o sininho"), para receber avisos sem depender do grupo.
4. Como visitante, quero ver ícones de Instagram, YouTube e Spotify logo abaixo da bio, sem botões grandes de rede social na pilha, para seguir a comunidade sem poluir a ação operacional.
5. Como ouvinte, quero abrir o Spotify pelo ícone e cair já no show correto, para ouvir a última mensagem.
6. Como membro, quero baixar YouVersion, Lectio 365 e Bíblia para Crianças em uma seção "Vida devocional diária", para orar e ler a Bíblia no ritmo do dia.
7. Como doador, quero ver o PIX `terreno@comunidadevitral.com.br` da Campanha Terrenos na tela, para ofertar pelo terreno.
8. Como visitante, quero ler o card da Torre de Oração (Movimento Nacional de Oração da IPIB, coordenada pela Irmã Amélia) como informação, sem ser obrigado a clicar em coisa alguma.
9. Como mantenedor, quero que nenhuma página do site linke para o `/links`, para que a URL seja divulgada isoladamente (QR Code, bio) e a página operacional não se misture à navegação institucional.
10. Como mantenedor, quero editar qualquer link em um único lugar (o repositório), para não divergir entre Hopp e site.
11. Como mantenedor, quero que `/links` funcione igual no subpath do GitHub Pages e, amanhã, no domínio próprio, para trocar a bio uma única vez.
12. Como administrador das redes, quero aposentar o Hopp só depois de testar cada botão, para não deixar a bio apontando para links quebrados.

## Cenários

### Cenário: Primeiro botão é o WhatsApp institucional
- Given um visitante abre `/links` vindo da bio do Instagram
- When a página carrega no celular
- Then o primeiro botão é o WhatsApp institucional `wa.me/5517996195302` e a bio visível é "Somos uma comunidade cristã simples, missional e acolhedora"

### Cenário: Grupo e canal são botões distintos
- Given um visitante está em `/links`
- When ele toca em grupo
- Then abre o convite `chat.whatsapp.com/LKjOLvdJG2nCbeMpgcqyQp`
- And o canal é um botão separado para `whatsapp.com/channel/0029VaDcpgg9sBI4RrOepp1C` com texto "ative o sininho"

### Cenário: Conteúdo e devocionais na ordem combinada
- Given um visitante rola `/links` até o fim
- When ele passa pelas seções
- Then os ícones de Instagram, YouTube e Spotify aparecem logo abaixo da bio, antes da pilha de botões, e nenhum botão de rede social existe na pilha; a pilha segue WhatsApp 1:1, grupo, canal, Vida devocional diária, Campanha Terrenos, Torre de Oração
- And "Vida devocional diária" lista YouVersion, Lectio 365 e Bíblia para Crianças como cards expansíveis: o clique expande o texto original do Hopp e um botão "Quero baixar o app" leva ao destino

### Cenário: Campanha Terrenos mostra PIX sem formulário presumido
- Given um visitante está na seção Campanha Terrenos
- When ele lê o card
- Then o PIX visível é `terreno@comunidadevitral.com.br`
- And nenhum formulário Google é apresentado como destino enquanto não for confirmado

### Cenário: Torre de Oração é só texto
- Given um visitante chega ao último card
- When ele procura ação
- Then encontra apenas texto informativo sobre a Torre de Oração, sem nenhum botão ou link clicável

### Cenário: Sem eventos nem Facebook na v1
- Given um visitante inspeciona `/links` inteiro
- When ele procura inscrições ou Facebook
- Then não há formulário de evento (Mulheres/Homens, Café Vitral, Eklesia) nem botão de Facebook
- And o Facebook permanece apenas no rodapé institucional, fora do `/links`

### Cenário: Acesso isolado, sem links a partir do site
- Given um visitante está em qualquer página institucional
- When ele inspeciona menu, corpo e rodapé
- Then não existe nenhum link para `/links` em nenhuma dessas páginas
- And o acesso ocorre somente pela URL divulgada externamente (QR Code, bio das redes)

### Cenário: Funciona no subpath e no domínio próprio
- Given `/links` publicado no GitHub Pages sob `/comunidade-vitral-site/`
- When todos os caminhos internos e imagens são relativos
- Then a página renderiza, o emblema carrega e nenhum caminho absoluto quebra ao migrar para `comunidadevitral.com.br`

### Cenário: Verificação automatizada cobre a página nova
- Given o script de verificação do site é executado
- When ele percorre todas as páginas HTML
- Then `/links` passa nas mesmas checagens das demais (links internos, alt, balanceamento, og:image) sem exigir `aria-current` de menu que ela não tem

## Decisões de Implementação

- Endereço público `/links` (`links.html` na raiz), único caminho para a página operacional; bio das redes aponta para ele após o teste.
- Layout mínimo de linkbio em Marca Nova: sem header/footer completos, sem item no menu principal e sem link em nenhuma outra página; acesso isolado somente pela URL divulgada externamente.
- Identidade visual herdada do sistema de design: verde petróleo + sálvia, Montserrat, emblema `assets/logos/logo-vitral.png` e tira de 4 cores; nada de Poppins/branco-preto do Hopp.
- Inventário permanente e ordem fechados nas histórias acima; destinos externos reutilizam os do Hopp já validados (ícones de Spotify/YouTube/Instagram, YouVersion/Lectio/Kids em cards expansíveis com texto e botão próprio, grupo e canal de WhatsApp), com o WhatsApp institucional `wa.me/5517996195302` como CTA primário.
- Campanha Terrenos: PIX `terreno@comunidadevitral.com.br` visível; formulário Google só entra após confirmação (o do Hopp parece reutilizado de outro evento). PIX distinto do `financeiro@` institucional — não misturar.
- Torre de Oração: card informativo sem link/botão, com o texto do Hopp (Movimento Nacional de Oração da IPIB, Irmã Amélia).
- Eventos: nenhum formulário na v1. Um evento ativo ganha botão temporário em `/links` enquanto durar e sai ao encerrar, atualizando o repositório.
- Publicação e troca da bio: publicar em `homologacao`, testar cada botão no GitHub Pages, só então trocar Instagram/YouTube e aposentar o Hopp. Caminhos relativos para o endereço sobreviver à troca de domínio; canonical/OG atualizados na migração.
- Sem analytics/UTM na v1: medição fica para decisão futura; o teste manual é o portão de liberação.
- Glossário e ADR: termos "página de links (linkbio)" e "WhatsApp institucional (1:1)" registrados; decisão do domínio próprio registrada em ADR.

## Decisões de Teste

- Costura única e mais alta: a verificação existente do site sobre o HTML publicado (`scripts/verify.sh`), estendida para cobrir `/links` — comportamento externo observável (links que resolve, imagens com alt, HTML balanceado), não detalhes internos de CSS.
- Casos: página existe e é alcançável por `/links`; primeiro destino é o WhatsApp institucional; grupo e canal presentes e distintos; ícones sociais abaixo da bio e sem botões de rede social; ordem das seções conforme combinada; PIX de Terrenos visível e sem formulário presumido; Torre de Oração sem âncoras; ausência de formulários de evento e de Facebook; nenhuma outra página linkando para `links.html`; nenhum caminho absoluto de subpath; teste manual clique a clique no GitHub Pages antes da troca da bio.
- Prioridade: nenhuma suíte de testes automatizados de comportamento além do script de verificação; não inventar framework novo para uma página estática.

## Fora do Escopo

- Manutenção do Hopp após a troca da bio (aposentado; sem espelho permanente).
- Formulários de inscrição de eventos e sistema Eklesia na v1.
- Análise de cliques, UTM e qualquer painel de métricas.
- Facebook no `/links` e atalhos internos (Como Contribuir, Encontros & PGs, Grande Banquete) dentro da v1.
- Migração do domínio `comunidadevitral.com.br` e seus canonical/OG (ocorre quando o domínio estiver configurado, sem mudar `/links`).
- Reativar cards históricos desativados do Hopp (Pesquisa, Palavra do Pastor Mário, Encontro de Casais etc.).

## Notas

- Decisões consolidadas de sessão de grilling nesta sessão: ver `CONTEXT.md` (glossário) e `docs/adr/0001-links-page-on-site.md`.
- Levantamento do Hopp: 24 cards (10 ativos) extraídos do JSON embutido em 2026; os destinos reutilizados são os então ativos. Convite de grupo, canal e PIX de Terrenos devem ser revalidados pelo mantenedor antes da troca da bio, pois são controlados fora do repo.
- Implementação (v1) concluída com acesso isolado, sem links a partir do site; troca da bio e aposentadoria do Hopp dependem de teste manual no GitHub Pages.
