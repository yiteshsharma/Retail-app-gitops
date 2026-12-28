#!/bin/bash

set -euo pipefail

GITOPS_REPO_URL="${GITOPS_REPO_URL:-https://github.com/yiteshsharma/Retail-app-gitops.git}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFEST="${SCRIPT_DIR}/argocd/applicationset-retail-microservices.yaml"

sed "s|repoURL: '{{.repoURL}}'|repoURL: '${GITOPS_REPO_URL}'|" "${MANIFEST}" | kubectl apply -f -

kubectl -n argocd get applicationset retail-microservices
