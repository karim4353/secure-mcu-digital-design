#!/usr/bin/env python3
"""Render a simple ASCII diagram from design/microarch_spec.yaml"""
import yaml, pathlib
p = pathlib.Path(__file__).resolve().parents[1] / 'design' / 'microarch_spec.yaml'
doc = yaml.safe_load(p.read_text())
out = []
out.append('Top-level Microarchitecture:')
for m in doc.get('modules', []):
    out.append(f"- {m['name']} ({m.get('type','')})")
print('\n'.join(out))
# Note: this script is intentionally small and educational.
