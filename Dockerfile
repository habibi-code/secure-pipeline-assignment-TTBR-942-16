FROM public.ecr.aws/docker/library/node:24-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

FROM public.ecr.aws/docker/library/node:24-alpine AS runtime

WORKDIR /app

RUN apk upgrade --no-cache && \
    rm -rf /usr/local/lib/node_modules/npm \
    /usr/local/bin/npm \
    /usr/local/bin/npx

COPY --from=builder /app/node_modules ./node_modules

COPY app.js config.js index.js ./

USER node

EXPOSE 3000

CMD ["node", "app.js"]