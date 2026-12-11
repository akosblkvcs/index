# 1. Build the static site
FROM node:26-slim AS build
WORKDIR /app
ENV ASTRO_TELEMETRY_DISABLED=1
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# 2. Serve it: only the built files end up in the final image
FROM joseluisq/static-web-server:2-alpine
ENV SERVER_CONFIG_FILE=/etc/sws.toml
COPY sws.toml /etc/sws.toml
COPY --from=build /app/dist /public
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
  CMD wget -qO /dev/null http://127.0.0.1/health || exit 1
