# EnergyPlus in Mojo

This folder holds the port of EnergyPlus's C++ simulation engine to Mojo, made with
[mojo-anything](https://github.com/ModelTok/mojo-anything) (v0.1.0) on the `MojoPort` branch.
The C++ in `src/EnergyPlus` stays as the reference and the oracle. A separate Rust port lives on
another branch; nothing here depends on it.

Start with [MAP.md](MAP.md) (the goal, the units and their state, the wave plan), then
[DECISIONS.md](DECISIONS.md) (the ADRs every unit follows).

## Layout

| Path | What it is |
| --- | --- |
| `MAP.md` | the plan: units, states, waves, open questions |
| `DECISIONS.md` | ADR-001 onwards |
| `research/` | `analyze` reports and the facts drawn from them |
| `oracles/<unit>/` | the C++ side of a unit: a generated facade with plain arguments (what mojo-anything bridges and records) over an oracle library built from EnergyPlus's own sources and flags |
| `<unit>-mojo/` | a unit's Mojo port: `port.mojo` (hand-written), `test_*.mojo`, `cases.jsonl` (the recording), and the generated bridge (`exports.mojo`, `cpp/`) |
| `pixi.toml` | the Mojo the port builds with (`mojo ==1.2.0`); each unit pins the same in its own `pixi.toml` |

## Working on a unit (Linux or WSL only)

```sh
export PATH="$HOME/.pixi/bin:$HOME/.local/bin:$PATH"
MA=~/github/mojo-anything-v010/target/release/mojo-anything   # mojo-anything v0.1.0

# 1. An EnergyPlus Release build of this checkout (once; the oracle links its static libraries)
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DLINK_WITH_PYTHON=OFF \
      -DBUILD_FORTRAN=OFF -DBUILD_TESTING=OFF
ninja -C build -j4 energyplus

# 2. The oracle and the inputs (Psychrometrics shown)
cd mojo/oracles/psychrometrics
python3 -I gen.py && python3 -I gen_tables.py      # only when the function list or tables change
eval "$(./build_oracle.sh)"                         # sets CXXFLAGS to link the oracle
python3 -I inputs.py inputs.jsonl

# 3. Record, build, diff, gate
cd ../../psychrometrics-mojo
CXXFLAGS="$CXXFLAGS" $MA record . --inputs ../oracles/psychrometrics/inputs.jsonl
$MA build . && $MA diff . && $MA gate .
```

`record` compiles the facade with `-ffp-contract=off` and `build` turns contraction off in Mojo
(`--fp-mode contract=off`), so neither side fuses a multiply and an add; EnergyPlus's own build
uses `-ffp-contract=off` too (`cmake/CompilerFlags.cmake`).
