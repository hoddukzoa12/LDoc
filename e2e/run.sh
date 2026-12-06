#!/usr/bin/env bash
# Runs on Linux with the packages in e2e/Dockerfile: install, build, serve the build, drive it, check the texts.
#   bash e2e/run.sh smoke|film|scenario2|parse|ime ...
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf e2e-out
mkdir e2e-out
pnpm install --prefer-offline --reporter=silent
pnpm exec vite build --logLevel error
pnpm exec vite preview --port 5180 --strictPort --host 127.0.0.1 > e2e-out/preview.log 2>&1 &
preview=$!
trap 'kill $preview 2>/dev/null || true' EXIT
for _ in $(seq 50); do curl -sf http://127.0.0.1:5180/ >/dev/null && break; sleep 0.2; done
for mode in "${@:-smoke}"; do
  xvfb-run -a -s '-screen 0 1360x1000x24' node e2e/drive.mjs "$mode"
done
node e2e/check.mjs
