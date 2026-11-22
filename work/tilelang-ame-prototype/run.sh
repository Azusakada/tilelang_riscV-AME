#!/usr/bin/env bash
set -euo pipefail
source /home/chensiyuan/tilelang-riscv-update-work/activate.sh
prototype=$(cd "$(dirname "$0")" && pwd)
cd "$prototype"
python compile_to_ame.py "$@"
