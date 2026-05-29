#!/bin/bash
set -euo pipefail

LOG_FILE="/app/logs/app.log"
OUTPUT_DIR="/app/output"
REPORT_FILE="${OUTPUT_DIR}/report.txt"

mkdir -p "${OUTPUT_DIR}"

ERROR_COUNT=$(grep -c "ERROR" "${LOG_FILE}")
WARNING_COUNT=$(grep -c "WARNING" "${LOG_FILE}")

UNIQUE_IPS=$(awk '{print $NF}' "${LOG_FILE}" | sort -u | paste -sd "," -)

{
  echo "ERROR_COUNT=${ERROR_COUNT}"
  echo "WARNING_COUNT=${WARNING_COUNT}"
  echo "UNIQUE_IPS=${UNIQUE_IPS}"
} > "${REPORT_FILE}"
