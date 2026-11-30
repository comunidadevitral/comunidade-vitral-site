# 02: Atualizar links de mapa (Google Maps) e remover Waze

**What to build:** O visitante clica em "Traçar rota no Google Maps" (Home e Contato) ou "Abrir no Google Maps" e é levado ao endereço correto no Google Maps. O botão "Abrir no Waze" não existe mais na página Contato.

**Blocked by:** 01

**Status:** ready-for-agent

- [ ] O link do hero-meta da Home aponta para Google Maps com query contendo "Rua Armando Cazari 397 São José do Rio Preto"
- [ ] O botão "Traçar rota no Google Maps" da seção de convite da Home aponta para o novo endereço
- [ ] O botão "Abrir no Google Maps" da página Contato aponta para o novo endereço
- [ ] O botão "Abrir no Waze" foi removido da página Contato
- [ ] Todos os links externos mantêm `target="_blank"` e `rel="noopener"`