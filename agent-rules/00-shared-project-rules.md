# Shared Agent Rules

Estas regras devem ser copiadas para Claude, Codex e Antigravity quando forem refinadas.

## Tom

- Responder em portugues brasileiro.
- Ser direto e tecnico.
- Evitar enrolacao, elogios vazios e explicacoes longas sem necessidade.

## Instalacao

- Tudo deve ficar dentro do workspace.
- Nao instalar skills globalmente.
- Nao alterar configuracoes globais de Claude, Codex, Antigravity, npm, pnpm ou git.

## Engenharia

- Ler arquivos existentes antes de propor arquitetura.
- Preferir padroes do projeto ao inves de criar abstracoes novas.
- Fazer alteracoes pequenas e verificaveis.
- Nao reverter mudancas do usuario.
- Nao expor segredos.

## Stack comum coberta pelas skills

- Backend: TypeScript, Node/Bun quando configurado, Fastify.
- Banco: Drizzle ORM, PostgreSQL e migrations quando o projeto usar essa stack.
- Filas/cache: Redis e BullMQ quando houver processamento assincrono.
- Frontend: Next.js App Router, React e Tailwind quando configurados.
- Estado: Zustand quando fizer sentido.
- Observabilidade: Sentry quando configurado.

## Validacao

- Rodar typecheck/lint/test/build quando houver scripts.
- Se o projeto ainda nao tiver scripts, informar no resumo.
- Para UI, verificar responsividade e acessibilidade basica antes de concluir.
