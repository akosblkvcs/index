# Builder stage
FROM node:26-alpine AS builder

WORKDIR /app

ENV ASTRO_TELEMETRY_DISABLED=1

COPY package.json package-lock.json ./

RUN npm ci --omit=dev

COPY . .

RUN npx astro build

# Production stage
FROM joseluisq/static-web-server:2-alpine AS production

ENV SERVER_CONFIG_FILE=/etc/sws.toml

COPY sws.toml /etc/sws.toml
COPY --from=builder /app/dist /public

EXPOSE 80
