FROM node:24-bookworm
WORKDIR /app
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl \
 && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL "https://vela-release-x9ydyy.freebuff.site/vela-src.tgz" -o /tmp/vela-src.tgz \
 && tar -xzf /tmp/vela-src.tgz -C /app \
 && rm /tmp/vela-src.tgz
RUN npm ci --include=dev && npm run build && npm prune --omit=dev
ENV NODE_ENV=production DATA_DIR=/var/data
EXPOSE 3000
CMD ["npm", "start"]
