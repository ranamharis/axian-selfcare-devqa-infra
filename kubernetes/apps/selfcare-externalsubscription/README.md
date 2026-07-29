# Selfcare External Subscription

Helm chart for **Axian Selfcare External Subscription**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-externalsubscription-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-ExternalSubscription`  
Release name: `selfcare-externalsubscription`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-externalsubscription-secrets`  
Probes: live `/health/live` / ready `/health/ready`  
Dependencies: Confirm health endpoints and secret keys

## Promotion

`Axian-Selfcare-ExternalSubscription` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-externalsubscription-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-externalsubscription/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-externalsubscription "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.