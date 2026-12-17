#!/bin/sh
set -eu

go get "k8s.io/api/...@${VERSION:-latest}"
exec generator k8s.io/api/...
