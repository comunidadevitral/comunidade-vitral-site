# 03: Atualizar JSON-LD Church no index.html

**What to build:** O bloco JSON-LD `Church` no index.html contém o novo endereço estruturado (streetAddress, addressLocality, addressRegion, postalCode), permitindo que o Google leia corretamente a ficha local.

**Blocked by:** 01

**Status:** ready-for-agent

- [ ] O JSON-LD no index.html tem streetAddress = "Rua Armando Cazari, 397"
- [ ] addressLocality = "São José do Rio Preto"
- [ ] addressRegion = "SP"
- [ ] postalCode = "15063-176"
- [ ] Nenhum campo addressLine2 com quadra/lote foi adicionado
- [ ] O JSON-LD permanece válido (parseável como JSON)