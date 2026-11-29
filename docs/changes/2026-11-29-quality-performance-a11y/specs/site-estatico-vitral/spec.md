## ADDED Requirements

### Requirement: Verificação de qualidade

O site DEVE (MUST) incluir um script `scripts/verify.sh` que verifique links internos quebrados, presença de `aria-current`, `og:image`, `alt` em imagens e balanceamento de HTML, sem exigir build step.

#### Scenario: Rodar verificação
- **WHEN** o mantenedor executa `scripts/verify.sh`
- **THEN** o script reporta apontamentos de consistência do site

## MODIFIED Requirements

### Requirement: Performance de mídia

O site DEVE (MUST) servir fotografias no formato WebP mantendo as dimensões originais dos arquivos mestre preservados no repositório. As imagens abaixo da primeira dobra DEVEM (MUST) usar `loading="lazy"`; as imagens de conteúdo DEVEM (MUST) declarar `width` e `height` explícitos para evitar deslocamento de layout (CLS). O conjunto de imagens convertidas DEVE (MUST) somar menos de 2 MB.

#### Scenario: Carregar uma página por conexão móvel
- **WHEN** um visitante abre qualquer página em rede 3G/4G
- **THEN** as imagens são servidas em WebP, carregam sob demanda conforme a rolagem e a página não apresenta salto de layout durante o carregamento