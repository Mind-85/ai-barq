#!/usr/bin/env bash
set -euo pipefail
OUT="reports/billing-$(date +%F).csv"
mkdir -p reports
psql "$DATABASE_URL" -At -F"," -c "
COPY (
  SELECT tenant_id, date_trunc('day', created_at) as day, SUM(tokens_used) as total_tokens, SUM(cost_estimate) as total_cost
  FROM llm_usage WHERE created_at >= now() - interval '1 day'
  GROUP BY tenant_id, day
) TO STDOUT WITH CSV HEADER
" > "$OUT"
echo "Saved billing to $OUT"
