#!/usr/bin/env bash

set -euo pipefail

echo "===== Jenkins + Yocto CI Setup (Idempotent) ====="

# -----------------------------------------------------------------------------
# STEP 1: Check Docker availability
# -----------------------------------------------------------------------------
if ! command -v docker >/dev/null 2>&1; then
    echo "ERROR: docker not found"
    exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
    echo "ERROR: docker compose not available"
    exit 1
fi

# -----------------------------------------------------------------------------
# STEP 2: Detect docker.sock GID
# -----------------------------------------------------------------------------
SOCK="/var/run/docker.sock"

if [ ! -S "$SOCK" ]; then
    echo "ERROR: Docker socket not found"
    exit 1
fi

DOCKER_GID=$(stat -c '%g' "$SOCK")
export DOCKER_GID

echo "Detected DOCKER_GID=${DOCKER_GID}"

# -----------------------------------------------------------------------------
# STEP 3: Ensure host user has docker access (non-breaking)
# -----------------------------------------------------------------------------
if ! groups | grep -q "\bdocker\b"; then
    echo "Adding user '$USER' to docker group (may require re-login later)"
    sudo usermod -aG docker "$USER" || true
fi

# Test access (fallback to sudo only if required)
if docker ps >/dev/null 2>&1; then
    DOCKER="docker"
    COMPOSE="docker compose"
else
    echo "Docker not accessible without sudo. Using sudo for setup..."
    DOCKER="sudo docker"
    COMPOSE="sudo docker compose"
fi

# -----------------------------------------------------------------------------
# STEP 4: Prepare Yocto cache directories (safe)
# -----------------------------------------------------------------------------
echo "Ensuring Yocto cache directories exist"

sudo mkdir -p /opt/yocto-cache/sstate-cache
sudo mkdir -p /opt/yocto-cache/downloads

# Only fix permissions if not already writable
if [ ! -w /opt/yocto-cache ]; then
    echo "Adjusting cache directory permissions"
    sudo chmod -R 777 /opt/yocto-cache
fi

# -----------------------------------------------------------------------------
# STEP 5: Generate/update .env (only if needed)
# -----------------------------------------------------------------------------
ENV_FILE=".env"

if [ -f "$ENV_FILE" ]; then
    CURRENT_GID=$(grep DOCKER_GID "$ENV_FILE" | cut -d'=' -f2 || echo "")

    if [ "$CURRENT_GID" != "$DOCKER_GID" ]; then
        echo "Updating DOCKER_GID in .env"
        echo "DOCKER_GID=${DOCKER_GID}" > "$ENV_FILE"
    else
        echo ".env already up-to-date"
    fi
else
    echo "Creating .env file"
    echo "DOCKER_GID=${DOCKER_GID}" > "$ENV_FILE"
fi

# -----------------------------------------------------------------------------
# STEP 6: Build yocto-builder image ONLY if missing
# -----------------------------------------------------------------------------
if ! $DOCKER image inspect yocto-builder:latest >/dev/null 2>&1; then
    echo "yocto-builder image not found → building..."
    $DOCKER build -t yocto-builder:latest -f Dockerfile.yocto .
else
    echo "yocto-builder image already exists → skipping build"
fi

# -----------------------------------------------------------------------------
# STEP 7: Start or update Jenkins container safely
# -----------------------------------------------------------------------------
if $DOCKER ps --format '{{.Names}}' | grep -q "^jenkins_controller$"; then
    echo "Jenkins container already running → skipping start"
else
    if $DOCKER ps -a --format '{{.Names}}' | grep -q "^jenkins_controller$"; then
        echo "Jenkins container exists but stopped → starting"
        $DOCKER start jenkins_controller
    else
        echo "Starting Jenkins via docker compose"
        $COMPOSE up -d --build
    fi
fi

# -----------------------------------------------------------------------------
# STEP 8: Sanity checks
# -----------------------------------------------------------------------------
echo "Running sanity checks"

if $DOCKER exec jenkins_controller docker ps >/dev/null 2>&1; then
    echo "Docker access inside Jenkins: OK"
else
    echo "WARNING: Docker access inside Jenkins still not working"
fi

# -----------------------------------------------------------------------------
# STEP 9: Fetch admin password (only if first run)
# -----------------------------------------------------------------------------
if $DOCKER exec jenkins_controller test -f /var/jenkins_home/secrets/initialAdminPassword; then
    echo ""
    echo "Jenkins Admin Password:"
    $DOCKER exec jenkins_controller \
        cat /var/jenkins_home/secrets/initialAdminPassword || true
else
    echo "Jenkins already initialized or password not present"
fi

# -----------------------------------------------------------------------------
# DONE
# -----------------------------------------------------------------------------
echo ""
echo "===== Setup Complete ====="
echo "Access Jenkins at: http://localhost:8080"
echo ""
echo "Next steps:"
echo "1. Install required plugins"
echo "2. Configure GitHub credentials"
echo "3. Create Multibranch Pipeline"
echo "4. Ensure Jenkinsfile exists in repo"

