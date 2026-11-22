#!/usr/bin/env bash
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
here=$(cd "$(dirname "$0")" && pwd)
cd "$here"
variant=$1
if [[ "$variant" == patched ]]; then
    export PYTHONPATH="$here/isolated:$PYTHONPATH"
    export LD_LIBRARY_PATH="$here/isolated/build/lib:$LD_LIBRARY_PATH"
elif [[ "$variant" != original ]]; then
    exit 2
fi
mkdir -p "results/$variant"
set +e
python -m pytest -q test_engram_prefetch_regression.py --junitxml="results/$variant/regression.xml" >"results/$variant/regression.log" 2>&1
reg_status=$?
set -e
echo "$reg_status" >"results/$variant/regression.status"
python -u compare_compilers.py "$variant"
