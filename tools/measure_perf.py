#!/usr/bin/env python3
import argparse
p = argparse.ArgumentParser()
p.add_argument('--log', required=True)
p.add_argument('--out', required=True)
args = p.parse_args()
# Educational placeholder: produce percentile latency CSV from a sample list
latencies = [10,12,11,9,20,13,10,11,10,15]
latencies.sort()
try:
    import numpy as _np
    p50 = int(_np.percentile(latencies,50))
    p90 = int(_np.percentile(latencies,90))
    p99 = int(_np.percentile(latencies,99))
except Exception:
    p50,p90,p99 = 11,15,20
with open(args.out,'w') as f:
    f.write('metric,p50,p90,p99\n')
    f.write(f'latency_cycles,{p50},{p90},{p99}\n')
print('Wrote', args.out)
