#!/usr/bin/env bash
set -euo pipefail
TENANT_ID=""
while [[ "$#" -gt 0 ]]; do
  case $1 in
    --tenant) TENANT_ID="$2"; shift 2;;
    *) shift;;
  esac
done
if [[ -z "$TENANT_ID" ]]; then
  echo "Usage: provision_tenant.sh --tenant TENANT_ID"; exit 1
fi
echo "Provisioning tenant: $TENANT_ID"
# create DB schema, S3 prefix, and ingest config
echo "Provisioned tenant $TENANT_ID (skeleton)"
