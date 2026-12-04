"""Writes the Psychrometrics oracle and the facade mojo-anything records.

- oracle/ep_psy_oracle.cc: C++ functions in `ep_psy_oracle` over the real EnergyPlus
  Psychrometrics (src/EnergyPlus/Psychrometrics.{hh,cc}), with one EnergyPlusData for the
  process. build_oracle.sh links it with the static libraries of an EnergyPlus build.
- facade/ep_psy_oracle.hh: their declarations.
- facade/psychrometrics.cc: the unit mojo-anything bridges. Each public function of
  Psychrometrics, with plain double arguments, forwards to the oracle. Exceptions (a fatal
  error throws EnergyPlus::FatalError) pass through, and mojo-anything's shim records them.

Run with `python3 -I gen.py` from this folder; the files are committed, so this only needs to
run again when the list below changes.
"""

import pathlib
import re
import sys

HERE = pathlib.Path(__file__).resolve().parent

# (facade name, parameters, call in the oracle). `S` is the oracle's EnergyPlusData.
FUNCTIONS = [
    ("PsyRhoAirFnPbTdbW", "pb tdb dw", "PsyRhoAirFnPbTdbW(pb, tdb, dw)"),
    ("PsyRhoAirFnPbTdbW_state", "pb tdb dw", "PsyRhoAirFnPbTdbW(S, pb, tdb, dw)"),
    ("PsyRhoAirFnPbTdbW_fast", "pb tdb dw", "PsyRhoAirFnPbTdbW_fast(S, pb, tdb, dw)"),
    ("PsyHfgAirFnWTdb", "w T", "PsyHfgAirFnWTdb(w, T)"),
    ("PsyHgAirFnWTdb", "w T", "PsyHgAirFnWTdb(w, T)"),
    ("PsyHFnTdbW", "TDB dW", "PsyHFnTdbW(TDB, dW)"),
    ("PsyHFnTdbW_fast", "TDB dW", "PsyHFnTdbW_fast(TDB, dW)"),
    ("PsyCpAirFnW", "dw", "PsyCpAirFnW(dw)"),
    ("PsyCpAirFnW_fast", "dw", "PsyCpAirFnW_fast(dw)"),
    ("PsyTdbFnHW", "H dW", "PsyTdbFnHW(H, dW)"),
    ("PsyRhovFnTdbRhLBnd0C", "Tdb RH", "PsyRhovFnTdbRhLBnd0C(Tdb, RH)"),
    ("PsyRhovFnTdbWPb", "Tdb dW PB", "PsyRhovFnTdbWPb(Tdb, dW, PB)"),
    ("PsyRhovFnTdbWPb_fast", "Tdb dW PB", "PsyRhovFnTdbWPb_fast(Tdb, dW, PB)"),
    ("PsyRhFnTdbRhovLBnd0C", "Tdb Rhovapor", "PsyRhFnTdbRhovLBnd0C(S, Tdb, Rhovapor)"),
    ("PsyTwbFnTdbWPb", "TDB dW Patm", "PsyTwbFnTdbWPb(S, TDB, dW, Patm)"),
    ("PsyTwbFnTdbWPb_raw", "TDB dW Patm", "PsyTwbFnTdbWPb_raw(S, TDB, dW, Patm)"),
    ("PsyVFnTdbWPb", "TDB dW PB", "PsyVFnTdbWPb(S, TDB, dW, PB)"),
    ("PsyWFnTdbH", "TDB H", "PsyWFnTdbH(S, TDB, H)"),
    ("PsyPsatFnTemp", "T", "PsyPsatFnTemp(S, T)"),
    ("PsyPsatFnTemp_raw", "T", "PsyPsatFnTemp_raw(S, T)"),
    ("PsyTsatFnHPb", "H PB", "PsyTsatFnHPb(S, H, PB)"),
    ("PsyTsatFnHPb_raw", "H PB", "PsyTsatFnHPb_raw(S, H, PB)"),
    ("PsyRhovFnTdbRh", "Tdb RH", "PsyRhovFnTdbRh(S, Tdb, RH)"),
    ("PsyRhFnTdbRhov", "Tdb Rhovapor", "PsyRhFnTdbRhov(S, Tdb, Rhovapor)"),
    ("PsyRhFnTdbWPb", "TDB dW PB", "PsyRhFnTdbWPb(S, TDB, dW, PB)"),
    ("PsyWFnTdpPb", "TDP PB", "PsyWFnTdpPb(S, TDP, PB)"),
    ("PsyWFnTdbRhPb", "TDB RH PB", "PsyWFnTdbRhPb(S, TDB, RH, PB)"),
    ("PsyWFnTdbTwbPb", "TDB TWBin PB", "PsyWFnTdbTwbPb(S, TDB, TWBin, PB)"),
    ("PsyHFnTdbRhPb", "TDB RH PB", "PsyHFnTdbRhPb(S, TDB, RH, PB)"),
    ("PsyTsatFnPb", "Press", "PsyTsatFnPb(S, Press)"),
    ("PsyTsatFnPb_raw", "Press", "PsyTsatFnPb_raw(S, Press)"),
    ("PsyTdpFnWPb", "W PB", "PsyTdpFnWPb(S, W, PB)"),
    ("PsyTdpFnTdbTwbPb", "TDB TWB PB", "PsyTdpFnTdbTwbPb(S, TDB, TWB, PB)"),
    ("F6", "X A0 A1 A2 A3 A4 A5", "F6(X, A0, A1, A2, A3, A4, A5)"),
    ("F7", "X A0 A1 A2 A3 A4 A5 A6", "F7(X, A0, A1, A2, A3, A4, A5, A6)"),
    ("CPCW", "Temperature", "CPCW(Temperature)"),
    ("CPHW", "Temperature", "CPHW(Temperature)"),
    ("RhoH2O", "TB", "RhoH2O(TB)"),
    ("PsyDeltaHSenFnTdb2Tdb1W", "TDB2 TDB1 W", "PsyDeltaHSenFnTdb2Tdb1W(TDB2, TDB1, W)"),
    (
        "PsyDeltaHSenFnTdb2W2Tdb1W1",
        "TDB2 W2 TDB1 W1",
        "PsyDeltaHSenFnTdb2W2Tdb1W1(TDB2, W2, TDB1, W1)",
    ),
    # CSplineint(n, x) with the only n EnergyPlus passes (PsyTsatFnPb_raw's sample size): any
    # other n reads past the 1651-entry tables.
    ("CSplineintTsatFnPb", "x", "CSplineint(1651, x)"),
    # mojo-anything runs every case in a freshly forked process, so each call above starts from
    # the state InitializePsychRoutines leaves. These make a second call after a first one on
    # the same state, so the saved values and the caches that keep an unrounded input's result
    # (PsyTsatFnPb, PsyTsatFnHPb), PsyTsatFnPb_raw's Press_Save, PsyTwbFnTdbWPb_raw's last_Patm
    # and PsyCpAirFnW's statics are recorded as a simulation sees them: the second result.
    ("PsyCpAirFnW_then", "dw1 dw2", "(Psychrometrics::PsyCpAirFnW(dw1), Psychrometrics::PsyCpAirFnW(dw2))"),
    ("PsyCpAirFnW_fast_then", "dw1 dw2", "(Psychrometrics::PsyCpAirFnW_fast(dw1), Psychrometrics::PsyCpAirFnW_fast(dw2))"),
    ("PsyPsatFnTemp_then", "T1 T2", "(Psychrometrics::PsyPsatFnTemp(S, T1), Psychrometrics::PsyPsatFnTemp(S, T2))"),
    ("PsyTsatFnPb_then", "P1 P2", "(Psychrometrics::PsyTsatFnPb(S, P1), Psychrometrics::PsyTsatFnPb(S, P2))"),
    ("PsyTsatFnPb_raw_then", "P1 P2", "(Psychrometrics::PsyTsatFnPb_raw(S, P1), Psychrometrics::PsyTsatFnPb_raw(S, P2))"),
    ("PsyTsatFnHPb_then", "H1 PB1 H2 PB2", "(Psychrometrics::PsyTsatFnHPb(S, H1, PB1), Psychrometrics::PsyTsatFnHPb(S, H2, PB2))"),
    (
        "PsyTwbFnTdbWPb_then",
        "TDB1 dW1 Patm1 TDB2 dW2 Patm2",
        "(Psychrometrics::PsyTwbFnTdbWPb(S, TDB1, dW1, Patm1), Psychrometrics::PsyTwbFnTdbWPb(S, TDB2, dW2, Patm2))",
    ),
    (
        "PsyTwbFnTdbWPb_raw_then",
        "TDB1 dW1 Patm1 TDB2 dW2 Patm2",
        "(Psychrometrics::PsyTwbFnTdbWPb_raw(S, TDB1, dW1, Patm1), Psychrometrics::PsyTwbFnTdbWPb_raw(S, TDB2, dW2, Patm2))",
    ),
    # PsyTsatFnPb with useInterpolationPsychTsatFnPb on (the spline instead of the iteration).
    (
        "PsyTsatFnPb_interp",
        "Press",
        "(S.dataPsychrometrics->useInterpolationPsychTsatFnPb = true, Psychrometrics::PsyTsatFnPb(S, Press))",
    ),
]

# Checks the facade makes before calling the oracle, for inputs on which the C++ never returns:
# mojo-anything has no time limit per case, so one such case would stop the whole recording.
# PsyWFnTdpPb lowers the dew point one degree at a time until its saturation pressure is below
# the barometric pressure, which never happens when that pressure is at most 0.0014 Pa (the
# saturation pressure at -100 C) or when the dew point is too large for TDP - DeltaT to change.
# The facade walks the same loop with the oracle's own PsyPsatFnTemp (its cache keeps no
# history that changes a result) and throws once it has taken a million steps; the port stops
# at the same step with the same message (ADR-009).
WFNTDPPB_LIMIT = 1000000
WFNTDPPB_MESSAGE = (
    "PsyWFnTdpPb: the saturation pressure stays at or above the barometric pressure"
    f" after {WFNTDPPB_LIMIT} steps"
)
GUARDS = {
    "PsyWFnTdpPb": f"""\
        double const PDEW = ep_psy_oracle::PsyPsatFnTemp(TDP);
        if (PDEW * 0.62198 / (PB - PDEW) < 0.0) {{
            double DeltaT = 0.0;
            double PDEW1 = PDEW;
            long steps = 0;
            while (PDEW1 >= PB) {{
                if (++steps > {WFNTDPPB_LIMIT}) {{
                    throw std::runtime_error("{WFNTDPPB_MESSAGE}");
                }}
                DeltaT++;
                PDEW1 = ep_psy_oracle::PsyPsatFnTemp(TDP - DeltaT);
            }}
        }}
""",
}

LICENCE = """\
// EnergyPlus, Copyright (c) 1996-present, The Board of Trustees of the University of Illinois,
// The Regents of the University of California, through Lawrence Berkeley National Laboratory
// (subject to receipt of any required approvals from the U.S. Dept. of Energy), Oak Ridge
// National Laboratory, managed by UT-Battelle, Alliance for Energy Innovation, LLC, and other
// contributors. All rights reserved. See LICENSE.txt at the repository root.
"""


def params(spec):
    return ", ".join(f"double {p}" for p in spec.split())


def args(spec):
    return ", ".join(spec.split())


def qualified(call):
    """Inside namespace ep_psy_oracle its own functions of the same names hide the EnergyPlus
    ones from unqualified lookup, so every call in the oracle names Psychrometrics::."""
    return re.sub(r"(?<![:\w.>])([A-Z]\w*)\(", r"Psychrometrics::\1(", call)


def main():
    decls = "\n".join(f"double {n}({params(p)});" for n, p, _ in FUNCTIONS)
    (HERE / "facade").mkdir(exist_ok=True)
    (HERE / "oracle").mkdir(exist_ok=True)
    (HERE / "facade" / "ep_psy_oracle.hh").write_text(
        f"""{LICENCE}
// Generated by gen.py. The real EnergyPlus Psychrometrics behind plain double arguments,
// defined in ../oracle/ep_psy_oracle.cc and linked from oracle/libep_psy_oracle.so.
#pragma once

namespace ep_psy_oracle {{
{decls}
}} // namespace ep_psy_oracle
"""
    )
    bodies = "\n\n".join(
        f"    double {n}({params(p)})\n    {{\n{GUARDS.get(n, '')}"
        f"        return ep_psy_oracle::{n}({args(p)});\n    }}"
        for n, p, _ in FUNCTIONS
    )
    (HERE / "facade" / "psychrometrics.cc").write_text(
        f"""{LICENCE}
// Generated by gen.py. The unit mojo-anything bridges: every public function of
// src/EnergyPlus/Psychrometrics.hh that computes a value, with plain double arguments. Each
// forwards to the real EnergyPlus code (ep_psy_oracle), which runs with one EnergyPlusData for
// the process. mojo-anything forks a process per case, so each case starts from the state
// InitializePsychRoutines leaves; the `_then` functions make two calls on one state and return
// the second result, which is how the caches and saved values reach a simulation. The `_state`
// suffix marks the overload of PsyRhoAirFnPbTdbW that takes the state; CSplineintTsatFnPb is
// CSplineint(1651, x); PsyTsatFnPb_interp is PsyTsatFnPb with the spline turned on.
// PsyWFnTdpPb throws where the C++ would never return (see gen.py's GUARDS).
#include <stdexcept>

#include "ep_psy_oracle.hh"

namespace EnergyPlus {{

namespace Psychrometrics {{

{bodies}

}} // namespace Psychrometrics

}} // namespace EnergyPlus
"""
    )
    obodies = "\n\n".join(
        f"    EP_ORACLE_API double {n}({params(p)})\n    {{\n        return {qualified(c)};\n    }}"
        for n, p, c in FUNCTIONS
    )
    (HERE / "oracle" / "ep_psy_oracle.cc").write_text(
        f"""{LICENCE}
// Generated by gen.py. The real EnergyPlus Psychrometrics behind plain double arguments, for
// recording. One EnergyPlusData for the process, built on first use: the psychrometric
// caches initialised by InitializePsychRoutines, WarmupFlag set so the out-of-range warnings
// stay silent (they never change a result), and console output off so nothing reaches the
// recorder's stdout. A fatal error throws EnergyPlus::FatalError to the caller.
#include <EnergyPlus/Data/EnergyPlusData.hh>
#include <EnergyPlus/DataGlobals.hh>
#include <EnergyPlus/Psychrometrics.hh>

#define EP_ORACLE_API __attribute__((visibility("default")))

using namespace EnergyPlus;
using namespace EnergyPlus::Psychrometrics;

namespace {{
EnergyPlusData &state()
{{
    static EnergyPlusData *s = [] {{
        auto *p = new EnergyPlusData;
        InitializePsychRoutines(*p);
        p->dataGlobal->WarmupFlag = true;
        p->dataGlobal->printConsoleOutput = false;
        return p;
    }}();
    return *s;
}}
}} // namespace

#define S state()

namespace ep_psy_oracle {{

{obodies}

}} // namespace ep_psy_oracle
"""
    )
    print(f"wrote {len(FUNCTIONS)} functions", file=sys.stderr)


if __name__ == "__main__":
    main()
