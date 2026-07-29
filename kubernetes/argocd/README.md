# Argo CD bootstrap (Selfcare monorepo)

These manifests are declarative only. Committing them does not install Argo CD
or apply Applications.

## Repository authentication

Private repo read-only GitHub App:

- Repository: `AxianGroupSF/axian-selfcare-devqa-infra`
- Permission: Contents — read-only
- Separate **writer** Apps (or one shared writer) are used by each application's
  `cd.yml` to push `image.tag` updates to branch `dev`

``bash
argocd repo add https://github.com/AxianGroupSF/axian-selfcare-devqa-infra.git \
  --github-app-id <ARGOCD_READER_APP_ID> \
  --github-app-installation-id <ARGOCD_READER_INSTALLATION_ID> \
  --github-app-private-key-path <SECURE_LOCAL_KEY_PATH>
``

## Bootstrap order

1. Configure read-only repo credential for this monorepo.
2. Apply `projects/devqa.yaml` (project name: `selfcare-devqa`).
3. Create each service Secret in `yas-tz-yasapp-dev` (see each app README).
4. `helm template` / diff each chart against live resources.
5. Apply Applications under `applications/devqa/` one at a time after approval.
6. Observe sync health per Application.

Automated sync/prune/selfHeal are enabled — applying an Application starts adoption.

`CreateNamespace=false`. Namespace `yas-tz-yasapp-dev` is owned by Terraform
in `axian-telecom-devqa-infra`.