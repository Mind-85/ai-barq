📁 Project Structure

ai-barq/
├── backend/
│   ├── main.py
│   ├── routes/
│   │   ├── auth.py
│   │   ├── usage.py
│   ├── models/
│   │   ├── tenant.py
│   │   ├── usage.py
│   ├── services/
│   │   ├── usage_summary.py
│   ├── db/
│   │   ├── migrations/
│   │   └── session.py
├── frontend/
│   ├── pages/
│   │   ├── index.tsx
│   │   ├── tenant/usage.tsx
│   │   ├── admin/billing.tsx
│   ├── components/
│   │   ├── TenantUsagePanel.tsx
│   │   ├── AdminBillingDashboard.tsx
├── llm-gateway/
│   ├── main.py
│   ├── retry.py
│   ├── metrics.py
├── scripts/
│   ├── deploy/
│   │   ├── run_migrations.sh
│   │   ├── provision_tenant.sh
│   │   ├── generate_billing_csv.sh
├── infra/
│   ├── helm/ai-barq-prod/
│   │   ├── Chart.yaml
│   │   ├── values.yaml
│   │   └── templates/
│   │       ├── deployment.yaml
│   │       ├── hpa.yaml
│   │       ├── pdb.yaml
│   │       ├── ingress.yaml
│   │       ├── networkpolicy.yaml
│   ├── observability/
│   │   └── grafana-dashboard.json
│   ├── runbooks/
│   │   ├── production-rollout.md
│   │   └── incidents/auto-incident-template.md
├── postman/
│   ├── ai-barq-postman-collection.json
├── docs/
│   ├── ONBOARDING_PACK.md
│   ├── DATA_MAPPING.md
│   ├── templates/pilot_emails.md
├── .github/workflows/
│   ├── ci.yml
│   ├── deploy-prod.yml
