#!/bin/bash
set -euo pipefail
docker network create pulsar-release-validation-build-network || true
docker buildx create --name pulsar-release-validation --driver docker-container --bootstrap \
    --driver-opt network=pulsar-release-validation-build-network \
    --buildkitd-config buildkitd.toml
