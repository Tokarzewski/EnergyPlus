# EnergyPlus to Mojo: the map

**Goal:** the EnergyPlus simulation engine as a Mojo app, entered through the `energyplus` CLI
first (ADR-001), each unit bit-exact with the C++ and whole simulations within 1e-9 (ADR-002).
The C++ in `src/EnergyPlus` stays as the reference and the oracle.

Read first: [DECISIONS.md](DECISIONS.md), then [README.md](README.md) for the commands.
`mojo-anything map --write` generates the measured state in `PORT_MAP.md`; this file is the
plan and the claims.

## Decisions

| ADR | Decision | Status |
| --- | --- | --- |
| [001](DECISIONS.md#adr-001-entry-points-the-cli-first) | `energyplus` CLI first; C API and Python plugins after | accepted 2026-11-24 |
| [002](DECISIONS.md#adr-002-equivalence-bar) | units bit-exact; simulations within 1e-9 on csv, eso, err after normalising | accepted 2026-11-24 |
| [003](DECISIONS.md#adr-003-recording-corpus-small-single-zone-models-first) | app corpus: 1ZoneUncontrolled family first, grown by wave | accepted 2026-11-24 |
| [004](DECISIONS.md#adr-004-third_party-stays-c-and-c-behind-the-mojo-code) | third_party stays C/C++ until the simulation modules are ported | accepted 2026-11-24 |
| [005](DECISIONS.md#adr-005-order-of-the-units) | the Rust port's order, then `analyze`'s | accepted 2026-11-24 |
| [006](DECISIONS.md#adr-006-checkpoints-after-each-wave) | stop after each wave | accepted 2026-11-24 |
| [007](DECISIONS.md#adr-007-module-state-is-a-value-passed-by-reference-not-a-global) | module state in a struct passed as `mut state` | proposed |
| [008](DECISIONS.md#adr-008-the-c-librarys-math-through-external_call) | glibc `exp`/`log`/`pow` through `external_call` | proposed |
| [009](DECISIONS.md#adr-009-inputs-on-which-the-c-never-returns) | inputs on which the C++ never returns: facade and port stop at the same step | proposed |

## Units

| # | Wave | Unit | Port | C++ source | State | Cases | Notes |
| ---: | ---: | --- | --- | --- | --- | --- | --- |
| 1 | 0 | Psychrometrics | `psychrometrics-mojo` | `Psychrometrics.cc`, `Psychrometrics.hh` | claimed by this session 2026-11-24 | - | 50 functions; the four caches, `Press_Save`, `last_Patm` and `PsyCpAirFnW`'s statics kept in `PsyState` |

## Facts

- `analyze`: [research/analyze.md](research/analyze.md) (whole tree, `--lang cpp`, 144 s;
  1,097,567 lines in 559 units, 310 of them in `src/EnergyPlus*` with 657,315 lines).
- C++ run time, measured once on 2026-11-24 (not a benchmark): `build/Products/energyplus`
  (EnergyPlus 27.1.0-7ab256b5ad, Release, `-O3 -ffp-contract=off`, g++ 13.3.0) on
  `testfiles/1ZoneUncontrolled.idf` with `USA_CO_Golden-NREL.724666_TMY3.epw`: 1.61 s wall,
  1.36 s user, 0.24 s system, 211 MB peak resident; EnergyPlus reported 1.26 s. AMD Ryzen 9
  3900X (12 cores, 24 threads), WSL2 Ubuntu 24.04, load average 0.85 at the start.
- Release builds define `EP_psych_errors` (`oracle/flags.txt`), so a negative air density in
  `PsyRhoAirFnPbTdbW(state, ...)` is a fatal error; the other checks only warn outside warm-up.

## Proposed wave plan (waiting for the user)

Not started: the user approves it at the wave 0 checkpoint (ADR-006). Units are the Rust port's
(`~/github/EnergyPlus/rust/MAP.md`, read only), in its order (ADR-005): a unit is a set of
functions with plain-number boundaries, recorded through a facade over an oracle built from
EnergyPlus's sources, as Psychrometrics was. Within a wave a unit comes after the units it
uses (named in the Rust map's notes). `R<n>` is the Rust port's unit number.

| Wave | Units | Theme | What they use |
| ---: | --- | --- | --- |
| 1a | front door | `mojo-anything app record` on the ADR-003 corpus (1ZoneUncontrolled and 8 to 10 single-zone siblings), the normalisation ADR-002 needs written down, `app front-door` with a 100 % fallback rate, `app replay --build` green | the C++ `energyplus` |
| 1b | R2 FluidProperties (water and steam), R3 curves (formula types), R4 convection correlations, R5 Sandia PV, R6 extended heat index, R7 Slinky g-functions, R8 General helpers, R9 weather helpers, R10 comfort helpers, R11 EQL window helpers, R12 SolveRoot, R13 leaf helpers of eleven modules | leaf numerics | Psychrometrics, libm (`erf`, `erfc`) |
| 2 | R14 to R16 vertical GHE, R17 GHE time stepping, R18 ground temperatures, R19 surface geometry, R20 interior radiation view factors, R21 Perez sky, R22 sun position, R23 glazing optics, R24 TARCOG gases, R25 window gaps, R26 blinds, R27 screens and simple glazing | ground, geometry, windows, sky | wave 1b |
| 3 | R28 to R34 shadow overlap, clipping, casting, several surfaces, subsurfaces and reveals, back surfaces, interior beam | solar shading | R19, R21 |
| 4 | R35 to R47 outside face balance, CTF history, outside and inside convection, zone MRT, convection sums, predicted loads and humidity, correctors, histories, outside surface balance, resilience, local environment | surface and zone heat balance | waves 1b to 3 |
| 5 | R48 to R61 zone sums, infiltration, ventilation, mixing, cross mixing, mean air, temperature corrector, history update, thermostats, oscillation, Fanger, cooling effect, KSU, long-wave exchange | zone air and comfort | wave 4 |
| 6 | R62 to R89 fans, heating coils, water coils, plant flow requests, boiler, pumps, OA and zone mixers, splitter, set point managers, sensible/latent outputs, plenums, condenser updates, plant node helpers, half-loop and loop interface, common pipes | HVAC and plant components | waves 1b to 5 |
| 7 onwards | everything the Rust port has not done: input processing (`InputProcessor`, epJSON, IDD), schedules, output processor and reports, `SimulationManager` and the managers that call the units above, the remaining HVAC and plant modules | the app around the kernels | order to settle (open question 1) |

Every unit of waves 1b to 6 is a kernel the C++ app keeps calling until the code around it is in
Mojo too, so the front door's fallback rate stays at 100 % through wave 6 (open question 2).

## Open questions

1. **Order after the Rust port's units.** `analyze` cannot give one: it treats every
   `<EnergyPlus/...>` include as external (306 of 310 units in wave 0), and the include graph is
   one 324-unit tangle (`research/analyze.md`). Proposed: order the rest by a function-level call
   graph (callees first), generated from the sources when wave 6 ends.
2. **Proving units inside real simulations before the lift.** A CLI case falls back whole, so
   no app case runs Mojo code until the simulation loop is ported. Proposed: from wave 1b on,
   build a second C++ `energyplus` whose ported functions call the Mojo libraries (the
   `cpp/wrapper.cpp` route, with a wrapper written for the real signatures, which take
   `EnergyPlusData &state` and are often inline in headers), and replay the app corpus on it to
   the ADR-002 bar. That needs edits to the C++ headers on this branch: the user's call.
3. **The caches' layout for speed.** `PsyState` keeps the four 1 M-slot caches as hash maps
   (ADR-007); the flat tables of the C++ take 96 MB per state. Decide when speed is measured.
4. **The `-ffp-contract=off` and `-O3` assumption.** The oracle is compiled with the flags
   `ninja` uses for `Psychrometrics.cc` (`oracles/psychrometrics/oracle/flags.txt`: no `-march`,
   so no FMA instructions) and links the build's own `Psychrometrics.cc.o`.
   A build with `ENABLE_NATIVE_OPTIMIZATION=ON` (`-march=native`) is out of the bit-exact bar.

## Out of scope

- Fortran tools (ExpandObjects, ReadVars, Basement, Slab and the others), `ConvertInputFormat`,
  the build tools under `idd/`, and the gtest suites in `tst/` (they test the C++).
- Windows and macOS builds of the Mojo app until the Linux one passes (Mojo is Linux and macOS
  only; Windows users run it in WSL).
- Speed work and benchmarks (only the one run-time fact above is measured).
