FROM node:20-slim

WORKDIR /app
RUN chown node:node /app

# Install dependencies first for better layer caching
COPY --chown=node:node package.json ./
RUN npm install --omit=dev

# Copy application source
COPY --chown=node:node . .

# Ensure writable runtime directories exist
RUN mkdir -p uploads downloads && chown -R node:node /app

USER node

ENV NODE_ENV=production
ENV PORT=8080

EXPOSE 8080

CMD ["node", "--max-old-space-size=192", "server.js"]
