# AGENTS.md instructions

Seja direto, sem enrolacao.

## Projeto

Este projeto usa configuracao local para agentes de codigo. Leia a estrutura antes de alterar arquivos e siga os padroes existentes.

## Regras de trabalho

- Instale dependencias apenas neste projeto. Nao instale ferramentas, skills ou pacotes globalmente.
- Antes de alterar codigo existente, entenda a estrutura e siga os padroes locais.
- Prefira TypeScript estrito quando o projeto for TypeScript.
- Use validacao de entrada com schemas quando houver APIs ou dados externos.
- Nao leia, imprima ou exponha segredos de `.env*`.
- Nao reverta mudancas do usuario.
- Rode typecheck, lint, testes e build relevantes quando existirem.
- Se nao houver script de validacao, informe isso no resumo.

## Estrutura local de agentes

- Claude Code: `.claude/skills/<skill>/SKILL.md`, `.claude/rules/*.md` e `CLAUDE.md`.
- Codex: `.codex/skills/<skill>/SKILL.md` e este `AGENTS.md`.
- Antigravity: `.agent/skills/<skill>/SKILL.md`, `.agent/rules/*.md` e este `AGENTS.md`.
- Regras compartilhadas: `agent-rules/`.

## Skills locais

Use as skills locais quando a tarefa bater com o tema:

- Backend: `fastify`, `node`, `oauth`, `typescript-magician`, `fastify-typescript`.
- Persistencia: `drizzle-orm`, `postgres-optimization`.
- Frontend: `frontend-design`, `nextjs-react-typescript`, `nextjs-mastery`, `react-patterns`, `tailwindcss`, `frontend-excellence`, `accessibility-wcag`.
- Filas/cache: `bullmq-specialist`, `redis-best-practices`, `redis-patterns`.
- Auth/observabilidade: `auth0-fastify`, `auth0-fastify-api`, `sentry-node-sdk`, `sentry-nextjs-sdk`, `monitoring-observability`.
- Qualidade: `testing-strategies`, `security-hardening`, `docker`, `documentation`.
- Pipeline: `ln-700-project-bootstrap`, `ln-1000-pipeline-orchestrator`, `ln-200-scope-decomposer`, `ln-401-task-executor`, `ln-402-task-reviewer`, `ln-500-story-quality-gate`, `ln-620-codebase-auditor`.

