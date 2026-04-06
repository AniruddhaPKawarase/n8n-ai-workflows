#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo "=== n8n AI Workflows Setup ==="
echo ""

# Check Docker is installed
if ! command -v docker &> /dev/null; then
    echo "ERROR: Docker is not installed."
    echo "Install Docker: https://docs.docker.com/get-docker/"
    exit 1
fi

echo "[OK] Docker found: $(docker --version)"

# Check Docker Compose
if ! docker compose version &> /dev/null; then
    echo "ERROR: Docker Compose is not available."
    echo "Install Docker Compose: https://docs.docker.com/compose/install/"
    exit 1
fi

echo "[OK] Docker Compose found: $(docker compose version --short)"

# Create .env from template if it doesn't exist
if [ ! -f "$PROJECT_DIR/.env" ]; then
    echo ""
    echo "Creating .env from .env.example..."
    cp "$PROJECT_DIR/.env.example" "$PROJECT_DIR/.env"

    # Generate a random encryption key
    ENCRYPTION_KEY=$(openssl rand -hex 16 2>/dev/null || head -c 32 /dev/urandom | xxd -p | head -c 32)
    if [ -n "$ENCRYPTION_KEY" ]; then
        sed -i "s/generate-a-32-char-key/$ENCRYPTION_KEY/" "$PROJECT_DIR/.env"
        echo "[OK] Generated encryption key"
    else
        echo "[WARN] Could not auto-generate encryption key. Edit .env manually."
    fi

    echo "[WARN] Review .env and update N8N_BASIC_AUTH_PASSWORD before production use."
else
    echo "[OK] .env already exists, skipping creation"
fi

# Start n8n
echo ""
echo "Starting n8n with Docker Compose..."
cd "$PROJECT_DIR"
docker compose up -d

# Wait for health check
echo ""
echo "Waiting for n8n to become healthy..."
RETRIES=0
MAX_RETRIES=30
while [ $RETRIES -lt $MAX_RETRIES ]; do
    if docker inspect --format='{{.State.Health.Status}}' n8n 2>/dev/null | grep -q "healthy"; then
        echo "[OK] n8n is healthy!"
        break
    fi
    RETRIES=$((RETRIES + 1))
    sleep 2
done

if [ $RETRIES -eq $MAX_RETRIES ]; then
    echo "[WARN] n8n did not report healthy within 60s. It may still be starting."
    echo "       Check logs with: docker compose logs -f"
fi

# Print access info
echo ""
echo "=== Setup Complete ==="
echo ""
echo "  n8n UI:   http://localhost:5678"
echo "  Username: $(grep N8N_BASIC_AUTH_USER "$PROJECT_DIR/.env" | cut -d= -f2)"
echo "  Password: (see .env file)"
echo ""
echo "Next steps:"
echo "  1. Open http://localhost:5678 in your browser"
echo "  2. Import workflows from the workflows/ directory"
echo "  3. Configure credentials (Slack, Google Sheets, OpenAI, etc.)"
echo ""
