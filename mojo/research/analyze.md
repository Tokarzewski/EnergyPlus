# What `analyze` says about EnergyPlus, and what it misses

Run on 2026-11-24 with mojo-anything v0.1.0 (`~/github/mojo-anything-v010`, `target/release`)
in WSL Ubuntu 24.04 on the `MojoPort` worktree (EnergyPlus `develop` at `7ab256b5a`). The whole
tree was analysed, not just `src/EnergyPlus`: it was fast enough.

| Run | Time | Output |
| --- | ---: | --- |
| `analyze <repo> --whole-app --json` (language detected) | 2 s | `analyze-whole-app.json` |
| `analyze <repo> --whole-app` (language detected) | 2 s | `analyze-whole-app.md` |
| `analyze <repo> --lang cpp --whole-app --json` | 144 s | `analyze-cpp-whole-app.json` |
| `analyze <repo> --lang cpp --whole-app` | 123 s | `analyze-cpp-whole-app.md` |

Without `--lang` the tool picks **Python** (148 files, 31,181 lines: scripts, docs, the API
tests), so every C++ fact below comes from the `--lang cpp` runs. The Markdown report's title
says "Rust migration plan"; the content is the Mojo plan (a cosmetic slip in v0.1.0).

## Shape and entry points

- Shape: `cli`.
- `int main(` in four places: `src/EnergyPlus/main.cc:54` (the `energyplus` program, ADR-001),
  `src/ConvertInputFormat/main.cpp:451` (IDF/epJSON converter), `idd/embedded/
  generate_embeddable_epJSON_schema.cpp:102` (a build tool) and `tst/EnergyPlus/unit/main.cc:62`
  (the unit test runner). Only the first is in scope.
- Not seen by `analyze`, from the sources: the C API (`src/EnergyPlus/api/*.h`, built as
  `libenergyplusapi`) and the Python plugin layer (`PluginManager.cc`, `<Python.h>`, used by 2
  units); both come after the CLI (ADR-001).

## Size

| Package | Units | Lines |
| --- | ---: | ---: |
| `src/EnergyPlus` (incl. sub-folders except AirflowNetwork) | 306 | 637,138 |
| `src/EnergyPlus/AirflowNetwork` | 4 | 20,177 |
| `tst/EnergyPlus/unit` (gtest suites) | 243 | 437,366 |
| `src/ConvertInputFormat` | 1 | 525 |
| `idd` | 1 | 184 |
| repository root files | 4 | 2,177 |
| **all** | **559** | **1,097,567** |

684 source files; 144 had parse errors (tree-sitter-cpp on EnergyPlus's macros and large
initialisers), so their units are marked partial: 77 of the 310 `src/EnergyPlus*` units. Status:
56 ready, 254 caution, none blocked or keep. `third_party/` is not analysed as units.

## third_party

Every library is C or C++ and stays so for now (ADR-004). `analyze` lists the headers the code
includes, all with fit `unknown` (no Mojo replacement in its table); include counts from `grep`:

| Library | Lines (`.c/.cc/.cpp/.h/.hh/.hpp`) | Files in `src/EnergyPlus` that include it | Role | Likely fit when decided |
| --- | ---: | ---: | --- | --- |
| ObjexxFCL | 12,243 | most (`analyze`: `Array.functions.hh` 128 units, `Fmath.hh` 101, `Array1D.hh` 89) | Fortran-style arrays and math helpers | none as a library: its semantics (1-based arrays, `max`/`min`, `pow_N`, `nint`) are written into each Mojo unit |
| nlohmann/json | 26,028 | 15 | epJSON input, schema | partial: a Mojo JSON value type exists (mojo-anything's `json.mojo`, EmberJson); key order and number formatting need checking |
| valijson | 18,113 | 1 | epJSON schema validation | none |
| re2 | 37,908 | 4 | regexes in input processing | none (Mojo has no regex engine; `python:re` would add CPython) |
| fast_float, milo (dtoa/itoa) | 2,449 + 1,477 | 6 + 4 | number parsing and printing | partial: Mojo's float parsing and printing differ (mojo-anything pitfalls: `String(Float64)`), so output bytes depend on porting these exactly |
| CLI11 | 11,000 | 3 | command line parsing | partial: hand-written argument parsing in the front door |
| SQLite | 252,128 | 1 | `eplusout.sql` | keep calling the C library |
| kiva (+ libgroundplot, Eigen) | 712,029 (+ 244,874 Eigen) | 2 + 1 | foundation heat transfer | keep calling |
| Windows-CalcEngine | 85,916 | 8 | window optics and TARCOG | keep calling, or port with the window units |
| penumbra | 89,925 | 1 | GPU shading (OpenGL) | keep calling |
| btwxt | 1,705 | 1 | n-D table interpolation (table curves) | small: port with the table curves |
| libtk205 | 59,615 | 0 directly (through the ASHRAE 205 chiller) | ASHRAE 205 representations | keep calling |
| ssc | 32,667 | 2 | SAM photovoltaics | keep calling |
| DElight | 20,863 | 2 | daylighting | keep calling |
| FMI, FMUParser, BCVTB, Expat, zlib | 4,601 + 3,184 + 2,912 + 19,236 + 20,704 | 4, -, 1, 0, 0 | co-simulation, XML, compression | keep calling |
| gtest | 83,570 | tests only (243 units) | unit tests | out of scope |

## Waves: why `analyze`'s order cannot be used as is

`analyze --lang cpp` lists every `<EnergyPlus/...>` include as an external dependency (455
units use `<EnergyPlus/Data/EnergyPlusData.hh>`, 200 `<EnergyPlus/Psychrometrics.hh>`), so it
follows none of them: 306 of the 310 `src/EnergyPlus*` units are in wave 0 and four in wave 1.
Its `start_here` list (`TARCOGCommon.cc`, `DXFEarClipping.cc`, `HVACDuct.cc`,
`ExtendedHeatIndex.cc`, `FileSystem.cc`, `TARCOGArgs.cc`) is ranked by readiness, not by what
calls what.

`include_waves.py` follows those includes instead (`include_waves.json`): 391 file stems form
68 strongly connected components, and one of them holds **324 units (791,742 lines, wave 4)**:
the headers include one another so widely (the tangle's members include 50 headers outside it) that
file-level dependencies are one tangle. Below it sit 52 small units in waves 0 to 3 (enums,
geometry vectors, plant data structs, the CSV and epJSON data storage, 9,972 lines), above it
15 (23,274 lines).

So the order has to be by function, as the Rust port's was: leaf numerics first, each unit a
set of functions with plain-number boundaries over shim-built state, callers after callees.
That is what ADR-005 already asks for the 89 units the Rust port has done; for the rest, an
order from the call graph is an open question in `MAP.md`.

## One run-time fact

See `MAP.md` (Facts): the C++ `energyplus` Release build on `1ZoneUncontrolled.idf`.
