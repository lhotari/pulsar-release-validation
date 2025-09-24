#!/bin/bash
docker network create pulsar-release-validation-build-network || true
docker run -d -p 5000:5000 --name local-registry \
  -e REGISTRY_STORAGE_DELETE_ENABLED=true \
  --network pulsar-release-validation-build-network \
  registry:2