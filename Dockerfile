FROM node:20-slim

# Create non-root user for container security
RUN useradd -m -u 1000 user

WORKDIR /app

# Install dependencies first for better layer caching
COPY --chown=user:user package.json ./
RUN npm install --omit=dev

# Copy application source
COPY --chown=user:user . .

# Ensure writable runtime directories exist
RUN mkdir -p uploads downloads && chown -R user:user /app

USER user

ENV NODE_ENV=production
ENV PORT=8080

EXPOSE 8080

CMD ["node", "server.js"]
