"""Run U55C regression and preserve logs, receipts and source fingerprints."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time

ROOT=Path(__file__).resolve().parents[1]


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--suite', choices=['smoke','layer','controllers'], default='smoke')
    parser.add_argument('--vivado-bin', type=Path)
    args=parser.parse_args()
    binary=args.vivado_bin or (Path(os.environ['VIVADO_BIN']) if 'VIVADO_BIN' in os.environ else None)
    if binary is None:
        found=shutil.which('vivado')
        if not found: parser.error('Load the Xilinx module or set VIVADO_BIN to your Vivado bin directory')
        binary=Path(found).resolve().parent
    env={**os.environ, 'VIVADO_BIN':str(binary)}
    out=ROOT/'build/u55c_verification'/args.suite
    out.mkdir(parents=True,exist_ok=True)
    receipt=out/'results.json'
    receipt.unlink(missing_ok=True)
    paths=[p for folder in ['rtl','tests','tools','boards/u55c','model'] for p in (ROOT/folder).rglob('*')
           if p.is_file() and '__pycache__' not in p.parts]
    def hashes():
        return {str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(paths)}
    before=hashes()
    jobs=[('configuration',[sys.executable,'-m','tools.gen_u55c','--check'])]
    def py(name,*flags): return [sys.executable,'-m','tools.'+name,*flags]
    if args.suite=='smoke':
        jobs += [('address_compile',[str(binary/'xvlog'),'--sv',str(ROOT/'rtl/bitnet_board_pkg.sv'),
                    str(ROOT/'rtl/u55c_address_map.sv'),str(ROOT/'tests/u55c_address_map_tb.sv')]),
                 ('address_elaborate',[str(binary/'xelab'),'u55c_address_map_tb','-s','address_sim']),
                 ('address_sim',[str(binary/'xsim'),'address_sim','-runall']),
                 ('control',py('sim_dot','--control','--u55c','--group-heads','2')),
                 ('radix3',py('sim_radix3_matvec','--parallel-dma','--ports','4','--shared-quant','--quick'))]
    elif args.suite=='layer':
        jobs += [('bitnet_layer',py('sim_layer','--control','--u55c','--group-heads','2',
                                  '--mvm-ports','4','--shared-quant'))]
    else:
        jobs += [('decoder',py('sim_decoder','--engine','--bounded')),
                 ('decoder_layer',py('sim_decoder','--engine-layer','--bounded')),
                 ('generation',py('sim_generation','--quick'))]
    results=[]
    for name,command in jobs:
        print(f'RUN: {name}',flush=True)
        start=time.monotonic()
        with (out/f'{name}.log').open('w') as log:
            result=subprocess.run(command,cwd=out if name.startswith('address_') else ROOT,
                                  env=env,stdout=log,stderr=subprocess.STDOUT)
        content=(out/f'{name}.log').read_text()
        passed=result.returncode==0 and 'FATAL' not in content and 'Fatal:' not in content
        if name=='address_sim': passed=passed and 'PASS: 10012 U55C address translations' in content
        results.append(dict(name=name,passed=passed,seconds=round(time.monotonic()-start,3),
                            command=command,log_sha256=hashlib.sha256(content.encode()).hexdigest()))
        print(f'{"PASS" if passed else "FAIL"}: {name}; log {out/name}.log',flush=True)
        if not passed: break
    unchanged=before==hashes()
    passed=len(results)==len(jobs) and all(r['passed'] for r in results) and unchanged
    receipt.write_text(json.dumps(dict(passed=passed,suite=args.suite,results=results,
        sources=before,sources_unchanged=unchanged,
        scope='RTL simulation; see individual numerical/controller receipts; no physical hardware'),indent=2)+'\n')
    if not passed: raise SystemExit('U55C regression failed; inspect logs')


if __name__=='__main__': main()
