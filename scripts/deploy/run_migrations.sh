#!/usr/bin/env bash
set -euo pipefail
DRY_RUN=${1:-}
if [[ "$DRY_RUN" == "--dry-run" ]]; then
  echo "Dry run migrations"
  exit 0
fi
echo "Running DB migrations..."
alembic upgrade head
