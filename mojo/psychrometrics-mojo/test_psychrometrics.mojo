# Cases reasoned from the C++ that the generated inputs reach only by chance. The recorded
# cases in cases.jsonl are the proof; these pin the rules behind a few of them.

from std.math import nan
from std.memory import bitcast
from std.testing import assert_equal, assert_true

import port


def test_int_conversion_is_x86_cvttsd2si() raises:
    # static_cast<int>(x) compiles to cvttsd2si: truncation, and INT_MIN out of range.
    assert_equal(port._cvttsd2si32(-3.7), -3)
    assert_equal(port._cvttsd2si32(105663.9), 105663)
    assert_equal(port._cvttsd2si32(5.0e9), -2147483648)
    assert_equal(port._cvttsd2si32(2147483648.0), -2147483648)
    assert_equal(port._cvttsd2si32(-2147483648.9), -2147483648)
    assert_equal(port._cvttsd2si32(nan[DType.float64]()), -2147483648)


def test_initial_cache_entries() raises:
    # cached_Tsat starts with iPb == 0 and Tsat == 0, so +0 Pa hits that entry.
    assert_equal(port.PsyTsatFnPb(0.0), 0.0)
    assert_equal(port.PsyTsatFnPb_raw(0.0), -100.0)
    # PsyCpAirFnW's statics start at dwSave == cpaSave == -100.
    assert_equal(port.PsyCpAirFnW(-100.0), -100.0)


def test_second_call_sees_the_first() raises:
    # Two pressures with the same 28-bit-shifted tag share a PsyTsatFnPb cache slot: the
    # second call returns the first call's result.
    var p: Float64 = 101325.0
    var q = bitcast[DType.float64](bitcast[DType.uint64](p) + 1)
    assert_equal(port.PsyTsatFnPb_then(p, q), port.PsyTsatFnPb(p))
    assert_equal(port.PsyCpAirFnW_then(0.01, 0.01), port.PsyCpAirFnW(0.01))


def test_dew_point_that_never_falls_below_the_pressure() raises:
    var raised = False
    try:
        _ = port.PsyWFnTdpPb(20.0, 0.0)
    except e:
        raised = True
        assert_true(String(e).startswith("std::runtime_error: PsyWFnTdpPb"))
    assert_true(raised)


def test_negative_density_is_fatal() raises:
    # EP_psych_errors is on in Release: a negative density ends the simulation.
    var raised = False
    try:
        _ = port.PsyRhoAirFnPbTdbW_state(-1.0, 20.0, 0.01)
    except e:
        raised = True
        assert_equal(String(e), port.FATAL_ERROR)
    assert_true(raised)
    # The overload without the state has no check.
    assert_true(port.PsyRhoAirFnPbTdbW(-1.0, 20.0, 0.01) < 0.0)


def test_constants() raises:
    assert_equal(port.CPCW(-5.0), 4180.0)
    assert_equal(port.CPHW(95.0), 4180.0)


def main() raises:
    test_int_conversion_is_x86_cvttsd2si()
    test_initial_cache_entries()
    test_second_call_sees_the_first()
    test_dew_point_that_never_falls_below_the_pressure()
    test_negative_density_is_fatal()
    test_constants()
    print("test_psychrometrics: 6 groups passed")
