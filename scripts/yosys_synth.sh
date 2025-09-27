#!/usr/bin/env bash
if ! command -v yosys >/dev/null 2>&1; then
  echo "yosys not found - skipping"
  exit 0
fi
yosys -p 'read_verilog rtl/*.v; flatten; synth -top top_secure_ip_baseline; write_json out/yosys_out.json'
echo 'Wrote out/yosys_out.json'
