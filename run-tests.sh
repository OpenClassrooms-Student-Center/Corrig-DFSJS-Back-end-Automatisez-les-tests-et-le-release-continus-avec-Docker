#!/usr/bin/env bash
set -euo pipefail

RESULTS_DIR="test-results"

rm -rf "$RESULTS_DIR"
mkdir -p "$RESULTS_DIR"

if [ ! -d "node_modules" ]; then
  echo "Installing dependencies..."
  npm ci
fi

if [ -f "vite.config.ts" ] || [ -f "vite.config.js" ]; then
  PROJECT_TYPE="react"
elif [ -f "nest-cli.json" ]; then
  PROJECT_TYPE="nestjs"
else
  echo "Unknown project type" >&2
  exit 1
fi

echo "Detected project type: $PROJECT_TYPE"

JEST_JUNIT_OUTPUT_DIR="$RESULTS_DIR" \
JEST_JUNIT_OUTPUT_NAME="junit.xml" \
npx jest --ci --reporters=default --reporters=jest-junit

echo "Tests completed. Report available in $RESULTS_DIR/junit.xml"
