#!/bin/bash
set -e

IMAGE="docker.io/hanbin6157/seame_hu_app:1.0.0"
LOCAL_TAG="localhost/seame_hu_app:1.0.0"

echo "[+] Pulling image..."
podman pull $IMAGE

echo "[+] Tagging image..."
podman tag $IMAGE $LOCAL_TAG

echo "[✓] Image ready: $LOCAL_TAG"