# 1. Página de links hospedada no próprio site

Status: aceito

## Contexto

A Comunidade Vitral mantinha uma página link-in-bio externa no Hopp by Wix
(`hopp.bio/comunidade-vitral`) com foco operacional (WhatsApp, Spotify,
inscrições de eventos, campanhas). O Hopp renderiza via JavaScript do Wix,
usa fonte Poppins e não segue a identidade Marca Nova; parte dos links ainda
apontava para o site Wix legado (`comunidadevitral.com.br/templo`,
`/grande-banquete`).

## Decisão

Criar a página de links como página estática do próprio repo, em `/links`
(`links.html`), com layout mínimo próprio em Marca Nova (sem header/footer
completos), fora do menu principal e sem nenhum link a partir das demais
páginas: o acesso é isolado, somente pela URL divulgada externamente
(bio das redes, QR Code na parede etc.).
O inventário permanente da v1 traz apenas canais duradouros: WhatsApp 1:1
institucional como CTA principal, grupo de WhatsApp, canal de WhatsApp,
Spotify, Instagram, YouTube, apps devocionais (YouVersion, Lectio 365, Bíblia
para Crianças), Campanha Terrenos (PIX `terreno@`) e Torre de Oração como card
informativo sem link. Formulários de eventos ficam fora do inventário
permanente e só entram enquanto um evento estiver ativo. O Hopp será
aposentado e a bio das redes passará a apontar para `/links` somente após
teste manual da funcionalidade no ambiente de homologação (GitHub Pages),
com caminhos relativos para funcionar hoje no subpath e amanhã no domínio
próprio. Sem medição de cliques na v1.

## Consequências

- Uma única fonte da verdade no repo e identidade visual consistente; sem
  dependência do painel Wix/Hopp para editar links.
- Editar um link de evento passa a exigir commit na branch `homologacao`
  (antes era edição no painel do Hopp, sem deploy).
- Sem analytics de clique até decisão futura; a perda do painel do Hopp é
  aceita conscientemente.
- O link público do grupo de WhatsApp fica exposto na página; quem administra
  o grupo pode rotacionar o convite no WhatsApp quando necessário.
- Como nenhuma página do site aponta para `/links`, quem já está no site
  institucional não descobre a página operacional navegando — a divulgação
  é deliberadamente externa (URL isolada, QR Code).
