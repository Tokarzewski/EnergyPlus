# EnergyPlus to Mojo: decisions

Each decision is one ADR, numbered in order and never renumbered. A changed decision gets a new
ADR that supersedes the old one. ADR-001 to ADR-006 are the user's answers of 2026-11-24 ("Yes,
all six"); later ADRs marked `proposed` wait for the user.

## ADR-001: Entry points, the CLI first

Status: accepted (2026-11-24)

Context: EnergyPlus has three ways in: the `energyplus` command line program
(`src/EnergyPlus/main.cc`, `CommandLineInterface.cc`), the C API built as `libenergyplusapi`
(`src/EnergyPlus/api/*.h`), and the Python plugin layer (`PluginManager.cc`, the `pyenergyplus`
package over the C API).

Decision: the Mojo front door owns the `energyplus` CLI first (`energyplus -w <epw> -d <out>
<idf>` and the other flags `CommandLineInterface.cc` parses). The C API and the Python plugin
layer follow once the CLI's simulation path is in Mojo.

Consequences: app-level cases are CLI runs (arguments in; `eplusout.*` files, stdout, stderr and
exit status out). The API and plugin layers keep calling the C++ until their own wave; no unit is
shaped for them before then.

## ADR-002: Equivalence bar

Status: accepted (2026-11-24)

Context: EnergyPlus is numeric code; a port written as the C++ statements read, built with
contraction off on both sides (mojo-anything M18, EnergyPlus's own `-ffp-contract=off` in
`cmake/CompilerFlags.cmake`), can give the same bits for a function. A whole simulation adds up
millions of such results and writes them with date stamps and version strings.

Decision: every unit is bit-exact against the C++: `record` without `--float-tolerance`, and
`diff` must match every case exactly. Whole simulations match within 1e-9 relative on
`eplusout.csv`, `eplusout.eso` and `eplusout.err`, after normalising time stamps and version
strings.

Consequences: no unit may widen a tolerance to pass. The math library calls the C++ makes
(`std::exp`, `std::log`, `std::pow`) must give glibc's bits in Mojo too. The app-level
normalisation (which lines carry time stamps and versions) is written down when the first
app cases are recorded.

## ADR-003: Recording corpus, small single-zone models first

Status: accepted (2026-11-24)

Context: `testfiles/` holds hundreds of IDF models, from one unconditioned zone to large
campuses with every HVAC system. Recording all of them makes every replay slow and points at
code no early wave touches.

Decision: app-level recording starts with small `testfiles/*.idf`: the `1ZoneUncontrolled`
family and similar single-zone models. The corpus grows wave by wave with models that reach the
code each wave ports.

Consequences: a unit's own cases (from `record`, with the oracle built from EnergyPlus's
sources) prove the unit; the app corpus proves the wiring. Code no corpus model reaches stays
behind the front door's fallback until a model that reaches it joins the corpus.

## ADR-004: third_party stays C and C++ behind the Mojo code

Status: accepted (2026-11-24)

Context: EnergyPlus vendors about twenty libraries under `third_party/` (Kiva, SQLite, fmt,
nlohmann/json, ObjexxFCL, Eigen, re2, ssc, btwxt, Windows-CalcEngine, CLI11, valijson and
others; see `research/analyze.md`).

Decision: third_party code stays C and C++, called from the Mojo code, until the simulation
modules are ported. Then each library is decided one by one (port it, replace it with a Mojo
package, or keep calling it).

Consequences: the lifted app keeps a C/C++ part for now; the plan names every library a wave
calls. ObjexxFCL's helpers that ported code uses inline (`max`, `min`, `pow_2`, `Array1D`
indexing) are written in Mojo as part of the unit that uses them, with their exact semantics.

## ADR-005: Order of the units

Status: accepted (2026-11-24)

Context: the Rust port (`~/github/EnergyPlus`, branch `RustPort`, `rust/MAP.md`) has ported 89
units in an order that started from leaf numerics (psychrometrics, fluid properties, curves) and
worked up to zone heat balance, set point managers and plant pieces. `mojo-anything analyze`
gives its own waves.

Decision: units the Rust port has done go in the Rust port's order; the rest follow the order
`analyze` gives.

Consequences: the Rust port is read, never changed, built in or checked out. Its unit boundaries
and the traps it found (caches, initial statics, shim-built state) are read before each unit; its
code is not copied.

## ADR-006: Checkpoints after each wave

Status: accepted (2026-11-24)

Context: a unit takes hours, a wave many units.

Decision: stop for the user's go-ahead after each wave, not after each unit. Wave 0 is
Psychrometrics, approved.

Consequences: within a wave, units go one after another (or in parallel) without stopping; at
each wave's end `MAP.md` is brought up to date and a `HANDOFF.md` written.

## ADR-007: Module state is a value passed by reference, not a global

Status: proposed (2026-11-24)

Context: EnergyPlus keeps module state in `EnergyPlusData &state` (the psychrometric caches,
`Press_Save`, `last_Patm`) and passes it to every function; a few functions keep function
`static`s (`PsyCpAirFnW`'s `dwSave`, `cpaSave`). Mojo 1.2 refuses module-level variables
("global variables are not supported"). mojo-anything runs each recorded case in a freshly forked
process, so every case starts from the initial state.

Decision: a ported module keeps its state in a Mojo struct (`PsyState` for Psychrometrics) that
its functions take as `mut state`, as the C++ takes `EnergyPlusData &state`; the function statics
of a module go into that struct. The functions the bridge exports build a fresh state per call,
which is the state a forked case starts from. Recorded `_then` functions make two calls on one
state, so the caches and saved values are checked as a simulation sees them. The front door's
`EnergyPlusData` will hold these structs.

Consequences: no hidden global state in Mojo; a later unit that calls Psychrometrics passes the
state on. The caches are hash maps keyed by the C++ slot index (same hash, same slot count, same
initial entries), so eviction and initial entries behave as in the C++; whether to allocate the
C++'s flat 1 M-entry tables instead is a speed question for the lift.

## ADR-008: The C library's math through `external_call`

Status: proposed (2026-11-24)

Context: ADR-002 needs the bits glibc's `exp`, `log` and `pow` give. Mojo's `std.math` may use
other implementations or LLVM intrinsics that do not promise glibc's results.

Decision: ported code calls `exp`, `log` and `pow` from the C library with `external_call`, each
with a `# SAFETY:` comment; arithmetic (`+ - * /`, `sqrt`, `abs`) stays plain Mojo.

Consequences: the lifted app links the system C math library, as the C++ does. Measured on
2026-11-24 with Mojo 1.2.0: `std.math.exp` gave other bits than glibc's `exp` on 80,501 of
81,005 points in [-50, 50), `std.math.log` on 1,865 of them. Revisit if a later Mojo matches.

## ADR-009: Inputs on which the C++ never returns

Status: proposed (2026-11-24)

Context: `PsyWFnTdpPb` lowers the dew point one degree at a time until its saturation pressure
falls below the barometric pressure. For a pressure at or below 0.0014 Pa (the saturation
pressure at -100 C), or a dew point so large that `TDP - DeltaT` no longer changes, the loop
never ends. mojo-anything has no time limit per recorded case, so one such input (its generated
edge cases include them) stops the whole recording.

Decision: the facade walks the same loop with the oracle's own `PsyPsatFnTemp` before calling
the C++, and throws `std::runtime_error` with a fixed message once it has taken 1,000,000
steps; the port counts the same steps and raises the same error. For every input on which the
C++ returns within a million steps, facade and port give the C++'s result.

Consequences: the port differs from the C++ only where the C++ hangs (or would take more than a
million steps: dew points above about 1,000,000 C). The same rule applies to any later unit with
an unbounded loop: guard it in the facade, mirror the guard in the port, and record it here.
