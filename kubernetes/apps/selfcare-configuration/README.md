# Selfcare Configuration

Helm chart for **Axian Selfcare Configuration**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-configuration-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-Configuration`  
Release name: `selfcare-configuration`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-configuration-secrets`  
Probes: live `/health/live` / ready `/health/ready`  
Dependencies: Postgres, Redis, RabbitMQ, Azure Blob

## Promotion

`Axian-Selfcare-Configuration` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-configuration-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-configuration/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-configuration "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.