"""Reads the output of clip.py: prints the run lines, the summary and each finding once per framework / PPI, without
the texts the About pane covers (reported as 'cut by the surface' in the *-about states: occlusion, not clipping)."""
import re, sys
seen, state = set(), ("", "", "")
for line in sys.stdin.read().splitlines():
    s = line.strip()
    m = re.match(r"(DRAWN|CLIP\w*|\w+)\s+.*[\\/]((?:fmx|vcl)-[\w-]+-(\d+))[\\/]([\w-]+)\.json", s)
    if m:
        state = (m.group(2)[:3], m.group(3), m.group(4))
        continue
    if s.startswith("'"):
        if "cut by the surface" in s and "about" in state[2]:
            continue
        key = (state[0], state[1], re.sub(r" at -?\d+,-?\d+", "", s))
        if key not in seen:
            seen.add(key)
            print(state[0], state[1], state[2], s[:230])
    elif s:
        print(s[:300])
