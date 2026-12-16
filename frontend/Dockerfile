FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
ARG SITE=public
RUN npm run build -- --mode ${SITE}
FROM nginx:alpine
ARG SITE=public
COPY nginx-${SITE}.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
