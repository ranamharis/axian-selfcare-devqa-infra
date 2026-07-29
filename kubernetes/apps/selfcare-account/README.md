# Selfcare Account

Helm chart for **Axian Selfcare Account**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-account-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-Account`  
Release name: `selfcare-account`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-account-secrets`  
Probes: live `/health/live` / ready `/health/ready`  
Dependencies: Postgres, Redis, RabbitMQ, Azure Blob

## Promotion

`Axian-Selfcare-Account` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-account-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-account/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-account "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.