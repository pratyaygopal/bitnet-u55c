# U55C validation

Validated on December 2–3, 2026. The acceptance target is simulation and
out-of-context synthesis for `xcu55c-fsvh2892-2L-e`, without a physical card.
Machine-readable receipts and logs are in [results/u55c-port](results/u55c-port).
The [index](results/u55c-port/index.json) binds the collected artifacts to hashes;
each numerical/controller receipt records the sources it actually exercised.

## Completed functional checks

| Check | Result |
| --- | --- |
| Complete RTL inference | All 30 layers; 76,800 layer-output BF16 values, 2,560 final-normalization values and 38,400 populated KV values match the pinned CPU reference |
| Vocabulary head and generation | All 128,256 rows evaluated; winning token `11` and BF16 logit `0x4130` match the reference; token FIFO and IRQ acknowledgment checked |
| Resident layer through U55C wrapper | 20 commands; 126 checked stages; 434,560 BF16 intermediate values; five-token cache progression, command conflicts, invalid descriptors, AXI faults and recovery |
| Four-port ternary DMA | 58 commands; CPU-reference row sums, shared quantization, padding, canaries, bounds, stalls, faults and reset |
| Public control | AXI-Lite byte strobes, IRQs, memory diagnostics, matvec/vector/attention/head/generation checks and 39 arithmetic packets |
| Address translation | 10,012 cases, including aperture endpoints and 512 MiB boundaries |
| Decoder and generation controllers | 140 decoder commands plus detailed layer-path checks; 23 generation commands with a 32-token bounded context and behavioral arithmetic peers |
| Synthesized quantizer | 134,134 independent comparisons, including 111,360 real-checkpoint activation elements; ROM initialization, signs, invalid inputs, stalls and reset |
| Model packing | All 542 tensors, including 2,084,044,800 ternary projection weights, checked against the pinned checkpoint |
| Python unit suite | 111 tests run; 108 passed, 3 optional chat/tokenizer tests skipped |

The full-model test uses **one BOS prompt token (`128000`) and generates one
token**. Every layer executes real arithmetic and DMA against the entire packed
checkpoint in shared, non-aliasing memory. No decoder or head responses are
stubbed in this test. All vocabulary rows are processed, but the full-model test
compares the head's winner and winning logit rather than every vocabulary logit.
Separate numerical/control tests cover captured logits and fault behavior.

The final full-model acceptance run used Verilator 5.020; the layer, control,
DMA, controller and synthesized-quantizer regressions used XSim 2026.1. The
independent oracle uses pinned upstream BitNet definitions, CPU PyTorch
2.8.0+cpu and NumPy 2.4.3. The CPU trace also compares causal-batch and streamed
execution through all 30 layers for five teacher-forced tokens.

Checkpoint SHA-256:
`8143ae115ed6babe5e5ada8fb8c5b769d8f417802b2db042ad98b4f7ed73975b`.
Packed image SHA-256:
`757310a0169c55a4c42ab3ba96cb7a098cb6be8e4afc6df25d92c39057a6008e`.

## Synthesis

Vivado 2025.1 on EWS synthesized the complete `bitnet_u55c` top with
`GROUP_HEADS=2`, `MVM_PORTS=4`, `SHARED_QUANT=1`, and a 5 ns clock constraint.
No unresolved black boxes remain. The output is an OOC checkpoint, with these
resources in the final RTL configuration:

| Resource | Used | Device utilization |
| --- | ---: | ---: |
| LUTs | 94,951 | 7.28% |
| Registers | 76,392 | 2.93% |
| Block RAM tiles | 136.5 | 6.77% |
| DSPs | 614 | 6.80% |

Synthesis-estimated setup slack is **+1.599 ns** and hold slack **+0.020 ns**.
There are no DRC errors; DSP pipelining recommendations remain. These estimates
do not establish routed timing closure or account for a PCIe/HBM platform shell.
The DCP and full local build outputs are under `build/u55c_synth/`.

## Corrections made during the port

The post-synthesis numerical check exposed a Vivado 2025.1 incompatibility with
copying ROM values from an initialized temporary array. The original RTL passed
simulation while its synthesized quantizer returned zero coefficients. Direct
loads from generated main/floor ROM files fix this without changing coefficient
values or the arithmetic algorithm. The failing before-fix log is retained
separately as [historical diagnostic evidence](results/u55c-port/rom-initialization-before.log).

An equivalent FP32 packed-struct assignment was expanded into field assignments
for Verilator 5.020 compatibility. The inherited control test now waits for
asynchronous completion and checks the current four-port LM-head partitioning.
Synthesis uses private ROM copies under `build/`, protecting tracked inputs from
Vivado's working-directory cleanup. Source checksums are checked after the runs.

## Scope remaining for a physical card

The EWS hardware link produced a U55C image for the AMD PCIe/HBM shell. Physical card loading, host-side inference and throughput measurements are pending. See the [hardware image and routed timing](../README.md#routed-timing-and-clocks) for the link results.

The fresh repository derives from Kria upstream commit
`d50e33560a4e563f26703d498719b49a73a49f45`. Historical results elsewhere under
`docs/results` belong to that upstream Kria project, not this U55C port.
