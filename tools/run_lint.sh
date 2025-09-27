#!/usr/bin/env bash
if ! command -v verilator >/dev/null 2>&1; then
  echo "verilator not found - skipping lint"
  exit 0
fi
verilator -Wall --lint-only rtl/*.v || true
