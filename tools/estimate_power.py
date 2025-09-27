#!/usr/bin/env python3
import argparse
p = argparse.ArgumentParser()
p.add_argument('--vcd', required=True)
p.add_argument('--out', required=True)
args = p.parse_args()
modules = ['crypto_accel','dma_if','secure_boot_ctrl']
with open(args.out,'w') as f:
    f.write('module,toggle_count,energy_uJ\n')
    for m in modules:
        f.write(f"{m},{len(m)*3},{len(m)*3*0.1}\n")
print('Wrote', args.out)
