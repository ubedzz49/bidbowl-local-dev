# context: ../web, plus named contexts "engine" (../engine) and "conf" (this folder)
FROM node:22-alpine AS build
WORKDIR /src/engine
COPY --from=engine . .
RUN rm -rf node_modules dist && if [ -f package-lock.json ]; then npm ci; else npm install; fi && npm run build

WORKDIR /src/web
COPY package.json package-lock.json* ./
RUN if [ -f package-lock.json ]; then npm ci; else npm install; fi
COPY . .
ARG VITE_API_BASE=/api
ENV VITE_API_BASE=$VITE_API_BASE
RUN npm run build:web

FROM caddy:2-alpine
COPY --from=conf Caddyfile /etc/caddy/Caddyfile
COPY --from=build /src/web/dist /srv
ENV XDG_CONFIG_HOME=/tmp XDG_DATA_HOME=/tmp
USER 1000:1000
EXPOSE 8080
