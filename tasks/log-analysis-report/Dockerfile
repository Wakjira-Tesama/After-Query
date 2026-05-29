FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    bash \
    grep \
    sed \
    gawk \
    coreutils \
    tmux \
    asciinema \
    python3 \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Work around Windows path conversion: terminal-bench may use "\tmp" and "\tests".
RUN mkdir -p /\\tmp /\\tests

# Provide a shim for Windows-style test paths so bash can execute the tests.
RUN mkdir -p /app
RUN printf '%s\n' \
        '#!/bin/bash' \
        'set -euo pipefail' \
        'if [[ -x /tests/run-tests.sh ]]; then' \
        '  bash /tests/run-tests.sh' \
        'elif [[ -x "/\\tests/run-tests.sh" ]]; then' \
        '  bash "/\\tests/run-tests.sh"' \
        'else' \
        '  echo "run-tests.sh not found" >&2' \
        '  exit 1' \
        'fi' \
        > /app/testsrun-tests.sh \
    && chmod +x /app/testsrun-tests.sh

WORKDIR /app
