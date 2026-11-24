"""Waves of src/EnergyPlus from its own #include graph: `python3 -I include_waves.py`.

`mojo-anything analyze` (v0.1.0) lists `<EnergyPlus/...>` includes as external dependencies, so
it puts 306 of the 310 src/EnergyPlus units in wave 0. This script follows them instead. A unit
is a file stem (`Fans` = Fans.hh + Fans.cc, folders kept: `Coils/CoilCoolingDX`). Its edges are
the EnergyPlus headers its .hh and .cc include, except `Data/EnergyPlusData.hh` (every module
includes it for the `state` argument; it holds every module's data) and the unit itself. Strongly
connected components are found with Tarjan's algorithm; a component's wave is one more than the
highest wave among the components it includes (0 for none). Writes include_waves.json and prints
a summary.
"""

import json
import pathlib
import re
import sys
from collections import defaultdict

HERE = pathlib.Path(__file__).resolve().parent
SRC = HERE.parents[1] / "src" / "EnergyPlus"
INCLUDE = re.compile(r'^\s*#\s*include\s*[<"](?:EnergyPlus/)?([^>"]+\.(?:hh|hpp|h))[>"]', re.M)
SKIP = {"Data/EnergyPlusData"}


def stem(path):
    rel = path.relative_to(SRC).with_suffix("")
    return rel.as_posix()


def main():
    files = [p for p in SRC.rglob("*") if p.suffix in (".cc", ".hh", ".cpp", ".hpp", ".h")]
    known = {stem(p) for p in files}
    lines = defaultdict(int)
    edges = defaultdict(set)
    for p in files:
        s = stem(p)
        text = p.read_text(errors="replace")
        lines[s] += text.count("\n")
        for inc in INCLUDE.findall(text):
            t = pathlib.PurePosixPath(inc).with_suffix("").as_posix()
            if t not in known:
                rel = (p.parent / inc).resolve()
                if rel.is_relative_to(SRC):
                    t = stem(rel)
            if t in known and t != s and t not in SKIP:
                edges[s].add(t)
    nodes = sorted(known - SKIP)

    sys.setrecursionlimit(100000)
    index, low, on, stack, comps = {}, {}, set(), [], []

    def strong(v):
        index[v] = low[v] = len(index)
        stack.append(v)
        on.add(v)
        for w in edges[v]:
            if w not in index:
                strong(w)
                low[v] = min(low[v], low[w])
            elif w in on:
                low[v] = min(low[v], index[w])
        if low[v] == index[v]:
            comp = []
            while True:
                w = stack.pop()
                on.discard(w)
                comp.append(w)
                if w == v:
                    break
            comps.append(sorted(comp))

    for v in nodes:
        if v not in index:
            strong(v)
    comp_of = {v: i for i, c in enumerate(comps) for v in c}
    wave = {}
    for i, c in enumerate(comps):  # Tarjan emits a component after everything it reaches
        deps = {comp_of[w] for v in c for w in edges[v]} - {i}
        wave[i] = 1 + max((wave[d] for d in deps), default=-1)
    out = [
        {
            "wave": wave[i],
            "units": c,
            "lines": sum(lines[v] for v in c),
            "includes": sorted({w for v in c for w in edges[v]} - set(c)),
        }
        for i, c in enumerate(comps)
    ]
    out.sort(key=lambda r: (r["wave"], -r["lines"]))
    (HERE / "include_waves.json").write_text(json.dumps(out, indent=1) + "\n")
    big = max(out, key=lambda r: len(r["units"]))
    print(f"{len(nodes)} units, {len(comps)} components, largest {len(big['units'])} units "
          f"({big['lines']} lines) in wave {big['wave']}")
    by_wave = defaultdict(lambda: [0, 0])
    for r in out:
        by_wave[r["wave"]][0] += len(r["units"])
        by_wave[r["wave"]][1] += r["lines"]
    for w in sorted(by_wave):
        print(f"wave {w}: {by_wave[w][0]} units, {by_wave[w][1]} lines")


if __name__ == "__main__":
    main()
