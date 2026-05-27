#!/bin/bash
# Sincronizar fork Olga com upstream Nous Hermes
# Uso: ./scripts/sync-upstream.sh

set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

echo "🔄 Sincronizando hermes-olga com upstream NousResearch/hermes-agent..."

# 1. Fetch upstream
echo "📥 Fetching upstream..."
git fetch upstream main 2>&1 | head -10

# 2. Check current branch
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "olga/customization" ]; then
  echo "⚠️  Você está em '$CURRENT_BRANCH', não em 'olga/customization'"
  echo "    Switching..."
  git checkout olga/customization
fi

# 3. Merge upstream
echo "🔗 Merging upstream/main into olga/customization..."
if git merge upstream/main --no-edit; then
  echo "✅ Merge sucesso"
else
  echo "⚠️  Conflitos detectados. Resolva manualmente:"
  echo "   - Edite os arquivos com <<<<<<<<<"
  echo "   - git add ."
  echo "   - git commit -m 'chore: sync with upstream hermes-agent'"
  exit 1
fi

# 4. Push para origin
echo "📤 Pushing para origin..."
git push origin olga/customization

# 5. Summary
echo ""
echo "✅ Sincronização completa!"
echo ""
echo "📊 Commits novos:"
git log --oneline upstream/main..main | head -5

echo ""
echo "🎯 Próximos passos:"
echo "  1. Teste: pytest tests/"
echo "  2. Se tudo OK, faça PR: gh pr create --base main"
echo "  3. Após merge, sincronize o branch local"
