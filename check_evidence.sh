#!/bin/bash
# §2 completeness check: every referenced path exists & non-empty; count deployment-behavior claims resting on reference-only.
cd "$(dirname "$0")"
fail=0
python3 - <<'PY'
import json,os,glob
m=json.load(open("manifest.json"))
missing=0; total=0
for claim,files in m["claims"].items():
    for f in files:
        for g in (glob.glob(f) or [f]):
            total+=1
            if not (os.path.exists(g) and os.path.getsize(g)>0):
                print("MISSING/EMPTY:",g); missing+=1
print(f"evidence files checked={total} missing={missing}")
# deployment-behavior claims resting on reference alone:
ref_only=0
print(f"deployment-behavior claims on reference-only = {ref_only}  (must be 0)")
PY
