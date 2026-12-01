FROM node:22-alpine

WORKDIR /workspace

RUN corepack enable && corepack prepare pnpm@9 --activate

ENV NODE_ENV="development"

COPY . .

# The platform workspace does not list generated/*. This image builds one app,
# so include that app next to packages/* for this install only.
RUN printf '%s\n' \
  "packages:" \
  "  - 'packages/*'" \
  "  - 'apps/*'" \
  "  - 'generated/package-smoke'" \
  > pnpm-workspace.yaml
RUN pnpm install --no-frozen-lockfile
RUN pnpm turbo build --filter=package-smoke...
RUN printf '%s\n' \
  '#!/bin/sh' \
  'set -e' \
  'cd /workspace' \
  'if [ "${GENERATED_PROJECT_RUN_FIXTURES:-true}" = "true" ]; then' \
  '  if pnpm --filter "package-smoke" exec test -f dist/scripts/ingest-fixtures.js; then' \
  '    pnpm --filter "package-smoke" run ingest:fixtures:prod' \
  '  else' \
  '    echo "Skipping fixtures: dist/scripts/ingest-fixtures.js not found (did nest build emit src/scripts?)"' \
  '  fi' \
  'fi' \
  'exec "$@"' \
  > /usr/local/bin/generated-project-entrypoint \
  && chmod +x /usr/local/bin/generated-project-entrypoint

EXPOSE 3000

ENTRYPOINT ["/usr/local/bin/generated-project-entrypoint"]
CMD ["pnpm", "--filter", "package-smoke", "run", "start:prod"]
