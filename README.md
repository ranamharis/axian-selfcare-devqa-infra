# axian-selfcare-devqa-infra

GitOps **monorepo** for all Axian Selfcare DevQA workloads. Argo CD reconciles
each chart onto namespace `yas-tz-yasapp-dev`.

`
kubernetes/
  apps/
    selfcare-notification/chart/
    selfcare-account/chart/
    selfcare-identity/chart/
    ...
  argocd/
    projects/devqa.yaml              # AppProject: selfcare-devqa
    applications/devqa/
      selfcare-notification.yaml
      selfcare-account.yaml
      ...
.github/workflows/helm-ci.yml        # lints/templates every chart
`

## How it works

`
PR merged in Axian-Selfcare-<Service> (branch CICD)
      │
      ▼
cd.yml  build image ──▶ ECR (immutable tag <sha>-<run>-<attempt>)
      │
      ├─ updates ONLY that service's values-devqa.yaml image.tag
      ├─ helm lint + helm template for THAT chart
      └─ commits to THIS repo, branch dev
                                     │
                                     ▼
                    Argo CD Application selfcare-<slug>-devqa
                    (path: kubernetes/apps/selfcare-<slug>/chart)
                                     │
                                     ▼
                         namespace yas-tz-yasapp-dev
`

- **One Git repo**, many charts, many Argo Applications.
- Each application pipeline never holds Kubernetes credentials.
- Promotions can race on `dev` — CD must retry fetch/rebase/push (same as Notification).
- Rollback = `git revert` of the promotion commit for that service.

## Services

| Service | Chart / release | App repo | ECR repository |
| --- | --- | --- | --- |
| Notification | `selfcare-notification` | `Axian-Selfcare-Notification` | `axian/selfcare-notification-service-dev` |
| Account | `selfcare-account` | `Axian-Selfcare-Account` | `axian/selfcare-account-service-dev` |
| Airtime | `selfcare-airtime` | `Axian-Selfcare-Airtime` | `axian/selfcare-airtime-service-dev` |
| Audit Logs | `selfcare-auditlogs` | `Axian-Selfcare-AuditLogs` | `axian/selfcare-auditlogs-service-dev` |
| Bundles | `selfcare-bundles` | `Axian-Selfcare-Bundles` | `axian/selfcare-bundles-service-dev` |
| Configuration | `selfcare-configuration` | `Axian-Selfcare-Configuration` | `axian/selfcare-configuration-service-dev` |
| Core Integrator | `selfcare-coreintegrator` | `Axian-Selfcare-CoreIntegrator` | `axian/selfcare-coreintegrator-service-dev` |
| External Subscription | `selfcare-externalsubscription` | `Axian-Selfcare-ExternalSubscription` | `axian/selfcare-externalsubscription-service-dev` |
| Identity | `selfcare-identity` | `Axian-Selfcare-Identity` | `axian/selfcare-identity-service-dev` |
| Reward Referral | `selfcare-rewardreferral` | `Axian-Selfcare-RewardReferral` | `axian/selfcare-rewardreferral-service-dev` |
| Schedular | `selfcare-schedular` | `Axian-Selfcare-Schedular` | `axian/selfcare-schedular-service-dev` |
| Session | `selfcare-session` | `Axian-Selfcare-Session` | `axian/selfcare-session-service-dev` |

## Ownership

- **Terraform** (`axian-telecom-devqa-infra`): EKS, IAM, ECR, namespaces.
- **This repo**: Helm charts + Argo CD Applications/Project.
- **Each app `cd.yml`**: image build, Helm validation, `image.tag` commit.
- **Argo CD**: reconcile Git → cluster.

## Branches

`dev` is the DevQA promotion target (`targetRevision` for every Application).
Protect it; allow the promotion GitHub App(s) to push.

## Validation

``bash
# example: notification
CHART=kubernetes/apps/selfcare-notification/chart
helm lint "$CHART" -f "$CHART/values-devqa.yaml"
helm template selfcare-notification "$CHART" \
  --namespace yas-tz-yasapp-dev -f "$CHART/values-devqa.yaml"
``

Helm CI runs the same checks for **all** charts on every PR.

## Notes

- The older standalone `axian-selfcare-notification-devqa-infra` can be retired
  after this monorepo is the source of truth and Argo Applications are pointed here.
- Secret values are never committed. Create `axian-selfcare-<slug>-secrets`
  out-of-band (see each app README).