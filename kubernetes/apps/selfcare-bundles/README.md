# Selfcare Bundles

Helm chart for **Axian Selfcare Bundles**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-bundles-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-Bundles`  
Release name: `selfcare-bundles`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-bundles-secrets`  
Probes: live `/health` / ready `/health`  
Dependencies: Confirm Redis/DB keys in appsettings.json

## Promotion

`Axian-Selfcare-Bundles` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-bundles-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-bundles/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-bundles "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.