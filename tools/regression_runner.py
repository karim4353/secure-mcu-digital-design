#!/usr/bin/env python3
import subprocess, pathlib
ROOT = pathlib.Path(__file__).resolve().parents[1]
subprocess.run(['bash', str(ROOT/'tools'/'run_simulation.sh')])
print('Regression run complete (educational)')
