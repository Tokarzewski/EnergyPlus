"""Seeded inputs for recording Psychrometrics: `python3 -I inputs.py <out.jsonl>`.

Each line is `{"fn": "EnergyPlus::Psychrometrics::<name>", "args": [...]}`. The calls cover
the ranges a simulation passes (pressure 40 to 120 kPa and beyond, dry-bulb -60 to 70 C,
humidity ratio 0 to 0.05, enthalpy -100 to 300 kJ/kg), every branch boundary the code
tests (the 1e-5 humidity floor, the saturation pressure regions at 173.15 K, the triple point
and 473.15 K, the enthalpy ranges of PsyTsatFnHPb, the 1 % pressure band, the 611 Pa window of
PsyTsatFnPb), out-of-range values that the functions clamp, and the caches. mojo-anything
forks a process per case, so a cache or saved value carries over only inside one case: within
one call (PsyTwbFnTdbWPb reads PsyPsatFnTemp's cache many times), and in the facade's `_then`
functions, which make a first call and return the second: the same input twice, neighbouring
inputs that share a cache slot (the second returns the first's result, as in a simulation),
and inputs that meet the slots' initial entries (+0 Pa, PsyCpAirFnW's -100).

mojo-anything adds its own generated cases (signed zeros, subnormals, infinities, the largest
double) to these.
"""

import json
import math
import random
import struct
import sys

NS = "EnergyPlus::Psychrometrics::"
rng = random.Random(20261124)
out = []


def call(fn, *args):
    for a in args:
        assert math.isfinite(a), (fn, args)
    out.append({"fn": NS + fn, "args": [float(a) for a in args]})


def u(a, b):
    return rng.uniform(a, b)


def bits_neighbour(x, ulps):
    """x moved by `ulps` units in the last place (same sign)."""
    (i,) = struct.unpack("<q", struct.pack("<d", x))
    (y,) = struct.unpack("<d", struct.pack("<q", i + ulps))
    return y


def tdb():
    return u(-60.0, 70.0)


def w():
    return rng.choice([u(0.0, 0.05), u(0.0, 2.0e-5), u(-0.002, 0.0), 1.0e-5, 0.0])


def pb():
    return rng.choice([u(40000.0, 120000.0), u(100300.0, 102300.0), 101325.0, u(5000.0, 40000.0)])


def rh():
    return rng.choice([u(0.0, 1.0), u(1.0, 1.2), u(-0.1, 0.0), 0.0, 1.0])


def h():
    return rng.choice([u(-100.0e3, 300.0e3), u(-20.0e3, 20.0e3)])


N = 220

# Plain formulas.
for _ in range(N):
    call("PsyRhoAirFnPbTdbW", pb(), tdb(), w())
    call("PsyRhoAirFnPbTdbW_state", pb(), tdb(), w())
    call("PsyRhoAirFnPbTdbW_fast", pb(), tdb(), u(1.0e-5, 0.05))
    call("PsyHfgAirFnWTdb", w(), rng.choice([tdb(), u(-5.0, 0.0)]))
    call("PsyHgAirFnWTdb", w(), tdb())
    call("PsyHFnTdbW", tdb(), w())
    call("PsyHFnTdbW_fast", tdb(), u(1.0e-5, 0.05))
    call("PsyCpAirFnW", w())
    call("PsyCpAirFnW_fast", u(1.0e-5, 0.05))
    call("PsyTdbFnHW", h(), w())
    call("PsyRhovFnTdbRhLBnd0C", tdb(), rh())
    call("PsyRhovFnTdbWPb", tdb(), w(), pb())
    call("PsyRhovFnTdbWPb_fast", tdb(), u(1.0e-5, 0.05), pb())
    call("PsyRhFnTdbRhovLBnd0C", tdb(), rng.choice([u(0.0, 0.05), u(-0.01, 0.0), u(0.05, 0.5)]))
    call("PsyVFnTdbWPb", rng.choice([tdb(), u(-400.0, -273.0)]), w(), pb())
    call("PsyWFnTdbH", tdb(), h())
    call("CPCW", tdb())
    call("CPHW", tdb())
    call("RhoH2O", u(-10.0, 110.0))
    call("PsyDeltaHSenFnTdb2Tdb1W", tdb(), tdb(), w())
    call("PsyDeltaHSenFnTdb2W2Tdb1W1", tdb(), w(), tdb(), w())
    call("F6", u(-5.0e4, 5.0e7), *[u(-1.0, 1.0) * 10.0 ** rng.randint(-30, 2) for _ in range(6)])
    call("F7", u(-5.0e4, 5.0e7), *[u(-1.0, 1.0) * 10.0 ** rng.randint(-33, 12) for _ in range(7)])

# Saturation pressure, its regions and the cache.
for _ in range(N):
    t = rng.choice([tdb(), u(-110.0, 210.0), u(-100.5, -99.5), u(-0.5, 0.5), u(199.5, 200.5)])
    call("PsyPsatFnTemp", t)
    call("PsyPsatFnTemp_raw", t)
    call("PsyPsatFnTemp", bits_neighbour(t, rng.randint(1, 1 << 20)))
for t in [-100.0, -99.99999999999999, 0.01, 0.009999999999990905, 200.0, 200.00000000000003]:
    call("PsyPsatFnTemp", t)
    call("PsyPsatFnTemp_raw", t)

# Saturation temperature from pressure: the 611 Pa window, the limits, repeats and cache slots.
for _ in range(N):
    p = rng.choice([u(100.0, 200000.0), u(610.9, 611.3), u(0.0, 0.01), u(1.5e6, 1.6e6), pb()])
    call("PsyTsatFnPb", p)
    call("PsyTsatFnPb", p)
    call("PsyTsatFnPb_raw", p)
    call("PsyTsatFnPb", bits_neighbour(p, rng.randint(1, 1 << 24)))
    call("PsyTdpFnWPb", w(), pb())
for p in [611.0, 611.25, 0.0017, 1555000.0, 101325.0]:
    call("PsyTsatFnPb", p)
    call("PsyTsatFnPb_raw", p)
    call("PsyTsatFnPb_raw", bits_neighbour(p, 1))

# Saturation temperature from enthalpy: each range boundary, the 1 % band, and cache slots.
bounds = [-4.24e4, -2.2138e4, -6.7012e2, 2.7297e4, 7.5222e4, 1.8379e5, 4.7577e5, 1.5445e6, 3.8353e6, 4.5866e7]
for c in bounds:
    hh = c - 1.78637e4
    for d in [-1.0, 0.0, 1.0]:
        call("PsyTsatFnHPb", hh + d, 101325.0)
        call("PsyTsatFnHPb_raw", hh + d, 60000.0)
for _ in range(N):
    hv = rng.choice([h(), u(-7.0e4, 5.0e7), u(-1.0, 1.0)])
    p = pb()
    call("PsyTsatFnHPb", hv, p)
    call("PsyTsatFnHPb_raw", hv, p)
    call("PsyTsatFnHPb", bits_neighbour(hv, rng.randint(1, 1 << 20)) if hv != 0.0 else hv, p)

# Wet bulb: the cache, the saved boiling point, low pressures and dry air.
for _ in range(N):
    t, x, p = tdb(), w(), pb()
    call("PsyTwbFnTdbWPb", t, x, p)
    call("PsyTwbFnTdbWPb_raw", t, x, p)
    call("PsyTwbFnTdbWPb", bits_neighbour(t, rng.randint(1, 1 << 30)), x, p)
    call("PsyTwbFnTdbWPb", rng.choice([u(90.0, 150.0), u(-150.0, -90.0)]), x, rng.choice([p, u(1000.0, 10000.0)]))

# Functions of temperature, humidity and pressure built on the above.
for _ in range(N):
    t, p = tdb(), pb()
    call("PsyRhovFnTdbRh", t, rh())
    call("PsyRhFnTdbRhov", t, rng.choice([u(0.0, 0.05), u(-0.01, 0.0), u(0.05, 0.5)]))
    call("PsyRhFnTdbWPb", t, w(), p)
    call("PsyWFnTdpPb", rng.choice([tdb(), u(40.0, 90.0)]), rng.choice([p, u(5000.0, 20000.0)]))
    call("PsyWFnTdbRhPb", t, rh(), p)
    call("PsyWFnTdbTwbPb", t, rng.choice([t - u(0.0, 20.0), t + u(0.0, 1.0)]), p)
    call("PsyHFnTdbRhPb", t, rh(), p)
    call("PsyTdpFnTdbTwbPb", t, t - u(-0.5, 15.0), p)

# The spline behind PsyTsatFnPb's interpolation: its range, beyond it, and the int conversion.
for _ in range(N):
    call("CSplineintTsatFnPb", rng.choice([u(0.0, 105664.0), u(-500.0, 0.0), u(105664.0, 2.0e5)]))
for x in [0.0, 63.999, 64.0, 105600.0, 105663.9, 2147483647.0, 2147483648.0, -2147483648.0, -2147483649.0, 1e300, -1e300]:
    call("CSplineintTsatFnPb", x)

# Second calls on one state (the facade's `_then` functions).
for _ in range(N):
    x = w()
    call("PsyCpAirFnW_then", x, rng.choice([x, w(), -100.0]))
    x = u(1.0e-5, 0.05)
    call("PsyCpAirFnW_fast_then", x, rng.choice([x, u(1.0e-5, 0.05), -100.0]))
    t = rng.choice([tdb(), u(-110.0, 210.0)])
    call("PsyPsatFnTemp_then", t, rng.choice([t, bits_neighbour(t, rng.randint(1, 1 << 20)), tdb()]))
    p = rng.choice([u(100.0, 200000.0), pb(), u(610.9, 611.3)])
    q = rng.choice([p, bits_neighbour(p, rng.randint(1, 1 << 24)), u(100.0, 200000.0)])
    call("PsyTsatFnPb_then", p, q)
    call("PsyTsatFnPb_raw_then", p, rng.choice([p, q]))
    call("PsyTdpFnWPb", w(), p)
    hv, p = rng.choice([h(), u(-7.0e4, 5.0e7)]), pb()
    call("PsyTsatFnHPb_then", hv, p, rng.choice([hv, bits_neighbour(hv, rng.randint(1, 1 << 16)), h()]),
         rng.choice([p, pb()]))
    t, x, p = tdb(), w(), pb()
    call("PsyTwbFnTdbWPb_then", t, x, p, rng.choice([t, bits_neighbour(t, rng.randint(1, 1 << 24))]),
         rng.choice([x, w()]), rng.choice([p, pb()]))
    call("PsyTwbFnTdbWPb_raw_then", t, x, p, tdb(), w(), rng.choice([p, p, pb()]))
    call("PsyTsatFnPb_interp", rng.choice([u(0.0, 105664.0), pb(), u(-100.0, 0.0), u(105664.0, 2.0e5)]))

# The caches' and statics' initial entries: +0 and the smallest subnormal hit slot 0's tags.
for v in [0.0, 5e-324, 1e-310]:
    call("PsyTsatFnPb", v)
    call("PsyTsatFnPb_then", v, 101325.0)
    call("PsyTsatFnHPb", v, v)
    call("PsyTsatFnHPb", v, 101325.0)
    call("PsyTwbFnTdbWPb", v, v, v)
    call("PsyTdpFnWPb", v, v)
for v in [-100.0, -99.99999999999999]:
    call("PsyCpAirFnW", v)
    call("PsyCpAirFnW_fast", v)
    call("PsyCpAirFnW_then", v, v)
for v in [-99999.0, 101325.0]:
    call("PsyTsatFnPb_raw", v)
    call("PsyTwbFnTdbWPb_raw", 20.0, 0.01, v)

# PsyWFnTdpPb where its loop runs (dew point pressure at or above PB) and where it never ends.
for tdp, p in [(50.0, 10000.0), (120.0, 101325.0), (199.0, 1000.0), (20.0, 0.0), (20.0, 0.001),
               (1e300, 101325.0), (-150.0, 0.0014), (300.0, 2000.0)]:
    call("PsyWFnTdpPb", tdp, p)

with open(sys.argv[1], "w") as f:
    for line in out:
        f.write(json.dumps(line) + "\n")
print(f"{len(out)} inputs", file=sys.stderr)
