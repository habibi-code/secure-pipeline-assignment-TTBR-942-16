# Stage 1: Install dependencies
FROM node:24-bookworm-slim AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

# Stage 2: Production runtime
FROM node:24-bookworm-slim AS runtime

WORKDIR /app

# Remove unnecessary package management tools
RUN rm -rf /usr/local/lib/node_modules/npm \
    /usr/local/bin/npm \
    /usr/local/bin/npx

COPY --from=builder /app/node_modules ./node_modules

COPY app.js config.js index.js ./

USER node

EXPOSE 3000

CMD ["node", "app.js"]