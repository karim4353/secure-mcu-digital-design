#!/usr/bin/env python3
"""Simple requirement checker for docs/requirements_example.json"""
import json, sys, pathlib
p = pathlib.Path(__file__).resolve().parents[1] / 'docs' / 'requirements_example.json'
r = json.load(p.open())
missing = []
for req in r.get('requirements', []):
    if 'id' not in req or 'desc' not in req:
        missing.append(req)
print("Requirements file:", p)
print("Total requirements:", len(r.get('requirements', [])))
if missing:
    print("Missing fields in some requirements:", missing); sys.exit(1)
print("OK: requirements file looks complete.")