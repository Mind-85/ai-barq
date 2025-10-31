# Production Rollout Playbook

- Canary rollout: 5% → 25% → 100%
- Health gates: 5xx rate, p95 latency, token spikes
- Rollback: use deploy-prod rollback workflow
- Monitoring: Grafana, Sentry, billing CSV
