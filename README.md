# 🧠 JET Skills
> Coleção de skills para Claude — guias, frameworks e automações usados internamente pela [JET Digital](https://wearejet.digital).

Skills são instruções estruturadas que ensinam o Claude a executar processos complexos de forma consistente: fazer as perguntas certas, seguir o fluxo certo, gerar os outputs certos.

---

## 📦 Skills disponíveis

| Skill | Descrição | Status |
|-------|-----------|--------|
| [`agent-architect`](./agent-architect/) | Guia completo para planejar e arquitetar agentes de IA — percorre as 9 camadas do Roteiro de IA Agêntica 2026, recomenda ferramentas com estimativas de custo e gera Checklist + README técnico | ✅ Disponível |

---

## 🚀 Como instalar uma skill

### Opção 1 — Via arquivo `.skill` (recomendado)

1. Faça o download do arquivo `.skill` da skill desejada
2. No Claude.ai, vá em **Settings → Claude's skills**
3. Clique em **Install skill** e selecione o arquivo `.skill`

### Opção 2 — Manual

1. Clone este repositório

```bash
git clone https://github.com/jertczxk/jet-skills.git
```

2. Copie a pasta da skill desejada para o diretório de skills do seu ambiente Claude

---

## 🗂️ Estrutura do repositório

Cada skill segue a estrutura padrão:

```
nome-da-skill/
├── SKILL.md                  # Arquivo principal — instruções e fluxo
├── references/               # Documentação de apoio (lida sob demanda)
│   └── *.md
└── assets/                   # Templates e arquivos de output
    └── *.md
```

---

## 🛠️ Skills em desenvolvimento

- `client-briefing` — Condutor de briefing para novos projetos de clientes
- `social-content` — Planejamento e geração de conteúdo para redes sociais
- `proposal-writer` — Geração de propostas comerciais estruturadas

---

## 📖 Sobre

Desenvolvido e mantido pela [JET Digital](https://wearejet.digital) — agência digital especializada em desenvolvimento web, automação com IA, tráfego pago e produção de conteúdo.

---

*Feito com 🤖 + ☕ em Criciúma, SC.*
