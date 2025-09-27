#!/usr/bin/env python3
import csv, pathlib
ROOT = pathlib.Path(__file__).resolve().parents[2]
trace = ROOT/'docs'/'safety'/'requirements_traceability_matrix.csv'
out = ROOT/'verification'/'auto_validation'/'trace_report.txt'
with open(trace) as f, open(out,'w') as o:
    o.write('Traceability Report (educational)\n')
    for line in f:
        o.write(line)
print('Wrote', out)
