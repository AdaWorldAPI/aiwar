# Dockerfile for AIwar — static Quarto visualization site
# Deploys to Railway.com by serving pre-rendered HTML from public/

FROM node:22-alpine

WORKDIR /app

# Install a minimal static file server
RUN npm install -g serve@14

# Copy pre-rendered static site
COPY public/ ./public/

# Railway injects PORT env var; default to 3000
ENV PORT=3000
EXPOSE 3000

CMD sh -c "serve public -l tcp://0.0.0.0:$PORT --single"
