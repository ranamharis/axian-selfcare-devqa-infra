# Selfcare Notification

Helm chart for **Axian Selfcare Notification**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-notification-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-Notification`  
Release name: `selfcare-notification`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-notification-secrets`  
Probes: live `/health/live` / ready `/health/ready`  
Dependencies: Postgres, Redis, RabbitMQ, Azure Blob, FCM/HMS

## Promotion

`Axian-Selfcare-Notification` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-notification-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-notification/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-notification "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.