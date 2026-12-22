<!-- BEGIN:nextjs-agent-rules -->

## This is NOT the Next.js you know

This version has breaking changes — APIs, conventions, and file structure may all differ from your training data. Read the relevant guide in `node_modules/next/dist/docs/` (resolved from this file's directory; in monorepos the `next` package may not be visible from the repo root) before writing any code. Heed deprecation notices.

This block is written and re-added by `next dev` — verify at `node_modules/next/dist/server/lib/generate-agent-files.js`. Removing it from a diff only re-creates the uncommitted change; committing it with your work keeps the tree clean.

<!-- END:nextjs-agent-rules -->

## Commands

- `bun run dev` starts the dev server on :3000.
- `bun run verify` generates Next.js types, runs `bun check` and `bun lint`, and checks formatting.
- `bun run fix` fixes lint and formatting. `bun test` runs the tests.
- `docker compose up` starts the published image from ghcr.io (`compose.yml`).
- `docker compose -f compose.yml -f compose.dev.yml up --build` builds the image locally (`compose.dev.yml` only adds `build`).
- In both cases Ollama runs natively on the host; the container reaches it via `host.docker.internal:11434`.
- Images are pushed to ghcr.io only on tags `v*.*.*` or manual dispatch.

<!-- BEGIN:nextjs-agent-upgrade -->

## Next.js upgrade reminders

Upgrade reminders emitted by this project's installed Next.js CLI during `next dev` or `next build` are part of the `experimental.agentUpgrade` workflow. Follow these reminders' instructions while respecting user instructions declining upgrades.

<!-- END:nextjs-agent-upgrade -->
