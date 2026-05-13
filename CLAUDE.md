# My React App

Web application for product management. TypeScript monorepo: frontend (Next.js), backend (Fastify + Prisma).

## Commands

- `pnpm dev` — run all services
- `pnpm -F web dev` — frontend only
- `pnpm -F api dev` — backend only
- `pnpm test` — all tests
- `pnpm typecheck` — TypeScript check
- `pnpm lint` — ESLint

## Pre-commit rule

Before any commit, run `pnpm typecheck && pnpm lint && pnpm test`.
If any command fails, fix it before committing.

## Git

- Conventional Commits: `feat/fix/chore/refactor/test/docs`
- No period at the end of the title
- PR always from a feature branch, never directly to main

## What NOT to do

- Do not use `any` in TypeScript — only `unknown` or explicit types
- Do not add new dependencies without discussion
- Do not change files outside the task scope
- Do not ignore TypeScript errors with `@ts-ignore`

---

## Team standards imports

@.claude/standards/api-conventions.md
@.claude/standards/component-conventions.md

---

## Reference documents

Read the relevant file before starting work on that part of the project:

- `agent_docs/architecture.md` — overall system architecture, layers, patterns.
  Read when: starting a new feature or refactoring

- `agent_docs/api-reference.md` — REST API endpoints, request/response structures.
  Read when: making API changes or integrating with the backend

- `agent_docs/database-schema.md` — database schema, model relations, indexes.
  Read when: changing the Prisma schema or migrations

- `agent_docs/testing-guide.md` — test conventions, fixtures, mocks, coverage requirements.
  Read when: writing or changing tests

- `agent_docs/state-management.md` — how state is organized (Zustand + TanStack Query).
  Read when: making changes to state management or data fetching