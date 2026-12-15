# BitNet RTL for Alveo U55C

[Download the U55C hardware image](https://raw.githubusercontent.com/pratyaygopal/bitnet-u55c/timing-closure-200mhz/artifacts/u55c/bitnet.xclbin). This is a Vitis 2025.1 hardware build of the RC7 inference core for `microsoft/bitnet-b1.58-2B-4T`. It implements all 30 decoder layers, KV-cache control, BF16 arithmetic, radix-3 ternary projections, the vocabulary head, argmax and generation scheduling. Physical U55C loading and inference testing are pending.

| Image property | Verified value |
| --- | --- |
| Development platform | `xilinx_u55c_gen3x16_xdma_3_202210_1` |
| Kernel and compute unit | `bitnet_xrt` and `bitnet_xrt_1` |
| Host interface | User-managed, 64 KiB AXI-Lite register space at CU base `0x800000` |
| Memory | Four 128-bit AXI masters, each connected to `HBM[0:3]` |
| File size | 50,456,471 bytes |
| SHA-256 | `a52ef3ccb94a89d73b4a7000322f9e21c112231117739eb6d7a957398bb82a61` |

Verify the downloaded image from the repository root with `(cd artifacts/u55c && sha256sum -c bitnet.xclbin.sha256)`. XRT's inspection utility also reports the installed shell interface the image expects. [Image metadata](artifacts/u55c/reports/xclbin-info.log)

The timing-closed image is on EWS at `/home/pratyay2/fpga_bitnet_u55c/build/timing-200MHz-5ns.2b53nz/bitnet.xclbin`.

## Routed timing and clocks

Vivado routed the kernel clock at **200 MHz** (5.000 ns). The finished image reports **200 MHz** for `DATA_CLK` and for both the requested and achieved frequency of `ulp_ucs_aclk_kernel_00`. [Image metadata](artifacts/u55c/reports/xclbin-info.log)

| Post-route check | Worst slack | Total negative slack | Failing / analyzed endpoints |
| --- | ---: | ---: | ---: |
| Setup | +0.003 ns | 0.000 ns | 0 / 787,075 |
| Hold | +0.009 ns | 0.000 ns | 0 / 785,142 |
| Pulse width | 0.000 ns | 0.000 ns | 0 / 282,191 |

Within the kernel clock domain, setup slack was **+0.258 ns** and hold slack was **+0.010 ns**. The table includes the platform shell. [Routed timing](artifacts/u55c/reports/impl_1_hw_bb_locked_timing_summary_routed.rpt) · [Routed utilization](artifacts/u55c/reports/impl_1_full_util_routed.rpt)

The link requests 200 MHz on scalable clock 0. A Vivado pre-optimization hook applies the 5 ns constraint at the clock generator’s output using the shell’s 100 MHz reference. The build script checks the final routed report against the clocks reported by the packaged image. [Link configuration](boards/u55c/xrt.cfg) · [Clock constraint](scripts/u55c_kernel_clock.tcl) · [Timing check](tools/check_u55c_timing.py)

## Rebuild on EWS

The published RTL comes from U55C port commit `eda709e2a60ed99543e120b6eed2b2d313b17800`. On EWS, run the following from the repository root. The module supplies the tools, and the settings scripts set the environment variables required by the hardware linker.

```bash
module load xilinx/2025.1
source /software/xilinx-2025.1/2025.1/Vivado/settings64.sh
source /software/xilinx-2025.1/2025.1/Vitis/settings64.sh
```

Set `PLATFORM` to the absolute path of the development platform's `.xpfm`. The matching AMD development package is `xilinx-u55c-gen3x16-xdma-3-202210-1-dev_1-3514517_all.deb` (SHA-256 `6a3e45f290d64ebe0fc188d197ae430bd1baf5e6b4129f4fd55e0d82c715bdae`). To extract it in your account, place the downloaded package in the repository root and run the following. [AMD U55C development platform](https://www.amd.com/en/support/downloads/alveo-downloads.html/accelerators/alveo/u55c.html)

```bash
pkg=xilinx-u55c-gen3x16-xdma-3-202210-1-dev_1-3514517_all.deb
platform_name=xilinx_u55c_gen3x16_xdma_3_202210_1
mkdir -p build/platform
ar p "$pkg" data.tar.xz | tar -xJf - -C build/platform
export PLATFORM="$PWD/build/platform/opt/xilinx/platforms/$platform_name/$platform_name.xpfm"
platforminfo -p "$PLATFORM"
```

To reproduce the link with the exact kernel object used for the published image, run the following command.

```bash
scripts/u55c_xrt.sh link artifacts/u55c/bitnet_xrt.xo
```

To regenerate the wrapper and kernel object from RTL and link them into a new image, run `scripts/u55c_xrt.sh image`. Use `scripts/u55c_xrt.sh xo` for packaging alone. Each invocation prints its own build directory under `build/u55c_xrt/`. Hardware links write `bitnet.xclbin`, its checksum, the link log, and the output from `xclbinutil --info` there. The recorded EWS hardware link took 2h 2m 20s. Rebuilds can have different metadata and hashes.

The original kernel package omitted the AXI-Lite slave from `kernel.xml` and contained two overlapping control address blocks. The packaging repair retains one register block and declares the slave explicitly. All 67 packaged RTL and initialization source files match the initial package byte-for-byte. The link gives precedence to the clock-adapter definitions under `iprepo/ipdefs/other_ipdefs` in AMD's own hardware platform archive. [Original kernel object](artifacts/u55c/bitnet_xrt.original.xo) · [Linked kernel object](artifacts/u55c/bitnet_xrt.xo) · [EWS build evidence](artifacts/u55c/reports)

## Setup and verification

Use Python 3.11 or newer and a Vivado installation with XSim. Synthesis also
requires device support and a valid license for U55C. No installer or global
environment changes are performed by these scripts.

```bash
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
export VIVADO_BIN=/path/to/selected/Vivado/bin
scripts/u55c.sh smoke
scripts/u55c.sh controllers
scripts/u55c.sh synth
scripts/u55c.sh project  # creates build/u55c_project/bitnet_u55c.xpr
```

On EWS, `module load xilinx/2025.1` provides a licensed synthesis tool. If EWS's
default Python is older than 3.11, the synthesis Tcl can run directly without
Python, using the checked-in generated files:

```bash
mkdir -p build/u55c_synth
vivado -mode batch -nojournal -log build/u55c_synth/vivado.log \
  -source scripts/u55c_synth.tcl
```

For numerical simulation using the real, hash-pinned checkpoint:

```bash
.venv/bin/pip install --index-url https://download.pytorch.org/whl/cpu -r requirements-reference.txt
.venv/bin/python -m tools.fetch_model
.venv/bin/python -m tools.fetch_reference
.venv/bin/python -m tools.pack_model
.venv/bin/python -m tools.verify_model
.venv/bin/python -m tools.layer_reference --output build/reference/layer0_norm
scripts/u55c.sh layer
.venv/bin/python -m tools.model_reference
# Full model using Verilator 5.020 + g++:
scripts/u55c.sh inference --backend verilator
# Alternatively, use the slower XSim backend: scripts/u55c.sh inference
```

The downloads are about 1.2 GB for the checkpoint plus CPU PyTorch. Model images,
fixtures, virtual environments and generated Vivado files remain ignored by Git.
The full `inference` run uses a non-aliasing 2 GiB simulated memory and a 2.1 GiB
hex fixture. Plan for at least 16 GiB of host RAM, several GiB of free disk and
tens of minutes of simulation. It checks the first prompt token in the reference
trace (BOS by default), producing one token; it is not a long-context benchmark.
The arithmetic oracle uses selected, hash-verified upstream BitNet definitions
with CPU PyTorch 2.8.0; it does not execute arbitrary Hugging Face model code.

## What the tests establish

| Suite | Coverage |
| --- | --- |
| `smoke` | HBM address boundaries/random offsets; AXI-Lite control, IRQ, DMA backpressure and faults; ternary matvec with four DMA ports and shared quantization |
| `layer` | Actual U55C top, all four ports sharing a physical-address memory model, real layer-0 checkpoint weights, five tokens, every BF16 intermediate across 18 stages, cache, IRQ and injected AXI failures |
| `controllers` | All-layer decoder scheduling and generation state transitions with behavioral arithmetic peers; these are not end-to-end numerical inference tests |
| `inference` | One prompt token through all 30 actual RTL layers, final normalization, all 128,256 vocabulary rows and autonomous token generation; compares each layer output, every populated KV entry, final hidden state, winning logit and output token against the CPU reference |
| `synth` | Complete U55C inference core, no unresolved black boxes, resource and estimated timing reports, reusable OOC DCP |

Logs and source-hashed receipts are under `build/u55c_verification/`; the numerical
layer's detailed receipt is under `build/layer_control_dma_sim-group2-mvm4-shared-u55c/`.
Synthesis outputs are under `build/u55c_synth/`. The simulation and out-of-context synthesis results are recorded in the
[validation report](docs/U55C_VALIDATION.md). The linked hardware image has its
own [post-route timing results](#routed-timing-and-clocks).

## Interface and memory contract

The top is `rtl/bitnet_u55c.sv`, with `clk`, synchronous active-low `resetn`,
64 KiB AXI-Lite control, level IRQ, and four 128-bit AXI4 memory masters.
Default parameters retain RC7's two grouped attention heads, four projection
ports and shared quantizer. No Zynq PS block is instantiated.

The logical 2 GiB core window `[0x800000000, 0x880000000)` maps to physical HBM
`[0, 0x80000000)`. The logical addresses in register descriptors remain unchanged;
host model uploads must use physical HBM offsets. All four ports require coherent
access to the **same** window. Giving each port an independent HBM bank breaks
shared model/scratch/cache semantics. Vendor width conversion, clock crossing
and bank interconnect are supplied by the linked U55C platform.

The U55C has 16 GB HBM across 32 pseudo-channels; this conservative port uses a
2 GiB shared window and does not claim to exploit the card's full bandwidth.
See [AMD U55C specifications](https://docs.amd.com/r/en-US/ds978-u55c/Product-Details)
and [AMD HBM configuration](https://docs.amd.com/r/2026.1-English/ug1700-vitis-accelerated-data-center/HBM-Configuration-and-Use).

`boards/u55c/memory.json` is the U55C configuration. Regenerate checked-in outputs
with `.venv/bin/python -m tools.gen_u55c`; CI-style checking uses `--check`.
The source manifest includes every RC7 arithmetic and parallel DMA engine.
Retargeting the fixed 200 MHz profile requires changing the Tcl/XDC together;
the generator rejects a configuration that would silently disagree with them.

The port also fixes a Vivado 2025.1 ROM-initialization incompatibility: coefficient
arrays are loaded directly from generated files instead of copied from another
initialized array. The coefficients and quantization algorithm are unchanged.
`scripts/u55c_quant_netlist.tcl` and `tools.sim_u55c_quant_netlist` reproduce the
post-synthesis quantizer check. FP32 FMA uses equivalent explicit field assignments
so the same arithmetic also compiles with Verilator 5.020.

## Provenance and legacy files

This is an independent Git repository exported from
`git@github.com:kyleStadler1/fpga_transformer.git` at
`d50e33560a4e563f26703d498719b49a73a49f45` (RC7 exp2).
See [upstream README](docs/UPSTREAM_KRIA_README.md) for historical Kria evidence.
The original repository and Vivado installations are unchanged.

The inherited `ps/`, `boards/kv260/`, `chat.sh`, `tools/board_*`, and original
build/deploy scripts target Kria Linux/UIO and are retained as reference. They are
not U55C host drivers or U55C acceptance commands. Use `scripts/u55c.sh` for simulation and out-of-context synthesis, and
`scripts/u55c_xrt.sh` for hardware image builds. Model licensing is preserved in `model/LICENSE`; upstream source attribution
and third-party notices are retained.
