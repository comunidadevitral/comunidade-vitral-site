## MODIFIED Requirements

### Requirement: Paleta Marca Nova aplicada a todo o site

O site DEVE (MUST) usar a paleta Marca Nova como padrão em todas as páginas (HOME, subpáginas e 404): verde petróleo `#005f6b`, verde petróleo profundo `#00434d`, verde acinzentado `#94a69a`, cinza-sálvia claro `#e9ede9`, quase-preto `#1f2421`, cinza secundário `#5b6b63` e borda `#d7ded9`. A tipografia DEVE (MUST) ser **Montserrat** para títulos e corpo. O site DEVE (MUST) manter hierarquia tipográfica clara, densidade de seções equilibrada, cards alinhados e imagens com tratamento coeso, com qualidade equivalente em mobile-first e desktop.

#### Scenario: Verificar a paleta nos tokens
- **WHEN** o usuário inspeciona `css/tokens.css`
- **THEN** encontra as variáveis da paleta Marca Nova (petróleo, sálvia, cinzas) e Montserrat como fonte padrão

#### Scenario: Acessar uma página
- **WHEN** o usuário abre qualquer página do site
- **THEN** ela usa a paleta Marca Nova e tipografia Montserrat com hierarquia e densidade refinadas