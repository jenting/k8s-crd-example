#!/usr/bin/env bash

# Regenerates the deepcopy functions and pkg/client with the k8s.io/code-generator
# version that matches k8s.io/client-go in go.mod.

set -o errexit
set -o nounset
set -o pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

VERSION="$(go list -m -f '{{.Version}}' k8s.io/client-go)"
MODCACHE="$(go env GOMODCACHE)"
go mod download "k8s.io/code-generator@${VERSION}"

# shellcheck disable=SC1090,SC1091
source "${MODCACHE}/k8s.io/code-generator@${VERSION}/kube_codegen.sh"

kube::codegen::gen_helpers \
    --boilerplate hack/boilerplate.go.txt \
    pkg/apis

kube::codegen::gen_client \
    --with-watch \
    --output-dir pkg/client \
    --output-pkg github.com/jenting/k8s-crd-example/pkg/client \
    --boilerplate hack/boilerplate.go.txt \
    pkg/apis
