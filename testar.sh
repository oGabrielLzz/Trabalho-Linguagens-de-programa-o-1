#!/bin/sh
set -eu
cd "$(dirname "$0")"
docker compose run --rm -T smalltalk exemplo
docker compose run --rm -T kotlin exemplo
