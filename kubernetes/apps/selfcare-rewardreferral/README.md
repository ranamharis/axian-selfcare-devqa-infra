# Selfcare Reward Referral

Helm chart for **Axian Selfcare Reward Referral**. Lives in the shared GitOps
monorepo `axian-selfcare-devqa-infra`. Argo CD Application
`selfcare-rewardreferral-devqa` renders `values-devqa.yaml`.

Application repo: `Axian-Selfcare-RewardReferral`  
Release name: `selfcare-rewardreferral`  
Namespace: `yas-tz-yasapp-dev`  
Secret (out-of-band): `axian-selfcare-rewardreferral-secrets`  
Probes: live `/health` / ready `/health`  
Dependencies: Postgres, Redis, RabbitMQ

## Promotion

`Axian-Selfcare-RewardReferral` `cd.yml` must:
1. Push an immutable image to `axian/selfcare-rewardreferral-service-dev`
2. Update only `image.tag` in this chart's `values-devqa.yaml`
3. `helm lint` + `helm template` before committing to branch `dev` of this monorepo

## Validate

``bash
CHART=kubernetes/apps/selfcare-rewardreferral/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-rewardreferral "$CHART" --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Confirm Secret key names against `appsettings.json` before first sync.