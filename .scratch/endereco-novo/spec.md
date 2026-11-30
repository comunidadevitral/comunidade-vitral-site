# Especificação: Mudança de Endereço — Comunidade Vitral

## Problema

O site da Comunidade Vitral (10 páginas HTML + 404) divulga o endereço antigo (Avenida Sebastião Tavares da Silva, 1191) em rodapés, bloco "Onde nos encontrar", JSON-LD, e links de navegação para Google Maps/Waze. O novo endereço é **Rua Armando Cazari, nº 397, Quadra 9, Lote 7, Bairro Residencial e Empresarial Áscolo Martin, CEP 15063-176, São José do Rio Preto (SP)**. A mudança torna a menção "Região Leste" falsa e exige atualização dos links de mapa, remoção do botão Waze (sem ficha cadastrada) e preparação de checklist para o Google Perfil da Empresa (externo).

## Solução

Atualizar o endereço em todas as fontes da verdade com a nova localização, ajustar links de mapa para o novo endereço, remover referência "Região Leste" onde for inconsistente e preparar checklist para o Google Maps externo. Manter JSON-LD estruturado apenas com rua + número + bairro + cidade + CEP (sem quadra/lote).

## Histórias de Usuário

1. Como visitante do site, quero ver o novo endereço Rua Armando Cazari, 397 no rodapé de todas as páginas, para saber onde a comunidade se encontra.
2. Como visitante, quero clicar em "Traçar rota no Google Maps" e ser levado ao endereço correto (Rua Armando Cazari, 397, São José do Rio Preto - SP - CEP 15063-176).
3. Como visitante da página Contato, quero que o botão "Abrir no Waze" seja removido, pois não há ficha cadastrada da Vitral no Waze e o link com endereço antigo seria impreciso.
4. Como novo visitante, quero que a menção "Região Leste" seja substituída por uma menção neutra ("São José do Rio Preto"), para que a informação permaneça verdadeira após a mudança.
5. Como administrador do site, quero que o JSON-LD do Church no index.html mantenha a estrutura streetAddress + addressLocality + addressRegion + postalCode, apenas com o novo endereço, para que o Google leia corretamente a ficha local.
6. Como responsável pelo site, quero um checklist rápido para atualizar o Google Meu Negócio/Perfil da Empresa com o novo endereço, CEP e pin no mapa.

## Cenários (Gherkin)

### Cenário: Endereço atualizado no rodapé do Contato
- Given a user accesses contato.html
- When the page loads the "Onde nos encontrar" section
- Then the address displayed is "Rua Armando Cazari, 397 — Residencial e Empresarial Áscolo Martin, São José do Rio Preto - SP — CEP 15063-176" (old Avenida Sebastião Tavares removed)

### Cenário: Link Google Maps aponta para novo endereço no index
- Given a user clicks "Av. Sebastião Tavares, 1191 — ver no mapa" no hero-meta do index.html
- When the link opens in a new tab
- Then the Google Maps search URL contains "Rua+Armando+Cazari+397+São+José+do+Rio+Preto+SP" (não mais Avenida)

### Cenário: JSON-LD Church no index.html atualizado
- Given the JSON-LD block in index.html is parsed
- Then streetAddress = "Rua Armando Cazari, 397", addressLocality = "São José do Rio Preto", addressRegion = "SP", postalCode = "15063-176"

### Cenário: Menção "Região Leste" removida/ajustada
- Given a user reads index.html, quem-somos.html, encontros-e-pgs.html, homepage.md
- When the text "Região Leste" aparece sem qualificação
- Then it is replaced by "São José do Rio Preto" (ou fórmula equivalente verdadeira)

### Cenário: Botão Waze removido do Contato
- Given a user accesses contato.html
- When the hero-cta section loads
- Then only o botão "Abrir no Google Maps" está presente; o botão "Abrir no Waze" não está no DOM

## Decisões de Implementação

- **Endereço canônico**: Rua Armando Cazari, 397 — Residencial e Empresarial Áscolo Martin, São José do Rio Preto - SP — CEP 15063-176 (sem "Quadra 9, Lote 7" no texto visível).
- **Formato visível**: Curto (rua + número + bairro + cidade/UF + CEP) — mesmo formato usado nos links Maps e no JSON-LD.
- **JSON-LD**: Manter streetAddress, addressLocality, addressRegion, postalCode. Não adicionar addressLine2 com quadra/lote.
- **Links Maps/Waze**: Atualizar URL do Google Maps para query codificada do novo endereço. Remover botão Waze do contato.html.
- **Região Leste**: Substituir por "São José do Rio Preto" (neutro, verdadeiro).
- **Google Perfil da Empresa**: Checklist externo (não é código).

## Decisões de Teste

- Testes de renderização: verificar que o texto "Rua Armando Cazari, 397" aparece em todas as páginas (index, quem-somos, no-que-cremos, jornada, grande-banquete, criancas-e-familia, causas-e-cidade, contato, como-contribuir, 404).
- Testes de links: abrir links de Google Maps e confirmar query contém "Armando Cazari" e não "Sebastião Tavares".
- Testes de ausência: confirmar que botão Waze não está em contato.html.
- Testes de JSON-LD: validar que o bloco script type=application/ld+json no index.html tem os campos corretos.

## Fora do Escopo

- Atualização da ficha do Google Meu Negócio (Perfil da Empresa) — externo ao repositório.
- Mudança de domínio ou estrutura de URLs do GitHub Pages.
- Adição de iframe de mapa incorporado.
- Quadra 9 e Lote 7 no texto visível (fica a cargo se necessário para GPS exato).