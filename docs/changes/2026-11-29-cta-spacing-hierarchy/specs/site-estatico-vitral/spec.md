## MODIFIED Requirements

### Requirement: Gramática de chamada para ação

Cada bloco de convite DEVE (MUST) apresentar no máximo um botão primário, sem pares de botões lado a lado apontando para o mesmo destino. O mesmo rótulo de ação DEVE (MUST) levar sempre ao mesmo destino em todas as páginas do site. Os blocos de convite final DEVEM (MUST) ter espaçamento mínimo entre a tira de 4 cores e os botões (não colados), com os botões centralizados e hierarquia consistente de 1 primário + 1 secundário outline.

#### Scenario: Ler um bloco de convite
- **WHEN** o usuário examina o bloco de convite final de qualquer página
- **THEN** existe um único botão primário, nenhum par de botões com destino idêntico, e a tira de 4 cores não encosta no texto nem nos botões

#### Scenario: Comparar o mesmo rótulo entre páginas
- **WHEN** o mesmo rótulo de botão aparece em páginas diferentes
- **THEN** ele leva ao mesmo destino em todas elas