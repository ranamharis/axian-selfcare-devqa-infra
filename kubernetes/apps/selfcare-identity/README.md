# Selfcare Identity

Helm chart for **Axian Selfcare Identity**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-identity-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-Identity`  
Release name: `selfcare-identity`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-identity-secrets`  
Probes: live `/health` / ready `/health`  
Dependencies: Postgres (Identity DB), JWT secrets

## Promotion

`Axian-Selfcare-Identity` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-identity-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-identity/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-identity "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.