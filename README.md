# ccv2-deployer

Guarded deployment pipeline for SAP Commerce Cloud (CCv2) — **lower environments only**.

- Allowed environments: `d1`, `d2`, `s1`, `s2`. Production is not an option anywhere in this repo.
- `s2` deployments require an explicit `confirm_s2: "YES"` in the request.
- CCv2 credentials (technical user, no production role) live only in GitHub Actions Secrets.

## How it works
1. A change pushed to `ops/request.json` triggers `.github/workflows/deploy.yml`.
2. The workflow validates the request (allowlist guard), authenticates against CCv2,
   creates the build and/or deployment, and polls until completion.
3. Live progress is force-pushed to the `status` branch as `status.json`.

Manual runs are also possible from the Actions tab (workflow_dispatch) — including from the GitHub mobile app.

## Required secrets (Settings → Secrets and variables → Actions)
- `CCV2_AUTH_URL` — OAuth token endpoint of the technical user
- `CCV2_CLIENT_ID`
- `CCV2_CLIENT_SECRET`
- `CCV2_RESOURCE` — resource identifier of the technical user (required for token requests)
- `CCV2_SUBSCRIPTION_ID`
