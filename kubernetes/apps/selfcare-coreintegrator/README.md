# Selfcare Core Integrator

Helm chart for **Axian Selfcare Core Integrator**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-coreintegrator-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-CoreIntegrator`  
Release name: `selfcare-coreintegrator`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-coreintegrator-secrets`  
Probes: live `/health/live` / ready `/health/ready`  
Dependencies: Confirm dependency keys in appsettings.json

## Promotion

`Axian-Selfcare-CoreIntegrator` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-coreintegrator-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-coreintegrator/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-coreintegrator "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.