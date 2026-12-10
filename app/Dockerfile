# DEBUG: Saqib's Dockerfile

# === Stage 1: Builder ===
# syntax=docker/dockerfile:1.7

FROM node:20-alpine@sha256:09e2b3d9726018aecf269bd35325f46bf75046a643a66d28360ec71132750ec8 AS builder

WORKDIR /app

COPY package.json yarn.lock ./
COPY packages/threat-composer/package.json packages/threat-composer/
COPY packages/threat-composer-app/package.json packages/threat-composer-app/
RUN yarn config set cache-folder /yarn-cache -g && \
    yarn config set network-timeout 600000 -g

RUN --mount=type=cache,target=/yarn-cache \
    yarn install --frozen-lockfile --ignore-scripts




COPY . .

RUN yarn workspace @aws/threat-composer compile

# Copy static assets required by the compiled library
RUN apk add --no-cache rsync && \
    cd packages/threat-composer && \
    rsync -arv --prune-empty-dirs \
        --include='*/' \
        --include='*.css' \
        --include='*.png' \
        --include='*.gif' \
        --exclude='*' \
        ./src/ ./lib/

ENV DISABLE_ESLINT_PLUGIN=true
RUN yarn workspace @aws/threat-composer-app compile:website

# === Stage 2: Runtime ===
FROM nginx:alpine-slim@sha256:a97e53d8e908053968e414bc3ab19760710ece8bd5a509a93ba522ad22c6d81e
RUN apk upgrade --no-cache busybox busybox-binsh ssl_client zlib

RUN addgroup -S web && adduser -S web -G web

COPY nginx/default.conf /etc/nginx/conf.d/default.conf


RUN mkdir -p /run && chown -R web:web /usr/share/nginx/html /var/cache/nginx /var/run /run
COPY --from=builder /app/packages/threat-composer-app/build/website /usr/share/nginx/html

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/health || exit 1

USER web
CMD ["nginx", "-g", "daemon off;"]
