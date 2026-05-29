#!/bin/bash
set -euo pipefail

if [[ -x /app/run-tests.sh ]]; then
  bash /app/run-tests.sh
elif [[ -x /tests/run-tests.sh ]]; then
  bash /tests/run-tests.sh
elif [[ -x "/\\tests/run-tests.sh" ]]; then
  bash "/\\tests/run-tests.sh"
else
  echo "run-tests.sh not found" >&2
  exit 1
fi
