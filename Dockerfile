# syntax=docker/dockerfile:1
FROM node:22-alpine

# Create app directory
WORKDIR /app

# Install production deps if any (none in this case, but keeps Dockerfile reusable)
COPY package*.json ./
RUN npm ci --only=production || npm i --only=production

# Bundle app source
COPY server.js ./

EXPOSE 3000
USER node

CMD ["node", "server.js"]
