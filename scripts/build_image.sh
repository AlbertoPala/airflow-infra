#!/usr/bin/env bash
set -euo pipefail

# ===============================
# Configuración
# ===============================

ENVIRONMENT="${1:-dev}"            # dev | prod
REGION="us-central1"
IMAGE_NAME="airflow-spark"
IMAGE_TAG="$(git rev-parse --short HEAD)"

# Mapear ambiente → proyecto GCP
if [[ "$ENVIRONMENT" == "dev" ]]; then
  PROJECT_ID="airflow-dev-123"
elif [[ "$ENVIRONMENT" == "prod" ]]; then
  PROJECT_ID="airflow-prod-456"
else
  echo "❌ Ambiente inválido: $ENVIRONMENT"
  exit 1
fi

IMAGE_URI="${REGION}-docker.pkg.dev/${PROJECT_ID}/airflow/${IMAGE_NAME}:${IMAGE_TAG}"

# ===============================
# Auth Docker con Artifact Registry
# ===============================

echo "🔐 Autenticando Docker con Artifact Registry..."
gcloud auth configure-docker "${REGION}-docker.pkg.dev" --quiet

# ===============================
# Build
# ===============================

echo "🐳 Construyendo imagen ${IMAGE_URI}..."
docker build \
  -t "${IMAGE_URI}" \
  -f airflow/image/Dockerfile \
  airflow/image

# ===============================
# Push
# ===============================

echo "📤 Subiendo imagen a Artifact Registry..."
docker push "${IMAGE_URI}"

# ===============================
# Tag estable (opcional pero recomendado)
# ===============================

STABLE_TAG="${REGION}-docker.pkg.dev/${PROJECT_ID}/airflow/${IMAGE_NAME}:stable"

docker tag "${IMAGE_URI}" "${STABLE_TAG}"
docker push "${STABLE_TAG}"

echo "✅ Imagen publicada:"
echo "   - ${IMAGE_URI}"
echo "   - ${STABLE_TAG}"
