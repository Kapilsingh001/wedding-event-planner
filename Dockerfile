# Builds the website for a PreviewPort preview (or any Docker host).
#
# Stage 1 compiles the React app with Vite. VITE_API_URL=/api is baked in
# at build time: in a preview, nginx (below) forwards /api/... to the
# json-server container, so the browser only ever talks to ONE address.
#
# Stage 2 is what actually runs: a tiny nginx serving the built files.

FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
ENV VITE_API_URL=/api
RUN npm run build

FROM nginx:alpine
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
