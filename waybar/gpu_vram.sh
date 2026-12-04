#!/usr/bin/env bash
# Replacement created during recovery; read AMD DRM counters without changing GPU state.
exec python3 - <<'GPU_PY'
from pathlib import Path
import json,re
values=[];seen=set()
for card in sorted(Path('/sys/class/drm').glob('card[0-9]*')):
    if not re.fullmatch(r'card[0-9]+',card.name): continue
    device=card/'device';identity=str(device.resolve())
    if identity in seen: continue
    seen.add(identity)
    try:
        total=int((device/'mem_info_vram_total').read_text())
        used=int((device/'mem_info_vram_used').read_text())
    except (OSError,ValueError): continue
    if total>0 and used>=0: values.append((card.name,used,total))
if values:
    used=sum(x[1] for x in values);total=sum(x[2] for x in values)
    text=f'VRAM {used/1024**2:.0f}/{total/1024**2:.0f} MiB'
    tooltip='\n'.join(f'{name}: {u/1024**2:.0f} / {t/1024**2:.0f} MiB' for name,u,t in values)
    result={'text':text,'tooltip':tooltip,'percentage':min(100,max(0,round(100*used/total)))}
else: result={'text':'VRAM —','tooltip':'Счётчики видеопамяти DRM недоступны','class':'unavailable'}
print(json.dumps(result,ensure_ascii=False))
GPU_PY
