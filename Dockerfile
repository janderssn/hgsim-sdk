# The landing range as a small static site: Node serves range/ and src/ (no build step, no dependencies).
# Pinned to the 2026-12-09 Node.js security release. Do not float this tag.
FROM node:22.24.0-alpine@sha256:2dcba0c1231f6aeb65339ab6c76a46f4c1e5f697de5a48243abdcbf50edbc498
WORKDIR /app
COPY package.json server.mjs ./
COPY src ./src
COPY range ./range
ENV HOST=0.0.0.0 PORT=8080 SAVE_FLIGHTS=off NODE_ENV=production
EXPOSE 8080
USER node
CMD ["node", "server.mjs"]
