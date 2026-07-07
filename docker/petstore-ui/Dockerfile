FROM node:24-alpine AS build
WORKDIR /app
ARG BASE_HREF=/

COPY frontend/petstore-ui/package*.json ./
RUN npm ci

COPY frontend/petstore-ui ./
RUN npm run build -- --base-href ${BASE_HREF}

FROM nginx:1.27-alpine AS runtime
COPY docker/petstore-ui/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist/petstore-ui/browser /usr/share/nginx/html
