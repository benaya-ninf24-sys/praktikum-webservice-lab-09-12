FROM node:22-alpine
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY gateway.js ./
USER node
EXPOSE 8080
CMD ["node", "gateway.js"]
