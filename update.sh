#!/bin/bash
# usage: update.sh <phase> <state> [detail]
set -e
PHASE="$1"; STATE="$2"; DETAIL="${3:-}"
cd /tmp/status
jq -n \
  --arg request_id "$REQUEST_ID" \
  --arg run_id "$GITHUB_RUN_ID" \
  --arg action "$P_ACTION" \
  --arg environment "$P_ENV" \
  --arg phase "$PHASE" \
  --arg state "$STATE" \
  --arg detail "$DETAIL" \
  --arg build_code "${BUILD_CODE:-}" \
  --arg deployment_code "${DEPLOYMENT_CODE:-}" \
  --arg updated_at "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  '{request_id:$request_id, run_id:$run_id, action:$action, environment:$environment,
    phase:$phase, state:$state, detail:$detail,
    build_code:$build_code, deployment_code:$deployment_code, updated_at:$updated_at}' > status.json
if [ ! -d .git ]; then
  git init -q -b status
  git config user.name "ccv2-deployer-bot"
  git config user.email "actions@github.com"
  git remote add origin "https://x-access-token:${GH_TOKEN}@github.com/${GITHUB_REPOSITORY}.git"
fi
git add -A
git commit -q -m "status: $PHASE/$STATE" --allow-empty
git push -qf origin HEAD:status
