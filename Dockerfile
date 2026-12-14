FROM oven/bun:1.4.4-slim AS base
WORKDIR /app
ENV NEXT_TELEMETRY_DISABLED=1

# --- Dependencies (Cache-Schicht: nur Manifest + Lockfile) ---
FROM base AS builder
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

# --- Build (Next standalone) ---
COPY . .
RUN bun run build

# --- Runtime: nur der Standalone-Server inkl. getracter Dependencies ---
FROM base AS runtime

ENV NODE_ENV=production
ENV HOSTNAME=0.0.0.0
ENV PORT=3000

COPY --from=builder --chown=bun:bun /app/.next/standalone ./
COPY --from=builder --chown=bun:bun /app/.next/static ./.next/static
COPY --from=builder --chown=bun:bun /app/public ./public
COPY --from=builder --chown=bun:bun /app/config ./config

USER bun
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s \
  CMD ["bun", "-e", "fetch('http://localhost:3000/api/health').then((r) => process.exit(r.ok ? 0 : 1), () => process.exit(1))"]

CMD ["bun", "server.js"]
