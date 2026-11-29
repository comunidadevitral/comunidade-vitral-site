#!/usr/bin/env bash
# Instala o hook pre-push local (nao versionado) que roda scripts/verify.sh.
set -u
cd "$(dirname "$0")/.." || exit 1

HOOK=".git/hooks/pre-push"
if [ ! -d ".git" ]; then
  echo "Nao e um repositorio git." >&2
  exit 1
fi

cat > "$HOOK" <<'EOF'
#!/usr/bin/env bash
# Gate local: bloqueia push se a verificacao falhar.
if ! ./scripts/verify.sh; then
  echo "Push bloqueado: rode ./scripts/verify.sh e corrija os apontamentos." >&2
  exit 1
fi
EOF
chmod +x "$HOOK"
echo "Hook pre-push instalado em $HOOK"