# Insurance Panda auto insurance MCP server (stdio, read-only).
# Zero dependencies: no npm install, no build step, no network calls at runtime.
FROM node:22-alpine

WORKDIR /app

COPY package.json LICENSE ./
COPY src ./src
COPY data ./data

ENV NODE_ENV=production

# Run as the unprivileged user that ships with the Node image.
USER node

ENTRYPOINT ["node", "/app/src/index.js"]
