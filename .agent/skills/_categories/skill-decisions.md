# 🤔 Guia de Decisão: Qual Skill Usar?

> Quando duas skills parecem aplicáveis, use este guia.

---

## Debugging

| Situação                            | Use Esta                | Não Esta               |
| ----------------------------------- | ----------------------- | ---------------------- |
| Bug específico, preciso resolver    | `debugger`              | `systematic-debugging` |
| Não sei a causa, preciso investigar | `systematic-debugging`  | `debugger`             |
| Verificar mudanças locais por bugs  | `find-bugs`             | `debugger`             |
| Testes falhando em massa            | `test-fixing`           | `debugger`             |
| Erro em produção/distribuído        | `devops-troubleshooter` | `debugger`             |

---

## Code Review

| Situação             | Use Esta                | Não Esta        |
| -------------------- | ----------------------- | --------------- |
| Revisar PR completo  | `code-reviewer`         | `find-bugs`     |
| Checklist de review  | `code-review-checklist` | `code-reviewer` |
| Criar PR             | `create-pr`             | `code-reviewer` |
| Iterar até CI passar | `iterate-pr`            | `create-pr`     |
| Recebendo feedback   | `receiving-code-review` | `code-reviewer` |

---

## Planejamento

| Situação                  | Use Esta                    | Não Esta        |
| ------------------------- | --------------------------- | --------------- |
| Explorar ideia vaga       | `brainstorming`             | `writing-plans` |
| Criar plano TDD detalhado | `writing-plans`             | `brainstorming` |
| Executar plano existente  | `executing-plans`           | `writing-plans` |
| Planejar múltiplas skills | `skill-orchestrator`        | `brainstorming` |
| Design precisa de review  | `multi-agent-brainstorming` | `brainstorming` |

---

## AI Engineering

| Situação                   | Use Esta                 | Não Esta                 |
| -------------------------- | ------------------------ | ------------------------ |
| LLM app geral              | `ai-engineer`            | `rag-engineer`           |
| Sistema RAG específico     | `rag-engineer`           | `ai-engineer`            |
| Otimizar prompts           | `prompt-engineer`        | `ai-engineer`            |
| Agent framework LangChain  | `langchain-architecture` | `langgraph`              |
| Stateful multi-actor agent | `langgraph`              | `langchain-architecture` |
| Multi-agent team           | `crewai`                 | `langgraph`              |

---

## Testing

| Situação                 | Use Esta                  | Não Esta                  |
| ------------------------ | ------------------------- | ------------------------- |
| TDD workflow completo    | `test-driven-development` | `test-automator`          |
| Corrigir testes falhando | `test-fixing`             | `test-driven-development` |
| E2E com Playwright       | `playwright-skill`        | `e2e-testing-patterns`    |
| Patterns gerais de E2E   | `e2e-testing-patterns`    | `playwright-skill`        |

---

## Deployment

| Situação             | Use Esta               | Não Esta               |
| -------------------- | ---------------------- | ---------------------- |
| Pipeline CI/CD       | `deployment-engineer`  | `docker-expert`        |
| Dockerfile/compose   | `docker-expert`        | `kubernetes-architect` |
| Kubernetes manifests | `kubernetes-architect` | `docker-expert`        |
| Terraform IaC        | `terraform-specialist` | `kubernetes-architect` |

---

## 🎯 Regra de Ouro

> **Mais específico vence**. Se existe skill específica para a tarefa, use ela em vez da genérica.
