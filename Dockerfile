FROM node:22-alpine

# Install n8n globally
RUN npm install -g n8n@latest

# Create data directory
RUN mkdir -p /data/.n8n
WORKDIR /data

# Expose n8n port
EXPOSE 5678

# Environment defaults (overridden by Render env vars)
ENV N8N_HOST=0.0.0.0
ENV N8N_PORT=5678
ENV N8N_PROTOCOL=https
ENV N8N_USER_FOLDER=/data/.n8n
ENV N8N_DIAGNOSTICS_ENABLED=false
ENV N8N_VERSION_NOTIFICATIONS_ENABLED=false
ENV GENERIC_TIMEZONE=Africa/Casablanca
ENV TZ=Africa/Casablanca

CMD ["n8n", "start"]
