# syntax=docker/dockerfile:1
# Service: cart-service
# Owner: team-orders
# Image: registry.sg-vul-app.example/cart-service
FROM node:20
LABEL org.opencontainers.image.title="cart-service-web"
ENV NODE_ENV=production
WORKDIR /srv/web
COPY web/package.json web/package-lock.json ./
RUN npm ci --omit=dev
COPY web/ ./
EXPOSE 3000
CMD ["node","server.js"]
