# Selfcare Audit Logs

Helm chart for **Axian Selfcare Audit Logs**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-auditlogs-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-AuditLogs`  
Release name: `selfcare-auditlogs`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-auditlogs-secrets`  
Probes: live `/health/live` / ready `/health/ready`  
Dependencies: Postgres, RabbitMQ

## Promotion

`Axian-Selfcare-AuditLogs` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-auditlogs-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-auditlogs/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-auditlogs "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.