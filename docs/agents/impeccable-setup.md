# Instalação do Impeccable (setup documentado)

O Impeccable (https://github.com/pbakaus/impeccable) foi usado para avaliação local do site. A instalação **não é versionada**: as skills são copiadas por harness (`.claude/`, `.agents/`, `.pi/`, `.codex/`) e não fazem parte do repositório.

## Para usar no projeto

```bash
npx -y -p github:pbakaus/impeccable impeccable install --yes --providers claude,codex,pi
```

Depois, no agente de chat (Claude Code, Codex, Pi), rode `/impeccable init` uma vez por sessão para carregar o contexto (cria/atualiza `PRODUCT.md`).

## Comandos úteis (via binário local ou npx)

- `npx -y impeccable detect <arquivo-ou-url>` — varre anti-padrões de UI (contraste, slop, layout) em arquivos HTML ou URLs (exige Chrome para URL).
- `npx -y impeccable detect --viewport 390x844 <url>` — varredura mobile.
- `npx -y impeccable context` — carrega contexto do projeto.

O `PRODUCT.md` e o `DESIGN.md` são os artefatos versionados; runtime do Impeccable (`.impeccable/`, screenshots, relatórios) permanece local.
