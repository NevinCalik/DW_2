#!/bin/bash
set -e
cd "$(dirname "$0")"
docker build -t missing-manual .
docker rm -f missing-manual-container 2>/dev/null || true
docker run -d --name missing-manual-container -p 8888:80 missing-manual
echo "De site draait op http://localhost:8888/"
