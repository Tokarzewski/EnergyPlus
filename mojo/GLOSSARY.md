# Glossary

EnergyPlus terms and their names in the Mojo port. Add a line whenever a unit brings a new term,
so every unit names the same thing the same way.

| Term | Meaning | In Mojo |
| --- | --- | --- |
| `EnergyPlusData &state` | the whole simulation's data, passed to almost every function | one struct per module for now (`PsyState`), taken as `mut state`; the front door's `EnergyPlusData` will hold them (ADR-007) |
| `state.dataPsychrometrics`, `state.dataPsychCache` | Psychrometrics' saved values and its four caches | fields of `PsyState` (`psychrometrics-mojo/port.mojo`) |
| Tdb, TDB | dry-bulb temperature, C | `Float64` parameters keep the C++ names |
| W, dW | humidity ratio, kg water per kg dry air | as in the C++ |
| Pb, PB, Patm | barometric pressure, Pa | as in the C++ |
| H | moist air enthalpy, J/kg | as in the C++ |
| Twb, Tdp, Tsat | wet-bulb, dew-point, saturation temperature, C | as in the C++ |
| Psat | saturation pressure of water vapour, Pa | as in the C++ |
| `_raw` | the uncached computation behind a cached Psychrometrics function | same names (`PsyPsatFnTemp_raw`) |
| Grid_Shift, tag | the bits of a double kept as a cache key (`bits >> Grid_Shift`) | `*_SHIFT` constants; tags `Int64` or `UInt64` as in the C++ |
| ObjexxFCL `max(a, b)`, `min(a, b)` | `a < b ? b : a`, `a < b ? a : b` | `_max`, `_min` (their NaN behaviour is part of the result) |
| `General::Iterate` | secant-style iteration step used by the saturation and wet-bulb loops | `Iterate` in `psychrometrics-mojo/port.mojo`; a later General unit should import it from there |
| facade | the generated C++ file with plain arguments that mojo-anything bridges and records | `oracles/<unit>/facade/` |
| oracle | the real EnergyPlus code behind the facade, built with the build's own flags | `oracles/<unit>/oracle/` |
| `_then` | facade function that makes two calls on one state and returns the second | exported from `port.mojo` with the same name |
