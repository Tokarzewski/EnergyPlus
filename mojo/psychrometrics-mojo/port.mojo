# The Mojo port of EnergyPlus's Psychrometrics (src/EnergyPlus/Psychrometrics.hh and .cc), as
# EnergyPlus's Release build compiles it: the four caches on, EP_psych_errors on, EP_psych_stats
# and EP_IF97 off. Of EP_psych_errors' checks only the negative air density changes a result:
# ShowFatalError throws, whatever WarmupFlag says. The others only warn outside warm-up (the
# oracle runs in warm-up) and never change a value.
#
# The C++ keeps its state in `EnergyPlusData &state`; here it is `PsyState`, taken as
# `mut state` (ADR-007). The functions with plain arguments at the end are the ones the bridge
# exports (the facade in mojo/oracles/psychrometrics): each starts from a fresh state, as each
# recorded case does. `exp` and `log` are the C library's (ADR-008).

from std.collections import Dict
from std.ffi import external_call
from std.memory import bitcast

from psy_tables import TSAT_FN_PB_D2Y, TSAT_FN_PB_Y

comptime KELVIN: Float64 = 273.15
comptime TRIPLE_POINT_KELVIN: Float64 = 273.16
comptime CACHE_MASK: Int64 = 1024 * 1024 - 1
# Grid_Shift = 64 - 12 - precision bits, per cache.
comptime TWB_SHIFT: UInt64 = 64 - 12 - 20
comptime PSAT_SHIFT: Int64 = 64 - 12 - 24
comptime TSAT_SHIFT: Int64 = 64 - 12 - 24
comptime TSAT_HPB_SHIFT: Int64 = 64 - 12 - 28
comptime WFNTDPPB_LIMIT = 1000000


# ObjexxFCL's min and max, and std::clamp: the NaN cases follow from the comparison each makes.
def _max(a: Float64, b: Float64) -> Float64:
    return b if a < b else a


def _min(a: Float64, b: Float64) -> Float64:
    return a if a < b else b


def _clamp(v: Float64, lo: Float64, hi: Float64) -> Float64:
    return lo if v < lo else (hi if hi < v else v)


def _exp(x: Float64) -> Float64:
    # SAFETY: glibc's exp(double), a pure function; Mojo's own exp gives other bits.
    return external_call["exp", Float64](x)


def _log(x: Float64) -> Float64:
    # SAFETY: glibc's log(double), a pure function; Mojo's own log gives other bits.
    return external_call["log", Float64](x)


def _cvttsd2si32(x: Float64) -> Int:
    """`static_cast<int>(x)` as g++ compiles it for x86-64: truncation, INT_MIN out of range."""
    if x > -2147483649.0 and x < 2147483648.0:
        return Int(x)
    return -2147483648


def _as_float(bits: Int64) -> Float64:
    return bitcast[DType.float64](bits)


@fieldwise_init
struct TwbEntry(Copyable, Movable):
    var iTdb: UInt64
    var iW: UInt64
    var iPb: UInt64
    var Twb: Float64


@fieldwise_init
struct PsatEntry(Copyable, Movable):
    var iTdb: Int64
    var Psat: Float64


@fieldwise_init
struct TsatEntry(Copyable, Movable):
    var iH: Int64
    var iPb: Int64
    var Tsat: Float64


struct PsyState(Movable):
    """`state.dataPsychrometrics` and `state.dataPsychCache`, plus PsyCpAirFnW's statics.

    The caches hold only the slots written so far; an absent slot reads as the entry
    InitializePsychRoutines fills it with.
    """

    var cached_Twb: Dict[Int, TwbEntry]
    var cached_Psat: Dict[Int, PsatEntry]
    var cached_Tsat: Dict[Int, TsatEntry]
    var cached_Tsat_HPb: Dict[Int, TsatEntry]
    var iconvTol: Float64
    var last_Patm: Float64
    var last_tBoil: Float64
    var Press_Save: Float64
    var tSat_Save: Float64
    var useInterpolationPsychTsatFnPb: Bool
    var cp_dwSave: Float64
    var cp_cpaSave: Float64
    var cpfast_dwSave: Float64
    var cpfast_cpaSave: Float64

    def __init__(out self):
        self.cached_Twb = Dict[Int, TwbEntry]()
        self.cached_Psat = Dict[Int, PsatEntry]()
        self.cached_Tsat = Dict[Int, TsatEntry]()
        self.cached_Tsat_HPb = Dict[Int, TsatEntry]()
        self.iconvTol = 0.0001
        self.last_Patm = -99999.0
        self.last_tBoil = -99999.0
        self.Press_Save = -99999.0
        self.tSat_Save = -99999.0
        self.useInterpolationPsychTsatFnPb = False
        self.cp_dwSave = -100.0
        self.cp_cpaSave = -100.0
        self.cpfast_dwSave = -100.0
        self.cpfast_cpaSave = -100.0


def Iterate(
    Tol: Float64,
    X0: Float64,
    Y0: Float64,
    mut X1: Float64,
    mut Y1: Float64,
    Iter: Int,
    mut Cnvg: Int,
) -> Float64:
    """General::Iterate: returns ResultX."""
    comptime small: Float64 = 1.0e-9
    comptime Perturb: Float64 = 0.1
    if Iter != 1:
        if abs(X0 - X1) < Tol or Y0 == 0.0:
            Cnvg = 1
            return X0
    Cnvg = 0
    var ResultX: Float64
    if Iter == 1:
        if abs(X0) > small:
            ResultX = X0 * (1.0 + Perturb)
        else:
            ResultX = Perturb
    else:
        var DY = Y0 - Y1
        if abs(DY) < small:
            DY = small
        ResultX = (Y0 * X1 - Y1 * X0) / DY
    X1 = X0
    Y1 = Y0
    return ResultX


def PsyRhoAirFnPbTdbW(pb: Float64, tdb: Float64, dw: Float64) -> Float64:
    return pb / (287.0 * (tdb + KELVIN) * (1.0 + 1.6077687 * _max(dw, 1.0e-5)))


comptime FATAL_ERROR = (
    "EnergyPlus::FatalError (std::runtime_error): Program terminates due to"
    " preceding condition."
)


def PsyRhoAirFnPbTdbW_state(
    pb: Float64, tdb: Float64, dw: Float64
) raises -> Float64:
    var rhoair = pb / (
        287.0 * (tdb + KELVIN) * (1.0 + 1.6077687 * _max(dw, 1.0e-5))
    )
    if rhoair < 0.0:
        # PsyRhoAirFnPbTdbW_error: ShowSevereError, then ShowFatalError.
        raise Error(FATAL_ERROR)
    return rhoair


def PsyRhoAirFnPbTdbW_fast(
    pb: Float64, tdb: Float64, dw: Float64
) raises -> Float64:
    var rhoair = pb / (287.0 * (tdb + KELVIN) * (1.0 + 1.6077687 * dw))
    if rhoair < 0.0:
        raise Error(FATAL_ERROR)
    return rhoair


def PsyHfgAirFnWTdb(w: Float64, T: Float64) -> Float64:
    var Temperature = _max(T, 0.0)
    return (2500940.0 + 1858.95 * Temperature) - (4180.0 * Temperature)


def PsyHgAirFnWTdb(w: Float64, T: Float64) -> Float64:
    return 2500940.0 + 1858.95 * T


def PsyHFnTdbW(TDB: Float64, dW: Float64) -> Float64:
    return 1.00484e3 * TDB + _max(dW, 1.0e-5) * (2.50094e6 + 1.85895e3 * TDB)


def PsyHFnTdbW_fast(TDB: Float64, dW: Float64) -> Float64:
    return 1.00484e3 * TDB + dW * (2.50094e6 + 1.85895e3 * TDB)


def PsyCpAirFnW(mut state: PsyState, dw: Float64) -> Float64:
    if state.cp_dwSave == dw:
        return state.cp_cpaSave
    var w = _max(dw, 1.0e-5)
    var cpa = 1.00484e3 + w * 1.85895e3
    state.cp_dwSave = dw
    state.cp_cpaSave = cpa
    return cpa


def PsyCpAirFnW_fast(mut state: PsyState, dw: Float64) -> Float64:
    if state.cpfast_dwSave == dw:
        return state.cpfast_cpaSave
    var cpa = 1.00484e3 + dw * 1.85895e3
    state.cpfast_dwSave = dw
    state.cpfast_cpaSave = cpa
    return cpa


def PsyTdbFnHW(H: Float64, dW: Float64) -> Float64:
    var W = _max(dW, 1.0e-5)
    return (H - 2.50094e6 * W) / (1.00484e3 + 1.85895e3 * W)


def PsyRhovFnTdbRhLBnd0C(Tdb: Float64, RH: Float64) -> Float64:
    return (
        RH
        / (461.52 * (Tdb + KELVIN))
        * _exp(23.7093 - 4111.0 / ((Tdb + KELVIN) - 35.45))
    )


def PsyRhovFnTdbWPb(Tdb: Float64, dW: Float64, PB: Float64) -> Float64:
    var W = _max(dW, 1.0e-5)
    return W * PB / (461.52 * (Tdb + KELVIN) * (W + 0.62198))


def PsyRhovFnTdbWPb_fast(Tdb: Float64, dW: Float64, PB: Float64) -> Float64:
    return dW * PB / (461.52 * (Tdb + KELVIN) * (dW + 0.62198))


def PsyRhFnTdbRhovLBnd0C(Tdb: Float64, Rhovapor: Float64) -> Float64:
    var RHValue: Float64 = 0.0
    if Rhovapor > 0.0:
        RHValue = (
            Rhovapor
            * 461.52
            * (Tdb + KELVIN)
            * _exp(-23.7093 + 4111.0 / ((Tdb + KELVIN) - 35.45))
        )
    if RHValue < 0.0 or RHValue > 1.0:
        return _clamp(RHValue, 0.01, 1.0)
    return RHValue


def PsyTwbFnTdbWPb(
    mut state: PsyState, Tdb: Float64, W: Float64, Pb: Float64
) -> Float64:
    var Tdb_tag = bitcast[DType.uint64](Tdb) >> TWB_SHIFT
    var W_tag = bitcast[DType.uint64](W) >> TWB_SHIFT
    var Pb_tag = bitcast[DType.uint64](Pb) >> TWB_SHIFT
    var hash = Int((Tdb_tag ^ (W_tag ^ Pb_tag)) & UInt64(CACHE_MASK))
    var entry = state.cached_Twb.get(hash, TwbEntry(0, 0, 0, 0.0))
    if entry.iTdb != Tdb_tag or entry.iW != W_tag or entry.iPb != Pb_tag:
        var Tdb_r = bitcast[DType.float64](Tdb_tag << TWB_SHIFT)
        var W_r = bitcast[DType.float64](W_tag << TWB_SHIFT)
        var Pb_r = bitcast[DType.float64](Pb_tag << TWB_SHIFT)
        entry = TwbEntry(
            Tdb_tag, W_tag, Pb_tag, PsyTwbFnTdbWPb_raw(state, Tdb_r, W_r, Pb_r)
        )
        state.cached_Twb[hash] = entry.copy()
    return entry.Twb


def PsyTwbFnTdbWPb_raw(
    mut state: PsyState, TDB: Float64, dW: Float64, Patm: Float64
) -> Float64:
    comptime itmax = 100
    var W = dW
    if W < 0.0:
        W = 1.0e-5
    var tBoil: Float64
    if Patm != state.last_Patm:
        tBoil = PsyTsatFnPb(state, Patm)
        state.last_Patm = Patm
        state.last_tBoil = tBoil
    else:
        tBoil = state.last_tBoil
    var WBT = TDB
    var X1: Float64 = 0.0
    var Y1: Float64 = 0.0
    var icvg = 0
    for iter in range(1, itmax + 1):
        if WBT >= (tBoil - 0.09):
            WBT = tBoil - 0.1
        var PSatstar = PsyPsatFnTemp(state, WBT)
        var Wstar = 0.62198 * PSatstar / (Patm - PSatstar)
        var newW: Float64
        if WBT >= 0.0:
            newW = ((2501.0 - 2.326 * WBT) * Wstar - 1.006 * (TDB - WBT)) / (
                2501.0 + 1.86 * TDB - 4.186 * WBT
            )
        else:
            newW = ((2830.0 - 0.24 * WBT) * Wstar - 1.006 * (TDB - WBT)) / (
                2830.0 + 1.86 * TDB - 2.1 * WBT
            )
        var error = W - newW
        WBT = Iterate(state.iconvTol, WBT, error, X1, Y1, iter, icvg)
        if icvg == 1:
            break
    var TWB = WBT
    if TWB > TDB:
        TWB = TDB
    return TWB


def PsyVFnTdbWPb(TDB: Float64, dW: Float64, PB: Float64) -> Float64:
    var w = _max(dW, 1.0e-5)
    var V = 1.59473e2 * (1.0 + 1.6078 * w) * (1.8 * TDB + 492.0) / PB
    if V < 0.0:
        return 0.83
    return V


def PsyWFnTdbH(TDB: Float64, H: Float64) -> Float64:
    var W = (H - 1.00484e3 * TDB) / (2.50094e6 + 1.85895e3 * TDB)
    if W < 0.0:
        return 1.0e-5
    return W


def PsyPsatFnTemp(mut state: PsyState, T: Float64) -> Float64:
    var Tdb_tag = bitcast[DType.int64](T) >> PSAT_SHIFT
    var hash = Int(Tdb_tag & CACHE_MASK)
    var entry = state.cached_Psat.get(hash, PsatEntry(-1000, 0.0))
    if entry.iTdb != Tdb_tag:
        entry = PsatEntry(
            Tdb_tag, PsyPsatFnTemp_raw(_as_float(Tdb_tag << PSAT_SHIFT))
        )
        state.cached_Psat[hash] = entry.copy()
    return entry.Psat


def PsyPsatFnTemp_raw(T: Float64) -> Float64:
    var Tkel = T + KELVIN
    if Tkel < 173.15:
        return 0.001405102123874164
    elif Tkel < TRIPLE_POINT_KELVIN:
        comptime C1: Float64 = -5674.5359
        comptime C2: Float64 = 6.3925247
        comptime C3: Float64 = -0.9677843e-2
        comptime C4: Float64 = 0.62215701e-6
        comptime C5: Float64 = 0.20747825e-8
        comptime C6: Float64 = -0.9484024e-12
        comptime C7: Float64 = 4.1635019
        return _exp(
            C1 / Tkel
            + C2
            + Tkel * (C3 + Tkel * (C4 + Tkel * (C5 + C6 * Tkel)))
            + C7 * _log(Tkel)
        )
    elif Tkel <= 473.15:
        comptime C8: Float64 = -5800.2206
        comptime C9: Float64 = 1.3914993
        comptime C10: Float64 = -0.048640239
        comptime C11: Float64 = 0.41764768e-4
        comptime C12: Float64 = -0.14452093e-7
        comptime C13: Float64 = 6.5459673
        return _exp(
            C8 / Tkel
            + C9
            + Tkel * (C10 + Tkel * (C11 + Tkel * C12))
            + C13 * _log(Tkel)
        )
    return 1555073.745636215


def PsyTsatFnHPb(mut state: PsyState, H: Float64, Pb: Float64) -> Float64:
    var H_tag = bitcast[DType.int64](H) >> TSAT_HPB_SHIFT
    var Pb_tag = bitcast[DType.int64](Pb) >> TSAT_HPB_SHIFT
    var hash = Int((H_tag ^ Pb_tag) & CACHE_MASK)
    var entry = state.cached_Tsat_HPb.get(hash, TsatEntry(0, 0, 0.0))
    if entry.iH != H_tag or entry.iPb != Pb_tag:
        entry = TsatEntry(H_tag, Pb_tag, PsyTsatFnHPb_raw(state, H, Pb))
        state.cached_Tsat_HPb[hash] = entry.copy()
    return entry.Tsat


def PsyTsatFnHPb_raw(mut state: PsyState, H: Float64, PB: Float64) -> Float64:
    var T: Float64 = 0.0
    var HH = H + 1.78637e4
    var Hloc: Float64
    if H >= 0.0:
        Hloc = _max(0.00001, H)
    else:
        Hloc = _min(-0.00001, H)
    var CaseRange: List[Float64] = [
        -4.24e4,
        -2.2138e4,
        -6.7012e2,
        2.7297e4,
        7.5222e4,
        1.8379e5,
        4.7577e5,
        1.5445e6,
        3.8353e6,
        4.5866e7,
    ]
    var beg = 0
    var end = 9
    while beg + 1 < end:
        var mid = (beg + end) >> 1
        if HH > CaseRange[mid]:
            beg = mid
        else:
            end = mid
    var CaseIndex = beg + 1
    if CaseIndex == 1:
        if HH < -4.24e4:
            HH = -4.24e4
        T = F6(HH, -19.44, 8.53675e-4, -5.12637e-9, -9.85546e-14, -1.00102e-18, -4.2705e-24)
    elif CaseIndex == 2:
        T = F6(HH, -1.94224e1, 8.5892e-4, -4.50709e-9, -6.19492e-14, 8.71734e-20, 8.73051e-24)
    elif CaseIndex == 3:
        T = F6(HH, -1.94224e1, 8.59061e-4, -4.4875e-9, -5.76696e-14, 7.72217e-19, 3.97894e-24)
    elif CaseIndex == 4:
        T = F6(HH, -2.01147e1, 9.04936e-4, -6.83305e-9, 2.3261e-14, 7.27237e-20, -6.31939e-25)
    elif CaseIndex == 5:
        T = F6(HH, -1.82124e1, 8.31683e-4, -6.16461e-9, 3.06411e-14, -8.60964e-20, 1.03003e-25)
    elif CaseIndex == 6:
        T = F6(HH, -1.29419, 3.88538e-4, -1.30237e-9, 2.78254e-15, -3.27225e-21, 1.60969e-27)
    elif CaseIndex == 7:
        T = F6(HH, 2.39214e1, 1.27519e-4, -1.52089e-10, 1.1043e-16, -4.33919e-23, 7.05296e-30)
    elif CaseIndex == 8:
        T = F6(HH, 4.88446e1, 3.85534e-5, -1.78805e-11, 4.87224e-18, -7.15283e-25, 4.36246e-32)
    elif CaseIndex == 9:
        if HH > 4.5866e7:
            HH = 4.5866e7
        T = F7(
            HH,
            7.60565e11,
            5.80534e4,
            -7.36433e-3,
            5.11531e-10,
            -1.93619e-17,
            3.70511e-25,
            -2.77313e-33,
        )
    if abs(PB - 1.0133e5) / 1.0133e5 > 0.01:
        var IterCount = 0
        var T1 = T
        var H1 = PsyHFnTdbW(T1, PsyWFnTdbTwbPb(state, T1, T1, PB))
        var Y1 = H1 - Hloc
        if abs(Y1 / Hloc) <= 0.1e-4:
            T = T1
        else:
            var T2 = T1 * 0.9
            while IterCount <= 30:
                IterCount += 1
                var H2 = PsyHFnTdbW(T2, PsyWFnTdbTwbPb(state, T2, T2, PB))
                var Y2 = H2 - Hloc
                if abs(Y2 / Hloc) <= 0.1e-4 or Y2 == Y1:
                    T = T2
                    break
                var TN = T2 - Y2 / (Y2 - Y1) * (T2 - T1)
                T1 = T2
                T2 = TN
                Y1 = Y2
    return T


def PsyRhovFnTdbRh(mut state: PsyState, Tdb: Float64, RH: Float64) -> Float64:
    return (PsyPsatFnTemp(state, Tdb) * RH) / (461.52 * (Tdb + KELVIN))


def PsyRhFnTdbRhov(mut state: PsyState, Tdb: Float64, Rhovapor: Float64) -> Float64:
    var RHValue: Float64 = 0.0
    if Rhovapor > 0.0:
        RHValue = Rhovapor * 461.52 * (Tdb + KELVIN) / PsyPsatFnTemp(state, Tdb)
    if RHValue < 0.0 or RHValue > 1.0:
        return _clamp(RHValue, 0.01, 1.0)
    return RHValue


def PsyRhFnTdbWPb(
    mut state: PsyState, TDB: Float64, dW: Float64, PB: Float64
) -> Float64:
    var PWS = PsyPsatFnTemp(state, TDB)
    var W = _max(dW, 1.0e-5)
    var U = W / (0.62198 * PWS / (PB - PWS))
    var RHValue = U / (1.0 - (1.0 - U) * (PWS / PB))
    if RHValue < 0.0 or RHValue > 1.0:
        return _clamp(RHValue, 0.01, 1.0)
    return RHValue


def PsyWFnTdpPb(mut state: PsyState, TDP: Float64, PB: Float64) raises -> Float64:
    var PDEW = PsyPsatFnTemp(state, TDP)
    var W = PDEW * 0.62198 / (PB - PDEW)
    if W < 0.0:
        var DeltaT: Float64 = 0.0
        var PDEW1 = PDEW
        var steps = 0
        while PDEW1 >= PB:
            # The C++ never leaves this loop for some inputs; the facade and the port stop at
            # the same step with the same error (ADR-009).
            steps += 1
            if steps > WFNTDPPB_LIMIT:
                raise Error(
                    "std::runtime_error: PsyWFnTdpPb: the saturation pressure stays"
                    " at or above the barometric pressure after 1000000 steps"
                )
            DeltaT += 1.0
            PDEW1 = PsyPsatFnTemp(state, TDP - DeltaT)
        return PDEW1 * 0.62198 / (PB - PDEW1)
    return W


def PsyWFnTdbRhPb(
    mut state: PsyState, TDB: Float64, RH: Float64, PB: Float64
) -> Float64:
    var PDEW = RH * PsyPsatFnTemp(state, TDB)
    var W = PDEW * 0.62198 / _max(PB - PDEW, 1000.0)
    if W < 1.0e-5:
        return 1.0e-5
    return W


def PsyWFnTdbTwbPb(
    mut state: PsyState, TDB: Float64, TWBin: Float64, PB: Float64
) -> Float64:
    var TWB = TWBin
    if TWB > TDB:
        TWB = TDB
    var PWET = PsyPsatFnTemp(state, TWB)
    var WET = 0.62198 * PWET / (PB - PWET)
    var W = ((2501.0 - 2.381 * TWB) * WET - (TDB - TWB)) / (
        2501.0 + 1.805 * TDB - 4.186 * TWB
    )
    if W < 0.0:
        return PsyWFnTdbRhPb(state, TDB, 0.0001, PB)
    return W


def PsyHFnTdbRhPb(
    mut state: PsyState, TDB: Float64, RH: Float64, PB: Float64
) -> Float64:
    return PsyHFnTdbW(TDB, _max(PsyWFnTdbRhPb(state, TDB, RH, PB), 1.0e-5))


def PsyTsatFnPb(mut state: PsyState, Press: Float64) -> Float64:
    var Pb_tag = bitcast[DType.int64](Press) >> TSAT_SHIFT
    var hash = Int(Pb_tag & CACHE_MASK)
    var entry = state.cached_Tsat.get(hash, TsatEntry(0, 0, 0.0))
    if entry.iPb != Pb_tag:
        entry = TsatEntry(entry.iH, Pb_tag, PsyTsatFnPb_raw(state, Press))
        state.cached_Tsat[hash] = entry.copy()
    return entry.Tsat


def PsyTsatFnPb_raw(mut state: PsyState, Press: Float64) -> Float64:
    comptime itmax = 50
    comptime convTol: Float64 = 0.0001
    if Press == state.Press_Save:
        return state.tSat_Save
    state.Press_Save = Press
    var tSat: Float64
    if state.useInterpolationPsychTsatFnPb:
        tSat = CSplineint(1651, Press)
    else:
        tSat = 100.0
        if Press >= 1555000.0:
            tSat = 200.0
        elif Press <= 0.0017:
            tSat = -100.0
        elif Press > 611.000 and Press < 611.25:
            tSat = 0.0
        else:
            var X1: Float64 = 0.0
            var Y1: Float64 = 0.0
            var icvg = 0
            for iter in range(1, itmax + 1):
                var pSat = PsyPsatFnTemp(state, tSat)
                var error = Press - pSat
                tSat = Iterate(convTol, tSat, error, X1, Y1, iter, icvg)
                if icvg == 1:
                    break
    state.tSat_Save = tSat
    return tSat


def CSplineint(n: Int, x: Float64) -> Float64:
    var x_int = _cvttsd2si32(x)
    var j = (x_int >> 6) - 1
    if j < 0:
        j = 0
    if j > (n - 2):
        j = n - 2
    comptime h: Float64 = 64.0
    var tsat_fn_pb_x_j1 = 64 * (j + 1)
    var A = (Float64(tsat_fn_pb_x_j1) - x) / h
    var B = 1.0 - A
    var y_j = bitcast[DType.float64](TSAT_FN_PB_Y[j])
    var y_j1 = bitcast[DType.float64](TSAT_FN_PB_Y[j + 1])
    var d_j = bitcast[DType.float64](TSAT_FN_PB_D2Y[j])
    var d_j1 = bitcast[DType.float64](TSAT_FN_PB_D2Y[j + 1])
    return (
        A * y_j
        + B * y_j1
        + ((A * A * A - A) * d_j + (B * B * B - B) * d_j1) * (h * h) * 0.1666666667
    )


def PsyTdpFnWPb(mut state: PsyState, W: Float64, PB: Float64) -> Float64:
    var W0 = _max(W, 1.0e-5)
    var PDEW = PB * W0 / (0.62198 + W0)
    return PsyTsatFnPb(state, PDEW)


def PsyTdpFnTdbTwbPb(
    mut state: PsyState, TDB: Float64, TWB: Float64, PB: Float64
) -> Float64:
    var W = _max(PsyWFnTdbTwbPb(state, TDB, TWB, PB), 1.0e-5)
    var TDP = PsyTdpFnWPb(state, W, PB)
    if TDP > TWB:
        return TWB
    return TDP


def F6(
    X: Float64,
    A0: Float64,
    A1: Float64,
    A2: Float64,
    A3: Float64,
    A4: Float64,
    A5: Float64,
) -> Float64:
    return A0 + X * (A1 + X * (A2 + X * (A3 + X * (A4 + X * A5))))


def F7(
    X: Float64,
    A0: Float64,
    A1: Float64,
    A2: Float64,
    A3: Float64,
    A4: Float64,
    A5: Float64,
    A6: Float64,
) -> Float64:
    return (A0 + X * (A1 + X * (A2 + X * (A3 + X * (A4 + X * (A5 + X * A6)))))) / 1.0e10


def CPCW(Temperature: Float64) -> Float64:
    return 4180.0


def CPHW(Temperature: Float64) -> Float64:
    return 4180.0


def RhoH2O(TB: Float64) -> Float64:
    return (
        1000.1207
        + 8.3215874e-04 * TB
        - 4.929976e-03 * (TB * TB)
        + 8.4791863e-06 * (TB * TB * TB)
    )


def PsyDeltaHSenFnTdb2Tdb1W(TDB2: Float64, TDB1: Float64, W: Float64) -> Float64:
    return (1.00484e3 + _max(1.0e-5, W) * 1.85895e3) * (TDB2 - TDB1)


def PsyDeltaHSenFnTdb2W2Tdb1W1(
    TDB2: Float64, W2: Float64, TDB1: Float64, W1: Float64
) -> Float64:
    return PsyDeltaHSenFnTdb2Tdb1W(TDB2, TDB1, _min(W1, W2))


# The functions the bridge exports, one fresh PsyState per call (see the facade).


def PsyCpAirFnW(dw: Float64) -> Float64:
    var state = PsyState()
    return PsyCpAirFnW(state, dw)


def PsyCpAirFnW_fast(dw: Float64) -> Float64:
    var state = PsyState()
    return PsyCpAirFnW_fast(state, dw)


def PsyTwbFnTdbWPb(TDB: Float64, dW: Float64, Patm: Float64) -> Float64:
    var state = PsyState()
    return PsyTwbFnTdbWPb(state, TDB, dW, Patm)


def PsyTwbFnTdbWPb_raw(TDB: Float64, dW: Float64, Patm: Float64) -> Float64:
    var state = PsyState()
    return PsyTwbFnTdbWPb_raw(state, TDB, dW, Patm)


def PsyPsatFnTemp(T: Float64) -> Float64:
    var state = PsyState()
    return PsyPsatFnTemp(state, T)


def PsyTsatFnHPb(H: Float64, PB: Float64) -> Float64:
    var state = PsyState()
    return PsyTsatFnHPb(state, H, PB)


def PsyTsatFnHPb_raw(H: Float64, PB: Float64) -> Float64:
    var state = PsyState()
    return PsyTsatFnHPb_raw(state, H, PB)


def PsyRhovFnTdbRh(Tdb: Float64, RH: Float64) -> Float64:
    var state = PsyState()
    return PsyRhovFnTdbRh(state, Tdb, RH)


def PsyRhFnTdbRhov(Tdb: Float64, Rhovapor: Float64) -> Float64:
    var state = PsyState()
    return PsyRhFnTdbRhov(state, Tdb, Rhovapor)


def PsyRhFnTdbWPb(TDB: Float64, dW: Float64, PB: Float64) -> Float64:
    var state = PsyState()
    return PsyRhFnTdbWPb(state, TDB, dW, PB)


def PsyWFnTdpPb(TDP: Float64, PB: Float64) raises -> Float64:
    var state = PsyState()
    return PsyWFnTdpPb(state, TDP, PB)


def PsyWFnTdbRhPb(TDB: Float64, RH: Float64, PB: Float64) -> Float64:
    var state = PsyState()
    return PsyWFnTdbRhPb(state, TDB, RH, PB)


def PsyWFnTdbTwbPb(TDB: Float64, TWBin: Float64, PB: Float64) -> Float64:
    var state = PsyState()
    return PsyWFnTdbTwbPb(state, TDB, TWBin, PB)


def PsyHFnTdbRhPb(TDB: Float64, RH: Float64, PB: Float64) -> Float64:
    var state = PsyState()
    return PsyHFnTdbRhPb(state, TDB, RH, PB)


def PsyTsatFnPb(Press: Float64) -> Float64:
    var state = PsyState()
    return PsyTsatFnPb(state, Press)


def PsyTsatFnPb_raw(Press: Float64) -> Float64:
    var state = PsyState()
    return PsyTsatFnPb_raw(state, Press)


def PsyTdpFnWPb(W: Float64, PB: Float64) -> Float64:
    var state = PsyState()
    return PsyTdpFnWPb(state, W, PB)


def PsyTdpFnTdbTwbPb(TDB: Float64, TWB: Float64, PB: Float64) -> Float64:
    var state = PsyState()
    return PsyTdpFnTdbTwbPb(state, TDB, TWB, PB)


def CSplineintTsatFnPb(x: Float64) -> Float64:
    return CSplineint(1651, x)


def PsyCpAirFnW_then(dw1: Float64, dw2: Float64) -> Float64:
    var state = PsyState()
    _ = PsyCpAirFnW(state, dw1)
    return PsyCpAirFnW(state, dw2)


def PsyCpAirFnW_fast_then(dw1: Float64, dw2: Float64) -> Float64:
    var state = PsyState()
    _ = PsyCpAirFnW_fast(state, dw1)
    return PsyCpAirFnW_fast(state, dw2)


def PsyPsatFnTemp_then(T1: Float64, T2: Float64) -> Float64:
    var state = PsyState()
    _ = PsyPsatFnTemp(state, T1)
    return PsyPsatFnTemp(state, T2)


def PsyTsatFnPb_then(P1: Float64, P2: Float64) -> Float64:
    var state = PsyState()
    _ = PsyTsatFnPb(state, P1)
    return PsyTsatFnPb(state, P2)


def PsyTsatFnPb_raw_then(P1: Float64, P2: Float64) -> Float64:
    var state = PsyState()
    _ = PsyTsatFnPb_raw(state, P1)
    return PsyTsatFnPb_raw(state, P2)


def PsyTsatFnHPb_then(H1: Float64, PB1: Float64, H2: Float64, PB2: Float64) -> Float64:
    var state = PsyState()
    _ = PsyTsatFnHPb(state, H1, PB1)
    return PsyTsatFnHPb(state, H2, PB2)


def PsyTwbFnTdbWPb_then(
    TDB1: Float64,
    dW1: Float64,
    Patm1: Float64,
    TDB2: Float64,
    dW2: Float64,
    Patm2: Float64,
) -> Float64:
    var state = PsyState()
    _ = PsyTwbFnTdbWPb(state, TDB1, dW1, Patm1)
    return PsyTwbFnTdbWPb(state, TDB2, dW2, Patm2)


def PsyTwbFnTdbWPb_raw_then(
    TDB1: Float64,
    dW1: Float64,
    Patm1: Float64,
    TDB2: Float64,
    dW2: Float64,
    Patm2: Float64,
) -> Float64:
    var state = PsyState()
    _ = PsyTwbFnTdbWPb_raw(state, TDB1, dW1, Patm1)
    return PsyTwbFnTdbWPb_raw(state, TDB2, dW2, Patm2)


def PsyTsatFnPb_interp(Press: Float64) -> Float64:
    var state = PsyState()
    state.useInterpolationPsychTsatFnPb = True
    return PsyTsatFnPb(state, Press)
