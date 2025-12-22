#!/bin/bash

PACKAGE="/opt/release_v1.0.0.tar.gz"

if [ -f "$PACKAGE" ]; then
  echo "DEV Smoke Test: PASSED"
else
  echo "DEV Smoke Test: FAILED"
  exit 1
fi
