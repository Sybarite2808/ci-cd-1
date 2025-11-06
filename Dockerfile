# syntax=docker/dockerfile:1
ARG NODE_VERSION=22.13.1
FROM node:${NODE_VERSION}-slim AS base
WORKDIR /app

# Install dependencies with cache and bind mounts for deterministic builds
COPY --link package.json package-lock.json ./
RUN --mount=type=cache,target=/root/.npm \
    npm ci --production

# Copy application source code
COPY --link src/ ./src/

# Create a non-root user and set environment variables
RUN addgroup --system appgroup && adduser --system --ingroup appgroup appuser
ENV NODE_ENV=production
ENV NODE_OPTIONS="--max-old-space-size=4096"
USER appuser

# Expose port 3000 (commonly used, adjust if needed)
EXPOSE 3000

# Default command (adjust if your entrypoint is different)
CMD ["node", "src/index.js"]
