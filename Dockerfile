# Build
FROM node:26-alpine AS build
WORKDIR /app
ENV ASTRO_TELEMETRY_DISABLED=1
COPY package.json pnpm-lock.yaml ./
RUN npm install --global "$(node --print 'require("./package.json").packageManager')"
RUN pnpm install --frozen-lockfile --prod
COPY . .
RUN pnpm exec astro build

# Run
FROM joseluisq/static-web-server:2-alpine
USER root
RUN apk upgrade --no-cache
USER sws
ENV SERVER_CONFIG_FILE=/etc/sws.toml
COPY sws.toml /etc/sws.toml
COPY --from=build /app/dist /public
EXPOSE 80
