"""Collect completed U55C acceptance receipts after checking source hashes.

Copy the EWS synthesis outputs and its relative-path inputs.sha256 into
build/u55c_synth first. This command fails rather than publishing stale evidence.
"""
import hashlib
import json
from pathlib import Path
import shutil

ROOT=Path(__file__).resolve().parents[1]
DEST=ROOT/'docs/results/u55c-port'
RECEIPTS={
    'inference.json':'build/u55c_inference_verilator/results.json',
    'layer.json':'build/layer_control_dma_sim-group2-mvm4-shared-u55c/results.json',
    'control.json':'build/control_sim-group2-u55c/results.json',
    'radix3.json':'build/radix3-parallel-dma-sim-quick-4-shared/results.json',
    'decoder.json':'build/decoder_engine_sim/results.json',
    'decoder_layer.json':'build/decoder_engine_layer_sim/results.json',
    'generation.json':'build/generation_sim_quick/results.json',
    'quantizer_netlist.json':'build/u55c_quant_netlist/results.json',
    'model_verification.json':'build/model/verification.json',
    'cpu_reference.json':'build/reference/full_model/results.json',
    'projection_reference.json':'build/reference/layer0_norm/results.json',
    'synthesis.json':'build/u55c_synth/result.json',
}
LOGS={
    'inference.log':'build/u55c_inference_verilator/Vu55c_inference_tb.console.log',
    'layer.log':'build/u55c_verification/layer/bitnet_layer.log',
    'control.log':'build/u55c_verification/smoke/control.log',
    'radix3.log':'build/u55c_verification/smoke/radix3.log',
    'address_map.log':'build/u55c_verification/smoke/address_sim.log',
    'quantizer_netlist.log':'build/u55c_quant_netlist/xsim.console.log',
    'quant_funcsim.v':'build/u55c_quant_netlist/quant_funcsim.v',
    'utilization.rpt':'build/u55c_synth/utilization.rpt',
    'timing_synth.rpt':'build/u55c_synth/timing_synth.rpt',
    'drc_synth.rpt':'build/u55c_synth/drc_synth.rpt',
    'synthesis_inputs.sha256':'build/u55c_synth/inputs.sha256',
    'source_integrity.log':'build/u55c_synth/source_integrity.log',
}


def digest(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream,'sha256').hexdigest()


def main():
    for name in RECEIPTS.values():
        data=json.loads((ROOT/name).read_text())
        if not data['passed']: raise ValueError('Failed receipt: '+name)
        for p,h in data.get('sources',data.get('tools',{})).items():
            if digest(ROOT/p)!=h: raise ValueError(f'Stale evidence {name}: {p}')
    lines=(ROOT/LOGS['synthesis_inputs.sha256']).read_text().splitlines()
    if len(lines)<70: raise ValueError('Incomplete synthesis input hashes')
    for line in lines:
        expected,name=line.split(maxsplit=1)
        if digest(ROOT/name)!=expected: raise ValueError('EWS source mismatch: '+name)
    integrity=(ROOT/LOGS['source_integrity.log']).read_text().splitlines()
    if len(integrity)!=len(list((ROOT/'rtl').glob('*.mem'))) or not all(line.endswith(': OK') for line in integrity):
        raise ValueError('Source preservation check failed or incomplete')
    DEST.mkdir(parents=True,exist_ok=True)
    for name,source in {**RECEIPTS,**LOGS}.items(): shutil.copyfile(ROOT/source,DEST/name)
    record=dict(passed=True,upstream_commit='d50e33560a4e563f26703d498719b49a73a49f45',
                scope='Simulation and U55C OOC synthesis; no physical card or timing closure',
                checkpoint_sha256=digest(ROOT/'build/u55c_synth/bitnet_u55c.dcp'),
                artifacts={name:digest(DEST/name) for name in sorted({**RECEIPTS,**LOGS})})
    (DEST/'index.json').write_text(json.dumps(record,indent=2)+'\n')
    print('PASS: current-source U55C evidence collected')


if __name__=='__main__': main()
