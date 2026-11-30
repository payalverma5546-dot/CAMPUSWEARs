FROM node:22-alpine
WORKDIR /app
RUN apk add --no-cache mysql-client
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
ENV NODE_ENV=production
EXPOSE 5000
CMD ["node","src/server.js"]
