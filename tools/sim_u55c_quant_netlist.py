"""Verify the synthesized U55C quantizer, including inferred ROM contents."""
import json
import os
from pathlib import Path
import subprocess
from tools.fetch_model import sha256
from tools.model_spec import ROOT
from tools.sim_quant import generate


def main():
    out=ROOT/'build/u55c_quant_netlist'
    netlist=out/'quant_funcsim.v'
    if not netlist.exists(): raise SystemExit('Run scripts/u55c_quant_netlist.tcl with U55C-licensed Vivado first')
    binary=Path(os.environ['VIVADO_BIN'])
    metadata=generate(out,reference=ROOT/'build/reference/layer0_norm')
    # Deterministic sampling across the exhaustive operand sweep, plus every
    # real-checkpoint vector and explicit invalid operand at the end.
    vector=out/'quant_vectors.hex'
    lines=vector.read_text().splitlines()
    tail=metadata['reference_elements']+8
    sampled=lines[:-tail:97]+lines[-tail:]
    vector.write_text('\n'.join(sampled)+'\n')
    tb=ROOT/'tests/bf16_quant_tb.sv'
    # The FPGA GSR is asserted for 100 ns at simulation startup. Hold the
    # external reset until it releases before feeding the functional netlist.
    content=tb.read_text().replace('repeat(3)', 'repeat(30)').replace('repeat (3)', 'repeat (30)')
    (out/tb.name).write_text(content)
    inputs=[netlist,out/tb.name,vector,ROOT/'tools/sim_u55c_quant_netlist.py']
    hashes={str(p.relative_to(ROOT)):sha256(p) for p in inputs}
    receipt=out/'results.json';receipt.unlink(missing_ok=True)
    commands=[['xvlog','--sv',str(netlist),str(out/tb.name),str(binary.parent/'data/verilog/src/glbl.v')],
              ['xelab','bf16_quant_tb','glbl','-L','unisims_ver','-s','quant_netlist_sim'],
              ['xsim','quant_netlist_sim','-runall','-testplusarg',f'CASES={len(sampled)}']]
    for command in commands:
        result=subprocess.run([str(binary/command[0]),*command[1:]],cwd=out,capture_output=True,text=True)
        text=result.stdout+result.stderr
        (out/(command[0]+'.console.log')).write_text(text)
        if result.returncode or 'Fatal:' in text or 'FATAL' in text:
            raise SystemExit(command[0]+' failed: '+text[-1800:])
        if command[0]=='xsim' and 'PASS:' not in text: raise SystemExit('Incomplete netlist simulation')
    if any(sha256(ROOT/p)!=h for p,h in hashes.items()): raise SystemExit('Source drift')
    receipt.write_text(json.dumps(dict(passed=True,cases=len(sampled),sources=hashes,
        reference_elements=metadata['reference_elements'],scope='U55C synthesized quantizer functional netlist; initialized ROM contents, signed quantization, stalls, reset, invalid operands'),indent=2)+'\n')
    print(f'PASS: {len(sampled)} synthesized quantizer cases')


if __name__=='__main__': main()
