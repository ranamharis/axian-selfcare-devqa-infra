# Selfcare Airtime

Helm chart for **Axian Selfcare Airtime**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-airtime-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-Airtime`  
Release name: `selfcare-airtime`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-airtime-secrets`  
Probes: live `/health/live` / ready `/health/ready`  
Dependencies: Redis, RabbitMQ, HTTP integrations

## Promotion

`Axian-Selfcare-Airtime` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-airtime-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-airtime/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-airtime "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.