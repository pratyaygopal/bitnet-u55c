"""Run one complete real-weight BitNet prompt through U55C RTL generation.

Requires the full-model CPU trace and verified packed image. The large shared
memory model is intentionally non-aliasing: all model, KV and scratch addresses
remain distinct. Allow several GiB of RAM and a long CPU simulation run.
"""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import time
import numpy as np
from tools.fetch_model import sha256
from tools.model_spec import ROOT


def harness(model_bytes):
    wrapper=(ROOT/'rtl/bitnet_u55c.sv').read_text().split(');',1)[0]
    ports=re.findall(r'\b(input|output) wire\s+(\[[^]]+\]\s+)?(\w+)',wrapper)
    if len(ports)<150: raise ValueError('Unexpected U55C port list')
    text='`timescale 1ns/1ps\nmodule u55c_inference_tb;\n'
    text+=f'localparam integer MODEL_BYTES={model_bytes};\n'
    for direction,width,name in ports:
        init="='0" if direction=='input' and not name.startswith(('m_axi_','mvm_axi_','vec_axi_','attn_axi_')) else ''
        text+=f'logic {width or ""}{name}{init};\n'
    text+='bitnet_u55c dut(.*);\n'
    axi=[(d,w,n.removeprefix('m_axi_')) for d,w,n in ports if n.startswith('m_axi_')]
    for direction,width,signal in axi:
        text+=f'wire [3:0] {width or ""}bus_{signal};\n'
        for i,prefix in enumerate(['m_axi','mvm_axi','vec_axi','attn_axi']):
            left,right=f'bus_{signal}[{i}]',f'{prefix}_{signal}'
            if direction=='input': left,right=right,left
            text+=f'assign {left}={right};\n'
    text+='axi_multiport_test_memory #(.ADDRESS_BITS(27),.RANGE_BASE(bitnet_board_pkg::HBM_BASE),\n'
    text+=' .RANGE_LIMIT(bitnet_board_pkg::HBM_BASE+bitnet_board_pkg::DDR_LIMIT-bitnet_board_pkg::DDR_BASE)) memory (\n'
    text+=" .clk(clk),.resetn(resetn),.fault(2'b00),\n"
    text+=',\n'.join(f' .bus_{n}(bus_{n})' for _,_,n in axi)+');\n'
    text+='`include "u55c_inference_body.svh"\nendmodule\n'
    return text


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--backend', choices=['xsim','verilator'], default='xsim')
    parser.add_argument('--vivado-bin',type=Path,default=Path(os.environ.get('VIVADO_BIN','/tools/Xilinx/2026.1/Vivado/bin')))
    args=parser.parse_args()
    out=ROOT/('build/u55c_inference_sim' if args.backend=='xsim' else 'build/u55c_inference_verilator')
    out.mkdir(parents=True,exist_ok=True)
    receipt=out/'results.json';receipt.unlink(missing_ok=True)
    manifest=json.loads((ROOT/'build/model/manifest.json').read_text())
    reference=ROOT/'build/reference/full_model'
    record=json.loads((reference/'results.json').read_text())
    lock=json.loads((ROOT/'model/source.lock.json').read_text())
    image=ROOT/'build/model/model.bin'
    if not record['passed'] or manifest['source']!=lock or sha256(image)!=manifest['image_sha256']:
        raise ValueError('Missing or stale full-model evidence')
    if record['checkpoint_sha256']!=next(e['sha256'] for e in lock['files'] if e['name']=='model.safetensors'):
        raise ValueError('Reference checkpoint mismatch')
    if sha256(reference/'model_vectors.npz')!=record['vectors_sha256']:
        raise ValueError('Reference trace hash mismatch')
    for name,digest in record['sources'].items():
        if sha256(ROOT/name)!=digest: raise ValueError('Reference source drift: '+name)
    # Reuse a hex image only when its contents and source image match the receipt.
    hexfile=out/'model.hex';hexreceipt=out/'model_hex.json'
    original=ROOT/'build/u55c_inference_sim'
    if args.backend=='verilator' and not hexfile.exists() and (original/'model_hex.json').exists():
        shutil.copyfile(original/'model.hex',hexfile)
        shutil.copyfile(original/'model_hex.json',hexreceipt)
    old=json.loads(hexreceipt.read_text()) if hexreceipt.exists() else {}
    if not (hexfile.exists() and old.get('source')==manifest['image_sha256'] and old.get('hex')==sha256(hexfile)):
        print('Preparing full model memory image',flush=True)
        with image.open('rb') as src,hexfile.open('w') as dst:
            while chunk:=src.read(1024*1024):
                dst.write(''.join(chunk[i:i+16][::-1].hex()+'\n' for i in range(0,len(chunk),16)))
        hexreceipt.write_text(json.dumps(dict(source=manifest['image_sha256'],hex=sha256(hexfile)))+'\n')
    def write(name,values):
        rows=np.asarray(values,dtype='<u2').reshape(-1,8)
        (out/name).write_text(''.join(row.tobytes()[::-1].hex()+'\n' for row in rows))
    with np.load(reference/'model_vectors.npz') as trace:
        write('layers.hex',np.concatenate([trace[f'layer{i}.streamed'][0,0] for i in range(30)]))
        write('norm.hex',trace['final_norm.streamed'][0,0])
        write('kv.hex',np.concatenate([trace[f'layer{i}.{k}'][0,:,0,:].reshape(-1)
                                      for i in range(30) for k in ['keys','values']]))
        token=int(record['streamed_next_token_ids'][0])
        logit=int(trace['logits.streamed'][0,0,token])
    (out/'u55c_inference_tb.sv').write_text(harness(manifest['model_bytes']))
    sources=re.search(r'set U55C_SOURCES \{([^}]+)\}',(ROOT/'boards/u55c/sources.tcl').read_text())[1].split()
    rtl=[]
    for name in sources:
        if name.endswith('.mem'): shutil.copyfile(ROOT/'rtl'/name,out/name)
        else: rtl.append('rtl/'+name)
    rtl+=['tests/axi_multiport_test_memory.sv',str((out/'u55c_inference_tb.sv').relative_to(ROOT))]
    inputs=rtl+['tests/u55c_inference_body.svh','tools/sim_u55c_inference.py','boards/u55c/memory.json']
    hashes={p:sha256(ROOT/p) for p in inputs}
    fixture_hashes={name:sha256(out/name) for name in ['layers.hex','norm.hex','kv.hex','model_hex.json']}
    commands=[['xvlog','--sv','-i',str(ROOT/'tests'),*[str(ROOT/p) for p in rtl]],
              ['xelab','u55c_inference_tb','-s','full_model_sim'],
              ['xsim','full_model_sim','-runall','-testplusarg',f'PROMPT={record["tokens"][0]}',
               '-testplusarg',f'EXPECTED={token}','-testplusarg',f'LOGIT={logit}']]
    if args.backend=='verilator':
        commands=[['verilator','--binary','--timing','--assert','-j','4','-Wno-fatal',
                   '--top-module','u55c_inference_tb','-I'+str(ROOT/'tests'),
                   '-CFLAGS','-O3',*[str(ROOT/p) for p in rtl]],
                  [str(out/'obj_dir/Vu55c_inference_tb'),f'+PROMPT={record["tokens"][0]}',
                   f'+EXPECTED={token}',f'+LOGIT={logit}']]
    started=time.monotonic()
    for command in commands:
        print('RUN: '+command[0],flush=True)
        name=Path(command[0]).name
        log=out/(name+'.console.log')
        with log.open('w') as stream:
            executable=str(args.vivado_bin/command[0]) if args.backend=='xsim' else command[0]
            process=subprocess.run([executable,*command[1:]],cwd=out,
                                   stdout=stream,stderr=subprocess.STDOUT,timeout=7200)
        content=log.read_text()
        if process.returncode or 'Fatal:' in content or 'FATAL' in content:
            raise SystemExit(f'{command[0]} failed; see {log}')
        if command==commands[-1] and 'PASS: full BitNet inference' not in content:
            raise SystemExit('Incomplete full-model simulation')
    if any(sha256(ROOT/p)!=h for p,h in hashes.items()): raise SystemExit('Simulation source drift')
    receipt.write_text(json.dumps(dict(passed=True,backend=args.backend,sources=hashes,fixtures=fixture_hashes,
        reference_sha256=record['vectors_sha256'],model_image_sha256=manifest['image_sha256'],
        prompt_token=record['tokens'][0],generated_token=token,winning_logit_bf16=logit,
        seconds=round(time.monotonic()-started,3),layers=30,
        scope='One real prompt token through the full RTL decoder and 128256-row head using the U55C boundary; all layer outputs, final norm, KV and generated token checked; not physical hardware or long-context verification'),indent=2)+'\n')
    print('PASS: full U55C BitNet inference',flush=True)


if __name__=='__main__': main()
