# Malu — Assistente Virtual Ficticiodonto

> Protótipo de uma assistente virtual cooperativa de saúde bucal. Recebe o beneficiário, resolve dúvidas via FAQ ou base de conhecimento e direciona para o setor correto (Comercial, Financeiro ou SAC) quando precisa de atendimento humano.

## Stack

- **Ruby 3.4.4 · Rails 8.1 · PostgreSQL**
- Hotwire (Turbo + Stimulus)
- Devise-passwordless (login admin via magic link)
- Pundit (autorização)
- Chartkick + Groupdate (dashboard)
- IA: **OpenRouter API** (default `openai/gpt-4o-mini`) com fallback offline por keywords
- Deploy: **Fly.io**

## Estrutura

```
app/
├── controllers/
│   ├── admin/         # painel do gestor (dashboard, CRUDs)
│   └── public/        # chat, faq, landing
├── domains/
│   └── atendimento/malu/  # IA da Malu (cliente OR + fallback)
├── services/
│   └── open_router/   # cliente HTTP OpenRouter
├── policies/          # Pundit
└── views/
    ├── admin/
    └── public/
```

## Rodar local

Pré-requisitos: Ruby 3.4.4, Node 20.x, PostgreSQL.

```bash
bin/setup            # instala gems, cria DB, roda migrations e popula seeds
bin/rails db:seed    # apenas re-popular seeds
bin/dev              # sobe servidor em http://localhost:3000
```

URLs:
- 🏠 **Site público:** http://localhost:3000
- 💬 **Chat com a Malu:** http://localhost:3000/chat
- ❓ **FAQ:** http://localhost:3000/faqs
- 📊 **Painel admin:** http://localhost:3000/admin
- ✉️ **Letter opener (emails dev):** http://localhost:3000/letter_opener

Login admin (seed): `admin@ficticiodonto.coop.br` — em dev, o link mágico aparece no `/letter_opener`.

## Variáveis de ambiente

Copie `.env.example` para `.env` e preencha. Sem `OPENROUTER_API_KEY`, a Malu funciona com fallback de keywords (perfeito pra demo).

```bash
cp .env.example .env
# edite e preencha OPENROUTER_API_KEY se quiser IA real
```

## Deploy no Fly.io

```bash
# 1. Instale o flyctl: https://fly.io/docs/hands-on/install-flyctl/
fly auth login

# 2. Crie o app e o Postgres
fly apps create malu
fly postgres create --name malu-db --region gru
fly postgres attach malu-db --app malu

# 3. Crie o volume pra storage
fly volumes create malu_storage --region gru --size 1 --app malu

# 4. Configure os secrets
fly secrets set --app malu \
  RAILS_MASTER_KEY="$(cat config/master.key)" \
  OPENROUTER_API_KEY="sua-chave-aqui" \
  SMTP_USERNAME="resend" \
  SMTP_PASSWORD="seu-token-resend"

# 5. Deploy
fly deploy

# 6. Popular seeds em produção
fly ssh console --app malu -C "bin/rails db:seed"
```

A app fica disponível em `https://malu.fly.dev`.

## IA — OpenRouter

A Malu usa a API do OpenRouter (gateway pra LLMs) com prompt estruturado que retorna JSON com:

- `intent`: `faq | base_conhecimento | financeiro | comercial | sac | confirmacao | despedida | indefinido`
- `reply`: texto da resposta
- `redirect_to`: setor pra encaminhar (ou null)
- `ask_resolution`: se deve perguntar "sua dúvida foi resolvida?"

A base (FAQ + artigos + setores) é injetada no prompt do system, então a IA responde com os dados do banco e direciona corretamente.

**Sem chave configurada**, o fallback (`app/domains/atendimento/malu/fallback.rb`) faz matching de keywords contra a base e mantém o fluxo funcional.

## Padrões de código

- Estrutura `app/domains/<area>/<subarea>/` para lógica de negócio
- `app/services/<sistema>/` para clientes HTTP externos
- Pundit em todos os controllers admin (`verify_authorized` + `verify_policy_scoped`)
- RSpec + FactoryBot pra testes
- Rubocop omakase + standard + brakeman + bundler-audit

## Verificação

```bash
bin/rubocop          # estilo
bin/brakeman         # security scan
bin/bundler-audit    # CVEs nas gems
bundle exec rspec    # testes
```

---

🦷 **Esta é uma demonstração.** Empresa, dados, valores, telefones e endereços são fictícios. Construído como exercício prático de assistente virtual cooperativa.
