#!/bin/bash
set -e

mkdir -p artifacts
mkdir -p artifacts/fs_root

./scripts/pull_image.sh
./scripts/sbom.sh
./scripts/cve_scan.sh
./scripts/license_scan.sh
./scripts/fs_scan.sh

echo "[✓] All static analysis completed!"
