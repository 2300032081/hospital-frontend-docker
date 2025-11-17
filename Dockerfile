# Stage 1: Build Vite React App
FROM node:20-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm install --silent

COPY . .
RUN npm run build

# Stage 2: NGINX to serve static build
FROM nginx:stable-alpine AS runtime
RUN apk add --no-cache gettext

# Clean default
RUN rm -rf /usr/share/nginx/html/*

# Copy dist output
COPY --from=builder /app/dist /usr/share/nginx/html

# Copy config
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 80
ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"]
