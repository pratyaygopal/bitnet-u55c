#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
mode=${1:-image}
case "$mode" in
    xo|image) [[ $# -le 1 ]] || exit 2 ;;
    link) [[ $# == 2 ]] || { echo "Usage: $0 link /path/to/bitnet_xrt.xo" >&2; exit 2; }
          xo=$(realpath -e "$2") ;;
    *) echo "Usage: $0 {xo|image|link /path/to/bitnet_xrt.xo}" >&2; exit 2 ;;
esac

if [[ "$mode" != xo ]]; then
    platform=$(realpath -e "${PLATFORM:?Set PLATFORM to the U55C development .xpfm}")
fi
build=${U55C_XRT_BUILD:-$root/build/u55c_xrt}
mkdir -p "$build"
work=$(mktemp -d "$(realpath "$build")/run.XXXXXX")
cd "$work"
echo "Build directory: $work"

if [[ "$mode" != link ]]; then
    mkdir package repair
    (
        cd package
        python3 "$root/tools/u55c_xrt_wrapper.py" bitnet_xrt.v
        vivado -mode batch -nojournal -source "$root/scripts/u55c_xo.tcl"
    )
    (
        cd repair
        unzip -q ../package/bitnet_xrt.xo
        cp "$root/boards/u55c/bitnet_xrt.xml" kernel.xml
        vivado -mode batch -nojournal -source "$root/scripts/u55c_repair_xo.tcl"
    )
    xo="$work/repair/bitnet_xrt.xo"
    echo "Packaged kernel: $xo"
fi
if [[ "$mode" == xo ]]; then exit 0; fi

platforminfo -p "$platform" > platforminfo.log
unzip -q "$(dirname "$platform")/hw/hw.xsa" 'iprepo/ipdefs/other_ipdefs/*'
v++ -l -t hw --platform "$platform" --config "$root/boards/u55c/xrt.cfg" \
    --vivado.prop "run.impl_1.STEPS.OPT_DESIGN.TCL.PRE=$root/scripts/u55c_kernel_clock.tcl" \
    --user_ip_repo_paths "$work/iprepo/ipdefs/other_ipdefs" \
    -o bitnet.xclbin "$xo" 2>&1 | tee link.log
xclbinutil --info --input bitnet.xclbin > xclbin-info.log
python3 "$root/tools/check_u55c_timing.py" \
    _x/reports/link/imp/impl_1_hw_bb_locked_timing_summary_routed.rpt \
    xclbin-info.log "$root/boards/u55c/xrt.cfg"
sha256sum bitnet.xclbin | tee bitnet.xclbin.sha256
