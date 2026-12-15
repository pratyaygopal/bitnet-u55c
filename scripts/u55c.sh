#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"
python=${U55C_PYTHON:-$root/.venv/bin/python}
if [[ ! -x "$python" ]]; then python=python3; fi
if [[ -z ${VIVADO_BIN:-} ]]; then
    if command -v vivado >/dev/null; then
        VIVADO_BIN=$(dirname -- "$(command -v vivado)")
    else
        echo 'Load the Xilinx module or set VIVADO_BIN to the selected Vivado bin directory.' >&2
        exit 2
    fi
fi
export VIVADO_BIN
suite=${1:-smoke}
case "$suite" in
    smoke|layer|controllers) exec "$python" -m tools.u55c_verify --suite "$suite" ;;
    inference) shift; exec "$python" -m tools.sim_u55c_inference "$@" ;;
    project)
        "$python" -m tools.gen_u55c --check
        exec "$VIVADO_BIN/vivado" -mode batch -nojournal -source scripts/u55c_project.tcl ;;
    synth)
        "$python" -m tools.gen_u55c --check
        mkdir -p build/u55c_synth
        # A stale success record must never survive a failed rerun.
        "$python" -c 'from pathlib import Path; Path("build/u55c_synth/result.json").unlink(missing_ok=True)'
        exec "$VIVADO_BIN/vivado" -mode batch -nojournal -log build/u55c_synth/vivado.log -source scripts/u55c_synth.tcl ;;
    *) echo 'Usage: scripts/u55c.sh {smoke|layer|controllers|inference|project|synth}' >&2; exit 2 ;;
esac
