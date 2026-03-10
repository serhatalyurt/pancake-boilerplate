#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "Installing npm dependencies..."
cd "$CLAUDE_PROJECT_DIR"
npm install

echo "Compiling TypeScript..."
npx tsc

echo "Session start hook completed successfully."
