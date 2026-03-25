# ══════════════════════════════════════════════════════════════════════
# AIwar — static Quarto visualization site for Railway.com
# ══════════════════════════════════════════════════════════════════════
# Serves pre-rendered HTML from public/ using serve@14.
# Live clones the repo so Railway always deploys HEAD.

FROM node:22-alpine

RUN apk add --no-cache curl git

WORKDIR /app

# Live clone at build time
RUN git clone --depth 1 https://github.com/AdaWorldAPI/aiwar.git /app/src

# Install static file server
RUN npm install -g serve@14

# Copy public assets to serving directory
RUN cp -r /app/src/public /app/public && rm -rf /app/src

# Health check
HEALTHCHECK --interval=30s --timeout=3s \
    CMD curl -f http://localhost:${PORT:-3000}/ || exit 1

# Railway injects PORT; default to 3000
ENV PORT=3000
EXPOSE 3000

CMD sh -c "serve public -l tcp://0.0.0.0:$PORT --single"
