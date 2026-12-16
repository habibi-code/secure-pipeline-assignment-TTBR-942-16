FROM node:24-bookworm-slim

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY app.js config.js index.js ./

USER node

EXPOSE 3000

CMD ["node", "app.js"]