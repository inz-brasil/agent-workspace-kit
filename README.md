# Agent Workspace Kit

Template local para preparar qualquer projeto com Claude Code, Codex e Antigravity usando skills e regras no proprio workspace, sem instalacao global.

## O que vem incluso

- `skills/`: biblioteca canonica de skills selecionadas.
- `templates/AGENTS.md`: instrucoes base para Codex, Antigravity e outras ferramentas que leem `AGENTS.md`.
- `templates/CLAUDE.md`: instrucoes base para Claude Code.
- `templates/.claude/rules/`: regras modulares do Claude.
- `templates/.codex/rules/`: staging de regras do Codex.
- `templates/.agent/rules/`: regras modulares do Antigravity.
- `agent-rules/`: regras compartilhadas para copiar entre ferramentas.
- `scripts/install-local.ps1`: instala tudo em um projeto alvo.

## Nome sugerido do repo

`agent-workspace-kit`

## Uso

Dentro deste repo:

```powershell
.\scripts\install-local.ps1 -TargetPath "C:\caminho\do\projeto"
```

Para sobrescrever arquivos de instrucao existentes:

```powershell
.\scripts\install-local.ps1 -TargetPath "C:\caminho\do\projeto" -Force
```

## Estrutura instalada no projeto alvo

```text
project/
|-- AGENTS.md
|-- CLAUDE.md
|-- agent-rules/
|-- .claude/
|   |-- rules/
|   `-- skills/
|-- .codex/
|   |-- rules/
|   `-- skills/
`-- .agent/
    |-- rules/
    `-- skills/
```

## Regra principal

Tudo e local ao workspace. Nao instale skills em `~/.claude`, `~/.codex`, `~/.agent` ou `~/.gemini`.
