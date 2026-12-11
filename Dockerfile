FROM node:22-alpine
WORKDIR /app

COPY servidor/package.json servidor/package-lock.json ./servidor/
RUN npm ci --omit=dev --prefix servidor

COPY servidor/ ./servidor/
COPY src/ ./src/

ENV NODE_ENV=production
ENV PORT=8787
ENV HOST=0.0.0.0

WORKDIR /app/servidor
EXPOSE 8787

CMD ["node", "server.mjs"]
