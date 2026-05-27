# 📚 Documentação Técnica — Fork Olga do Hermes

Este é o fork customizado do **Hermes Agent** para o agente **Octa** de sinistros da **88i Seguradora Digital**.

## 🚀 Início Rápido

### 1. Clone e Setup

```bash
cd ~/Projects/hermes-olga

# Ative o venv
source .venv/bin/activate

# Configure a skill Olga
hermes skills load olga-88i-sinistro-agent

# Rodeo agente
hermes run --skill olga-88i-sinistro-agent
```

### 2. Configure Variáveis de Ambiente

```bash
# Copie .env.example para .env
cp .env.example .env

# Edite com suas credenciais
ANTHROPIC_API_KEY=sk-ant-xxx
INNGEST_API_KEY=evt-xxx
LANGFUSE_PUBLIC_KEY=pk-xxx
SUPABASE_URL=https://xxx.supabase.co
SUPABASE_ANON_KEY=eyJxxx
```

### 3. Use o Profile Olga

```bash
hermes --profile olga
# ou
export HERMES_PROFILE=olga
hermes run "Analisar sinistro #12345"
```

## 📂 Estrutura do Fork

```
hermes-olga/
├── .hermes/
│   ├── skills/
│   │   └── olga/
│   │       └── 88i-sinistro-agent/
│   │           ├── SKILL.md              ← Definição da skill
│   │           ├── config/
│   │           │   ├── baml/             ← Schemas BAML
│   │           │   ├── agents/           ← Configs de workflow
│   │           │   └── prompts/          ← Exemplos few-shot
│   │           ├── scripts/              ← Implementações Python
│   │           ├── templates/            ← JSONs de templates
│   │           └── tests/                ← Testes da skill
│   │
│   ├── plugins/olga/                     ← Plugins customizados
│   │   ├── inngest-event-handler/
│   │   ├── langfuse-tracer/
│   │   └── prometheus-metrics/
│   │
│   └── config/
│       └── olga.yaml                     ← Config do profile Olga
│
├── docs/
│   ├── FORK_README.md                    ← Este arquivo
│   ├── CUSTOMIZATION_GUIDE.md
│   ├── 88i-SINISTRO-INTEGRATION.md
│   └── UPSTREAM_SYNC.md
│
├── scripts/
│   ├── sync-upstream.sh                  ← Sincronizar com Nous
│   ├── setup-olga-env.sh                 ← Setup inicial
│   └── deploy-olga.sh                    ← Deploy para produção
│
└── .github/
    └── workflows/
        └── olga-tests.yml                ← CI/CD customizado
```

## 🔄 Sincronizar com Upstream

Hermes (upstream Nous) é atualizado frequentemente. Para trazer mudanças:

```bash
# Fetch das mudanças upstream
git fetch upstream main

# Merge na sua branch de customização
git checkout olga/customization
git merge upstream/main

# Se houver conflitos, resolva e commit
git add .
git commit -m "chore: sync with upstream hermes-agent"
git push origin olga/customization
```

Para manter sincronizado **sem** divergências grandes, faça isso mensalmente.

## 🛠 Desenvolvimento Local

### Estrutura de Branches

```
main                    ← Espelho do upstream/main (NÃO edite diretamente)
olga/customization      ← Sua branch de trabalho (edite aqui)
olga/experimental       ← Features experimentais
olga/hotfix/*           ← Hotfixes urgentes
```

### Workflow de Commits

```bash
# 1. Crie uma sub-branch para sua feature
git checkout olga/customization
git checkout -b olga/feature/meu-recurso

# 2. Desenvolva
# ... edite arquivos ...

# 3. Commit com mensagem clara
git commit -m "feat(olga): add fraud detection rules for DITA claims"

# 4. Push para origin
git push origin olga/feature/meu-recurso

# 5. Abra PR para revisar
gh pr create --base olga/customization --head olga/feature/meu-recurso
```

### Testes Antes de Comitar

```bash
# Unit tests
pytest .hermes/skills/olga/88i-sinistro-agent/tests/

# Integration tests
pytest tests/integration/olga/

# SLA validation
pytest .hermes/skills/olga/88i-sinistro-agent/tests/test_sla.py -v

# Cobertura
pytest --cov=.hermes/skills/olga/ --cov-report=html
open htmlcov/index.html
```

## 📊 Monitoramento em Produção

### Prometheus

```bash
# Local
http://localhost:9090/graph?query=octa_claims_processed_total

# Grafana dashboard
http://localhost:3000/d/octa
```

### Langfuse

```bash
# Dashboard
https://langfuse.com/projects/octa-88i
```

### Logs

```bash
# Seguir logs em tempo real
hermes logs --follow

# Filtrar por nível
hermes logs --level ERROR

# Filtrar por módulo
hermes logs --filter "olga"
```

## 🔐 Segurança

### Práticas

- ✅ **Nunca commit credenciais** — Use `.env` local (in `.gitignore`)
- ✅ **Revise PRs** — Código entra via review, não via push direto
- ✅ **Teste segurança** — Execute `scripts/pre_launch_security.sh`
- ✅ **Rotate keys** — A cada 60 dias via Railway/Render
- ✅ **Audit log tudo** — Decisões de fraude, roteamentos, etc.

### Checklist de Segurança

```bash
# Antes de commitar
./scripts/pre_launch_security.sh

# Antes de deploy
hermes tools validate --security
```

## 🚀 Deploy

### Staging (Automated)

```bash
# Push para branch staging (se configurado)
git push origin main

# Render dispara webhook → Deploy automático
# Acessa em: https://staging-octa.herokuapp.com
```

### Produção

```bash
# 1. Create release tag
git tag -a v1.0.0 -m "Release 1.0.0"
git push origin v1.0.0

# 2. Render dispara deploy
# 3. Monitora em: https://dashboard.render.com
```

Veja `docs/DEPLOYMENT.md` para instruções detalhadas.

## 🤝 Contribuindo

1. **Faça fork** do `olga/customization`
2. **Crie feature branch** (`olga/feature/xxx`)
3. **Escreva testes** (90%+ coverage)
4. **Abra PR** contra `olga/customization`
5. **Passe code review** (2+ approvals)
6. **Merge** e deploy automático

## 📚 Documentação Completa

- **[SKILL.md](.hermes/skills/olga/88i-sinistro-agent/SKILL.md)** — Definição da skill
- **[CUSTOMIZATION_GUIDE.md](docs/CUSTOMIZATION_GUIDE.md)** — Como customizar
- **[88i-SINISTRO-INTEGRATION.md](docs/88i-SINISTRO-INTEGRATION.md)** — Integração com 88i
- **[UPSTREAM_SYNC.md](docs/UPSTREAM_SYNC.md)** — Sincronizar com Nous
- **[DEPLOYMENT.md](docs/DEPLOYMENT.md)** — Deploy procedures

## ❓ FAQ

### Como mudo a config?

Edite `~/.hermes/config/olga.yaml` ou use CLI:

```bash
hermes config set --key performance.extract_latency_ms --value 120
```

### Como vejo logs?

```bash
hermes logs --follow --filter "olga"
```

### Como debugo?

```bash
hermes run --skill olga-88i-sinistro-agent --debug
```

### Como sincronizo com upstream?

```bash
./scripts/sync-upstream.sh
```

## 🆘 Suporte

- **Slack:** #octa-engineering
- **Email:** octa-dev@olga-ai.com
- **Docs:** https://docs.olga-ai.com/octa

---

**Versão:** 1.0.0
**Last Updated:** 27 mai 2026
**Status:** 🟢 Production-Ready
