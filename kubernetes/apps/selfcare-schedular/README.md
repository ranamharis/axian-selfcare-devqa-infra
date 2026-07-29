# Selfcare Schedular

Helm chart for **Axian Selfcare Schedular**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-schedular-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-Schedular`  
Release name: `selfcare-schedular`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-schedular-secrets`  
Probes: live `/health/live` / ready `/health/ready`  
Dependencies: Confirm health endpoints in Program.cs

## Promotion

`Axian-Selfcare-Schedular` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-schedular-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-schedular/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-schedular "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.