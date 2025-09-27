#!/usr/bin/env bash
set -e
# Ubuntu example setup (educational) - installs python deps
sudo apt-get update
sudo apt-get install -y python3 python3-pip git build-essential
python3 -m pip install --user -r tb/cocotb/requirements.txt
echo 'Dev env setup complete (user-level pip).'
