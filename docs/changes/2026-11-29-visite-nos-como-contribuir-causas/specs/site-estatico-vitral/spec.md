## ADDED Requirements

### Requirement: Página Como Contribuir

O site DEVE (MUST) publicar a página `como-contribuir.html` (10ª página de conteúdo) descrevendo a contribuição financeira como expressão de gratidão e adoração, com tom acolhedor e sem constrangimento. A página DEVE (MUST) apresentar os princípios (contribuir com alegria e gratidão, de acordo com a condição financeira, com regularidade e por compromisso com a comunidade), as formas de contribuir (urna nas reuniões, PIX `financeiro@comunidadevitral.com.br`, Banco Itaú Ag 8299 C/C 24420-5) e os dados institucionais (CNPJ 49.075.286/0001-63). A página NÃO DEVE (MUST NOT) incluir fluxo de pagamento por cartão/gateway externo (ASAAS) — o site permanece estático. O conteúdo DEVE (MUST) seguir a fonte da verdade `docs/conteudo/novo/como_contribuir.md`, sem emojis.

#### Scenario: Entender como contribuir
- **WHEN** o usuário acessa `como-contribuir.html`
- **THEN** encontra os princípios de contribuição, as formas (urna, PIX, banco) e os dados institucionais, em tom acolhedor

#### Scenario: Localizar a página no menu
- **WHEN** o usuário navega pelo menu em qualquer página
- **THEN** encontra o item "Como Contribuir" após "Causas & Cidade"

## MODIFIED Requirements

### Requirement: Estrutura de 10 páginas com conteúdo preservado

O site DEVE (MUST) publicar 10 páginas + 404: HOME (`index.html`), Quem Somos (`quem-somos.html`), No Que Cremos (`no-que-cremos.html`), A Jornada & Trilha de Novos (`jornada.html`), O Grande Banquete (`grande-banquete.html`), Encontros & PGs (`encontros-e-pgs.html`), Crianças & Família (`criancas-e-familia.html`), Causas & Cidade (`causas-e-cidade.html`), Como Contribuir (`como-contribuir.html`) e Visite-nos (`contato.html`). O conteúdo de cada página DEVE (MUST) seguir a fonte da verdade em `docs/conteudo/novo/*.md` (a Home em `docs/conteudo/homepage.md`). Os dados institucionais DEVEM (MUST) estar corretos e visíveis no rodapé e na página de contato: telefone 17 99619-5302, e-mail contato@comunidadevitral.com.br, endereço "Avenida Sebastião Tavares da Silva, 1191 - Jardim Vista Alegre, São José do Rio Preto - SP - CEP 15061-660", CNPJ 49.075.286/0001-63, PIX financeiro@comunidadevitral.com.br e banco Itaú Ag 8299.

#### Scenario: Visualizar dados de contato na HOME
- **WHEN** o usuário acessa a página inicial
- **THEN** o telefone, e-mail e endereço da igreja são exibidos no rodapé

#### Scenario: Visualizar dados de contribuição na página de contato
- **WHEN** o usuário acessa a página "Visite-nos"
- **THEN** os canais de contato, o endereço e os horários dos Encontros (domingos às 10h, café de acolhida 30 minutos antes) são exibidos

#### Scenario: Acessar a página Como Contribuir
- **WHEN** o usuário acessa `como-contribuir.html`
- **THEN** a página é exibida no sistema visual Marca Nova, com conteúdo conforme `docs/conteudo/novo/como_contribuir.md`

### Requirement: Navegação entre as páginas

O site DEVE (MUST) exibir um cabeçalho fixo com o logotipo e o menu de navegação com as 10 páginas: Home, Quem Somos, No Que Cremos, Jornada, Grande Banquete, Encontros & PGs, Crianças & Família, Causas & Cidade, Como Contribuir e Visite-nos. Todos os links internos DEVEM (MUST) usar caminhos relativos para funcionar no subpath do GitHub Pages. Em telas estreitas (breakpoint do drawer em 1100px), o menu DEVE (MUST) abrir como drawer em tela cheia com os links empilhados, alvos de toque de no mínimo 48px de altura, fechamento por tecla Esc, clique fora ou seleção de link, trava da rolagem do fundo enquanto aberto e devolução do foco ao botão Menu ao fechar; o botão toggle DEVE (MUST) manter `aria-expanded` e `aria-controls`.

#### Scenario: Navegar do menu principal
- **WHEN** o usuário clica em "Quem Somos" no menu
- **THEN** a página `quem-somos.html` é aberta

#### Scenario: Abrir o menu no mobile
- **WHEN** o usuário toca no botão de menu em um dispositivo móvel
- **THEN** o drawer é exibido em tela cheia com todos os itens acessíveis e alvos de toque de no mínimo 48px

#### Scenario: Localizar o item do Grande Banquete no menu
- **WHEN** o usuário visualiza o menu em qualquer página
- **THEN** o item "Grande Banquete" aparece imediatamente após "Jornada"

#### Scenario: Localizar o item Como Contribuir no menu
- **WHEN** o usuário visualiza o menu em qualquer página
- **THEN** o item "Como Contribuir" aparece após "Causas & Cidade" e antes de "Visite-nos"

#### Scenario: Fechar o drawer pelo teclado
- **WHEN** o drawer está aberto e o usuário pressiona Esc
- **THEN** o drawer fecha, a rolagem do fundo é restaurada e o foco retorna ao botão Menu

### Requirement: SEO e metadados por página

Cada página DEVE (MUST) ter `<title>`, `<meta name="description">`, URL canônica, Open Graph (og:title, og:description, og:image, og:type, og:url), `twitter:card` e o idioma `lang="pt-BR"`. O site DEVE (MUST) incluir `sitemap.xml` (com as 9 URLs de conteúdo), `robots.txt`, `favicon.svg`, `assets/og-image.png` (1200x630) e, na HOME, o schema.org JSON-LD `Church` com `address`, `telephone` e `email`.

#### Scenario: Inspecionar metadados da HOME
- **WHEN** o usuário inspeciona o `<head>` da página inicial
- **THEN** ele encontra title, description, canônica, Open Graph, `twitter:card` e o JSON-LD `Church` com os dados de contato

#### Scenario: Consultar o sitemap
- **WHEN** um crawler acessa `/sitemap.xml`
- **THEN** as 9 URLs canônicas de conteúdo do site são listadas

### Requirement: Causas & Cidade como postura de serviço

A página `causas-e-cidade.html` DEVE (MUST) comunicar o modo de servir da Vitral (diaconia, parcerias, transparência e governança) em vez de listar ações sociais em andamento. A página NÃO DEVE (MUST NOT) afirmar que existem causas/projetos ativos no momento, nem inventar números, projetos ou depoimentos. A fonte da verdade `docs/conteudo/novo/cidade.md` DEVE (MUST) refletir essa postura.

#### Scenario: Ler a página Causas & Cidade
- **WHEN** o usuário acessa `causas-e-cidade.html`
- **THEN** entende a postura da Vitral de servir a cidade (diaconia, parcerias, transparência), sem prometer causas em andamento