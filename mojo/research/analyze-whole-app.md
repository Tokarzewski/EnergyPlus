# Rust migration plan: EnergyPlus-MojoPort (Python)

2 packages, 148 source files (31181 lines), 53 test files, 0 UI files, grouped into 29 units.

| Ready | Caution | Blocked | Keep in source language |
| ---: | ---: | ---: | ---: |
| 16 | 12 | 1 | 0 |

## Start here

Best first ports: safe to port (readiness) and worth porting (loops and string work, tests, size).

| # | Unit | Lines | Priority | Readiness | Tests | Bridge | Main risks |
| ---: | --- | ---: | ---: | ---: | ---: | --- | --- |
| 1 | `mojo/oracles/psychrometrics/` | 276 | 75 | 85 | 0 | Mojo (Python extension) | Integer width and overflow (6); Dynamic typing (5); Clock and random numbers (1) |
| 2 | `src/Transition/` | 278 | 74 | 85 | 0 | Mojo (Python extension) | Regexes built at runtime (Mojo has no engine) (2); Dynamic typing (4); Exceptions (1) |
| 3 | `third_party/eigen/scripts/` | 62 | 71 | 92 | 0 | Mojo (Python extension) | String offsets and slicing (1); Hash iteration order (1); Dynamic typing (1) |
| 4 | `doc/cmake/` | 283 | 69 | 88 | 0 | Mojo (Python extension) | Hash iteration order (2); Dynamic typing (1); Exceptions (1) |
| 5 | `scripts/package_tests/` | 275 | 64 | 90 | 0 | Mojo (Python extension) | Dynamic typing (1); Division and modulo (1); Exceptions (12) |
| 6 | `third_party/eigen/debug/gdb/` | 163 | 62 | 82 | 0 | Mojo (Python extension) | String offsets and slicing (1); Dynamic typing (6); Division and modulo (6) |
| 7 | `third_party/gtest/googlemock/scripts/` | 197 | 59 | 78 | 0 | Mojo (Python extension) | Hash iteration order (2); Dynamic typing (9); Division and modulo (2) |
| 8 | `testfiles/API/` | 530 | 54 | 71 | 0 | Mojo (Python extension) | Dynamic typing (7); Class inheritance (1); Concurrency (1) |
| 9 | `third_party/re2/re2/` | 451 | 51 | 51 | 0 | Mojo (Python extension) | String offsets and slicing (3); Division and modulo (28); Dynamic typing (20) |
| 10 | `cmake/` | 613 | 48 | 61 | 0 | Mojo (Python extension) | Hash iteration order (5); String offsets and slicing (1); Regexes built at runtime (Mojo has no engine) (1) |

### `mojo/oracles/psychrometrics/`

276 lines in 2 files, wave 0, priority 75, readiness 85, bridge **Mojo (Python extension)**.

- Leaf: imports no other unit.
- Integer width and overflow x6: `mojo/oracles/psychrometrics/inputs.py:89`, `mojo/oracles/psychrometrics/inputs.py:90`, `mojo/oracles/psychrometrics/inputs.py:97`
- Dynamic typing x5: `mojo/oracles/psychrometrics/gen.py:80`, `mojo/oracles/psychrometrics/gen.py:84`, `mojo/oracles/psychrometrics/inputs.py:27`
- Clock and random numbers x1: `mojo/oracles/psychrometrics/inputs.py:23`

### `src/Transition/`

278 lines in 2 files, wave 0, priority 74, readiness 85, bridge **Mojo (Python extension)**.

- Leaf: imports no other unit.
- Regexes built at runtime (Mojo has no engine) x2: `src/Transition/transition_coil_heating_gas.py:69`, `src/Transition/transition_coil_heating_gas.py:70`
- Dynamic typing x4: `src/Transition/table_convert.py:60`, `src/Transition/table_convert.py:78`, `src/Transition/transition_coil_heating_gas.py:60`
- Exceptions x1: `src/Transition/transition_coil_heating_gas.py:67`

### `third_party/eigen/scripts/`

62 lines in 1 files, wave 0, priority 71, readiness 92, bridge **Mojo (Python extension)**.

- Leaf: imports no other unit.
- String offsets and slicing x1: `third_party/eigen/scripts/relicense.py:47`
- Hash iteration order x1: `third_party/eigen/scripts/relicense.py:44`
- Dynamic typing x1: `third_party/eigen/scripts/relicense.py:46`

### `doc/cmake/`

283 lines in 2 files, wave 0, priority 69, readiness 88, bridge **Mojo (Python extension)**.

- Leaf: imports no other unit.
- Hash iteration order x2: `doc/cmake/fix_chunked_html.py:179`, `doc/cmake/fix_chunked_html.py:195`
- Dynamic typing x1: `doc/cmake/build_search_index.py:66`
- Exceptions x1: `doc/cmake/fix_chunked_html.py:247`

### `scripts/package_tests/`

275 lines in 1 files, wave 0, priority 64, readiness 90, bridge **Mojo (Python extension)**.

- 6 imports use aliases or virtual modules and were not followed.
- Leaf: imports no other unit.
- Dynamic typing x1: `scripts/package_tests/runner.py:139`
- Division and modulo x1: `scripts/package_tests/runner.py:167`
- Exceptions x12: `scripts/package_tests/runner.py:140`, `scripts/package_tests/runner.py:164`, `scripts/package_tests/runner.py:167`

## Order by package

Packages come after the workspace packages they use. Inside a package, port by wave: a unit's imports are in earlier waves.

### 1. EnergyPlus-MojoPort (`.`, portable, 52 test files)

| Wave | Unit | Status | Lines | Readiness | Bridge | Main risks |
| ---: | --- | --- | ---: | ---: | --- | --- |
| 0 | `third_party/gtest/googlemock/scripts/generator/` | ready | 25 | 100 | Mojo (Python extension) | - |
| 0 | `tst/EnergyPlus/api/TestRuntimeReleasesTheGIL/` | ready | 55 | 99 | Mojo (Python extension) | - |
| 0 | `scripts/package_tests/ep_testing/` | caution | 93 | 98 | Mojo (Python extension) | Class inheritance (3) |
| 0 | `cmake/codesign_doc/` | ready | 178 | 95 | Mojo (Python extension) | Exceptions (1) |
| 0 | `doc/readthedocs/sphinx/` | ready | 266 | 95 | Mojo (Python extension) | Exceptions (13) |
| 0 | `third_party/eigen/scripts/` | ready | 62 | 92 | Mojo (Python extension) | String offsets and slicing (1); Hash iteration order (1) |
| 0 | `scripts/package_tests/` | ready | 275 | 90 | Mojo (Python extension) | Dynamic typing (1); Division and modulo (1) |
| 0 | `doc/cmake/` | ready | 283 | 88 | Mojo (Python extension) | Hash iteration order (2); Dynamic typing (1) |
| 0 | `third_party/re2/benchlog/` | caution | 70 | 87 | Mojo (Python extension) | String offsets and slicing (4); Dynamic typing (2) |
| 0 | `mojo/oracles/psychrometrics/` | ready | 276 | 85 | Mojo (Python extension) | Integer width and overflow (6); Dynamic typing (5) |
| 0 | `src/Transition/` | ready | 278 | 85 | Mojo (Python extension) | Regexes built at runtime (Mojo has no engine) (2); Dynamic typing (4) |
| 0 | `third_party/eigen/debug/gdb/` | ready | 163 | 82 | Mojo (Python extension) | String offsets and slicing (1); Dynamic typing (6) |
| 0 | `third_party/gtest/googlemock/scripts/` | ready | 197 | 78 | Mojo (Python extension) | Hash iteration order (2); Dynamic typing (9) |
| 0 | `testfiles/API/` | ready | 530 | 71 | Mojo (Python extension) | Dynamic typing (7); Class inheritance (1) |
| 0 | `scripts/diagnostics/` | caution | 514 | 65 | Mojo (Python extension) | String offsets and slicing (1); Division and modulo (12) |
| 0 | `cmake/` | ready | 613 | 61 | Mojo (Python extension) | Hash iteration order (5); String offsets and slicing (1) |
| 0 | `tst/EnergyPlus/api/` | ready | 721 | 52 | Mojo (Python extension) | String offsets and slicing (9); Division and modulo (22) |
| 0 | `third_party/re2/re2/` | ready | 451 | 51 | Mojo (Python extension) | String offsets and slicing (3); Division and modulo (28) |
| 0 | `idd/schema/` | caution | 1262 | 30 | Mojo (Python extension) | String offsets and slicing (10); Dynamic typing (26) |
| 0 | `workflows/` | caution | 1487 | 13 | Mojo (Python extension) | String offsets and slicing (21); Dynamic typing (21) |
| 0 | `doc/tools/` | caution | 2121 | 0 | Mojo (Python extension) | String offsets and slicing (28); Hash iteration order (3) |
| 0 | `scripts/dev/` | caution | 7773 | 0 | Mojo (Python extension) | String offsets and slicing (62); Hash iteration order (48) |
| 0 | `src/EnergyPlus/api/` | caution | 3458 | 0 | Mojo (Python extension) | Dynamic typing (69); Division and modulo (10) |
| 0 | `testfiles/` | caution | 4725 | 0 | Mojo (Python extension) | Dynamic typing (133); Class inheritance (53) |
| 0 | `third_party/gtest/googlemock/scripts/generator/cpp/` | caution | 2031 | 0 | Mojo (Python extension) | String offsets and slicing (56); Hash iteration order (16) |
| 0 | `third_party/gtest/googletest/scripts/` | caution | 2312 | 0 | Mojo (Python extension) | String offsets and slicing (18); Regexes built at runtime (Mojo has no engine) (2) |
| 1 | `bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Resources/` | blocked | 274 | 74 | Mojo (Python extension) | Dynamic code (eval, new Function, computed import) (2); Dynamic typing (4) |

### 2. third_party/EP-Launch-Lite (`third_party/EP-Launch-Lite`, portable, 1 test files)

| Wave | Unit | Status | Lines | Readiness | Bridge | Main risks |
| ---: | --- | --- | ---: | ---: | --- | --- |
| 0 | `third_party/EP-Launch-Lite/EPLaunchLite/` | caution | 673 | 31 | Mojo (Python extension) | String offsets and slicing (1); Dynamic typing (25) |
| 1 | `third_party/EP-Launch-Lite/EP-Launch-Lite.py` | ready | 15 | 100 | Mojo (Python extension) | - |

## PyPI dependencies

| Package | Units | Mojo | Fit | Note |
| --- | ---: | --- | --- | --- |
| `pyenergyplus` | 6 | ? | unknown |  |
| `gtk` | 3 | ? | unknown |  |
| `sets` | 2 | ? | unknown |  |
| `urllib2` | 2 | ? | unknown |  |
| `--builtin--` | 1 | ? | unknown |  |
| `auditor` | 1 | ? | unknown |  |
| `base-hook` | 1 | ? | unknown |  |
| `common` | 1 | ? | unknown |  |
| `cookielib` | 1 | ? | unknown |  |
| `energyplus-api-helpers` | 1 | ? | unknown |  |
| `energyplus-regressions` | 1 | ? | unknown |  |
| `energypluspath` | 1 | ? | unknown |  |
| `energyplusthread` | 1 | ? | unknown |  |
| `eplaunch` | 1 | ? | unknown |  |
| `filetypes` | 1 | ? | unknown |  |
| `fuse-gtest-files` | 1 | ? | unknown |  |
| `git` | 1 | ? | unknown |  |
| `gobject` | 1 | ? | unknown |  |
| `idd-parser` | 1 | ? | unknown |  |
| `idd-parser-library` | 1 | ? | unknown |  |
| `idf-parser-library` | 1 | ? | unknown |  |
| `idf-summary-class` | 1 | ? | unknown |  |
| `international` | 1 | ? | unknown |  |
| `licensetext` | 1 | ? | unknown |  |
| `matplotlib` | 1 | ? | unknown |  |
| `md5` | 1 | ? | unknown |  |
| `modify-schema` | 1 | ? | unknown |  |
| `packaging` | 1 | ? | unknown |  |
| `settings` | 1 | ? | unknown |  |
| `six` | 1 | ? | unknown |  |
| `tabulate` | 1 | ? | unknown |  |
| `this-does-not-exist` | 1 | ? | unknown |  |
| `unicode` | 1 | ? | unknown |  |
| `urlparse` | 1 | ? | unknown |  |
| `bs4` | 1 | python:bs4 | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |
| `numpy` | 1 | python:numpy | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |
| `pandas` | 1 | python:pandas | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |
| `requests` | 1 | python:requests | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |
| `tqdm` | 1 | python:tqdm | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |

## Blocked

- `bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Resources/`: Uses dynamic code (eval, new Function or computed imports).

## Risk guide

- **String offsets and slicing** (High): JS indexes strings in UTF-16 code units, Rust in UTF-8 bytes. Offsets that cross the boundary must be converted, or non-ASCII text gets wrong ranges silently.
- **Regexes (Mojo has no engine; lookaround, backreferences, `y`)** (High): Mojo's standard library has no regex engine: rewrite the pattern by hand, or run it through Python's `re` over CPython interop, which a lifted binary then still needs. Lookaround and backreferences make a hand rewrite harder, and `re` has no `y` flag. Test either on non-ASCII text: `\w`, `\b` and case-insensitive matching differ between engines even where a pattern compiles. JS `/i` without `u` never matches a non-ASCII letter to an ASCII one, `re.IGNORECASE` on a `str` does (`ſ` matches `s`, the Kelvin sign `K` matches `k`): add `re.ASCII`, or compare ASCII letters by hand.
- **Regexes built at runtime (Mojo has no engine)** (High): Patterns come from data or config in the original's syntax at runtime. Mojo has no regex engine, and Python's `re` reads some of that syntax differently, so user-visible behavior can change. Pin it with tests on real patterns.
- **Dynamic code (eval, new Function, computed import)** (High): eval, new Function and computed imports have no Rust equivalent. Keep this part in JS or replace it with an explicit registry.
- **Dynamic typing** (Medium): Values whose shape is checked at runtime need an explicit Rust enum or `serde_json::Value`.
- **Exceptions** (Low): Thrown errors become `Result`. Errors crossing the bridge must map back to the same JS error shape.
- **Generators** (Medium): Lazy generators become iterators, or return a collected Vec across the bridge.
- **Class inheritance** (Medium): Class hierarchies become traits plus composition; `instanceof` checks become enums.
- **Reflection and prototypes** (Medium): Proxy, Reflect, Symbol and prototype tricks need a redesign, not a translation.
- **Number semantics** (Low): JS numbers are f64; bitwise ops truncate to i32; parseInt is lenient. Pick Rust integer types deliberately. Printing differs: `${n}` gives `1e+21`, `1e-7` and `0` for -0 where Rust's `{}` does not, so use `js::number_to_string`. `Math.round` rounds halves up (-2.5 gives -2), Rust's `round` away from zero: use `js::math_round`. `toFixed` rounds exact halves up ((2.5).toFixed(0) is "3"), Rust's `{:.0}` to even.
- **Integer width and overflow** (Medium): Python ints never overflow; C, Go and Java ints wrap or are undefined on overflow. Pick i64, i128 or a bignum crate deliberately, and use wrapping_* where the source wraps.
- **Division and modulo** (Medium): Python `//` and `%` floor toward negative infinity; Rust `/` and `%` truncate: use `div_euclid`/`rem_euclid` or explicit floor math. C division by zero is undefined.
- **Hash iteration order** (High): Set and map iteration order comes from the source language's hash function. A port cannot reproduce it: sort before output, or make the order part of the contract.
- **Concurrency** (Medium): Threads, goroutines and locks need a design in Rust (channels, Send/Sync), not a line-by-line translation; keep concurrency in the caller where possible.
- **Clock and random numbers** (Low): Results that depend on the time or on random numbers differ on every run, so a plain recording cannot pin them down. Record with `record --pin-clock` (TS/JS with the node bridge, Python): `Date.now()`, `new Date()` and `Math.random` (`time.time`, `datetime.now` and `random`) then return fixed values during record, diff and gate, and the port reads the same ones from `pinned.mojo` (`now_ms()`, `random()`, a documented mulberry32; `src/port/pinned.rs` for a Rust port). Or pass the time and the seed in as parameters.

## Whole app

Shape: **cli**.

| Entry point | Kind | Found from |
| --- | --- | --- |
| `cmake/PythonFixUpTclTk.py` | cli | `if __name__ == "__main__"` at cmake/PythonFixUpTclTk.py:102 |
| `cmake/PythonInstallCLITools.py` | cli | `if __name__ == "__main__"` at cmake/PythonInstallCLITools.py:89 |
| `cmake/ReverseDDPostProcess.py` | cli | `if __name__ == "__main__"` at cmake/ReverseDDPostProcess.py:172 |
| `doc/cmake/build_search_index.py` | cli | `if __name__ == "__main__"` at doc/cmake/build_search_index.py:85 |
| `doc/cmake/fix_chunked_html.py` | cli | `if __name__ == "__main__"` at doc/cmake/fix_chunked_html.py:246 |
| `doc/tools/parse_ems_actuators.py` | cli | `if __name__ == "__main__"` at doc/tools/parse_ems_actuators.py:292 |
| `doc/tools/parse_latex_log.py` | cli | `if __name__ == "__main__"` at doc/tools/parse_latex_log.py:514 |
| `idd/schema/generate_epJSON_schema.py` | cli | `if __name__ == "__main__"` at idd/schema/generate_epJSON_schema.py:99 |
| `mojo/oracles/psychrometrics/gen.py` | cli | `if __name__ == "__main__"` at mojo/oracles/psychrometrics/gen.py:174 |
| `scripts/dev/adjust_ctests_costs.py` | cli | `if __name__ == "__main__"` at scripts/dev/adjust_ctests_costs.py:269 |
| `scripts/dev/analyze_state.py` | cli | `if __name__ == "__main__"` at scripts/dev/analyze_state.py:179 |
| `scripts/dev/build_regression_summary.py` | cli | `if __name__ == "__main__"` at scripts/dev/build_regression_summary.py:98 |
| `scripts/dev/check_constexpr.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_constexpr.py:501 |
| `scripts/dev/check_error_summary_increment.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_error_summary_increment.py:426 |
| `scripts/dev/check_for_bom_in_idfs.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_for_bom_in_idfs.py:96 |
| `scripts/dev/check_for_c_style_comments.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_for_c_style_comments.py:98 |
| `scripts/dev/check_for_enum_scope_usage.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_for_enum_scope_usage.py:384 |
| `scripts/dev/check_for_malformed_enums.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_for_malformed_enums.py:375 |
| `scripts/dev/check_for_switch_case_parentheses.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_for_switch_case_parentheses.py:99 |
| `scripts/dev/check_for_tabs.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_for_tabs.py:98 |
| `scripts/dev/check_format_strings.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_format_strings.py:446 |
| `scripts/dev/check_non_utf8.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_non_utf8.py:159 |
| `scripts/dev/check_stray_fields_in_idd.py` | cli | `if __name__ == "__main__"` at scripts/dev/check_stray_fields_in_idd.py:118 |
| `scripts/dev/colorize_cppcheck_results.py` | cli | `if __name__ == "__main__"` at scripts/dev/colorize_cppcheck_results.py:145 |
| `scripts/dev/compare_output_reports.py` | cli | `if __name__ == "__main__"` at scripts/dev/compare_output_reports.py:225 |
| `scripts/dev/ensure_unique_html_tables.py` | cli | `if __name__ == "__main__"` at scripts/dev/ensure_unique_html_tables.py:115 |
| `scripts/dev/find_byref_bool_override.py` | cli | `if __name__ == "__main__"` at scripts/dev/find_byref_bool_override.py:582 |
| `scripts/dev/find_included_cc_files.py` | cli | `if __name__ == "__main__"` at scripts/dev/find_included_cc_files.py:101 |
| `scripts/dev/gha_regressions.py` | cli | `if __name__ == "__main__"` at scripts/dev/gha_regressions.py:576 |
| `scripts/dev/license-check.py` | cli | `if __name__ == "__main__"` at scripts/dev/license-check.py:159 |
| `scripts/dev/license-update.py` | cli | `if __name__ == "__main__"` at scripts/dev/license-update.py:179 |
| `scripts/dev/licensetext.py` | cli | `if __name__ == "__main__"` at scripts/dev/licensetext.py:456 |
| `scripts/dev/make_pretty.py` | cli | `if __name__ == "__main__"` at scripts/dev/make_pretty.py:161 |
| `scripts/dev/update_gha_actions.py` | cli | `if __name__ == "__main__"` at scripts/dev/update_gha_actions.py:133 |
| `scripts/dev/update_nist_escalation.py` | cli | `if __name__ == "__main__"` at scripts/dev/update_nist_escalation.py:271 |
| `scripts/dev/validate_idd_units.py` | cli | `if __name__ == "__main__"` at scripts/dev/validate_idd_units.py:149 |
| `scripts/dev/verify_idfs_in_cmake.py` | cli | `if __name__ == "__main__"` at scripts/dev/verify_idfs_in_cmake.py:137 |
| `scripts/dev/verify_signature.py` | cli | `if __name__ == "__main__"` at scripts/dev/verify_signature.py:265 |
| `scripts/diagnostics/afn_auditor.py` | cli | `if __name__ == "__main__"` at scripts/diagnostics/afn_auditor.py:435 |
| `scripts/package_tests/runner.py` | cli | `if __name__ == "__main__"` at scripts/package_tests/runner.py:299 |
| `src/EnergyPlus/api/plugin_tester.py` | cli | `if __name__ == "__main__"` at src/EnergyPlus/api/plugin_tester.py:292 |
| `src/Transition/transition_coil_heating_gas.py` | cli | `if __name__ == "__main__"` at src/Transition/transition_coil_heating_gas.py:100 |
| `testfiles/API/tk_gui_demonstration.py` | cli | `if __name__ == "__main__"` at testfiles/API/tk_gui_demonstration.py:124 |
| `third_party/gtest/googlemock/scripts/fuse_gmock_files.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googlemock/scripts/fuse_gmock_files.py:255 |
| `third_party/gtest/googlemock/scripts/generator/cpp/ast.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googlemock/scripts/generator/cpp/ast.py:1772 |
| `third_party/gtest/googlemock/scripts/generator/cpp/gmock_class.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googlemock/scripts/generator/cpp/gmock_class.py:246 |
| `third_party/gtest/googlemock/scripts/generator/cpp/tokenize.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googlemock/scripts/generator/cpp/tokenize.py:270 |
| `third_party/gtest/googlemock/scripts/generator/gmock_gen.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googlemock/scripts/generator/gmock_gen.py:23 |
| `third_party/gtest/googletest/scripts/fuse_gtest_files.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googletest/scripts/fuse_gtest_files.py:252 |
| `third_party/gtest/googletest/scripts/gen_gtest_pred_impl.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googletest/scripts/gen_gtest_pred_impl.py:732 |
| `third_party/gtest/googletest/scripts/release_docs.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googletest/scripts/release_docs.py:157 |
| `third_party/gtest/googletest/scripts/run_with_path.py` | cli | `if __name__ == "__main__"` at third_party/gtest/googletest/scripts/run_with_path.py:31 |
| `third_party/gtest/googletest/scripts/upload.py` | cli | `if __name__ == "__main__"` at third_party/gtest/googletest/scripts/upload.py:1401 |
| `third_party/gtest/googletest/scripts/upload_gtest.py` | cli | `if __name__ == '__main__'` at third_party/gtest/googletest/scripts/upload_gtest.py:77 |
| `third_party/re2/benchlog/benchplot.py` | cli | `if __name__ == '__main__'` at third_party/re2/benchlog/benchplot.py:83 |
| `third_party/re2/re2/make_unicode_casefold.py` | cli | `if __name__ == '__main__'` at third_party/re2/re2/make_unicode_casefold.py:150 |
| `third_party/re2/re2/make_unicode_groups.py` | cli | `if __name__ == '__main__'` at third_party/re2/re2/make_unicode_groups.py:116 |

### Every dependency

| Dependency | Declared | Used by | Mojo | Fit | Note |
| --- | --- | --- | --- | --- | --- |
| `pyenergyplus` | no | 6 | ? | unknown |  |
| `gtk` | no | 3 | ? | unknown |  |
| `sets` | no | 2 | ? | unknown |  |
| `urllib2` | no | 2 | ? | unknown |  |
| `--builtin--` | no | 1 | ? | unknown |  |
| `auditor` | no | 1 | ? | unknown |  |
| `base-hook` | no | 1 | ? | unknown |  |
| `common` | no | 1 | ? | unknown |  |
| `cookielib` | no | 1 | ? | unknown |  |
| `energyplus-api-helpers` | no | 1 | ? | unknown |  |
| `energyplus-regressions` | no | 1 | ? | unknown |  |
| `energypluspath` | no | 1 | ? | unknown |  |
| `energyplusthread` | no | 1 | ? | unknown |  |
| `eplaunch` | no | 1 | ? | unknown |  |
| `filetypes` | no | 1 | ? | unknown |  |
| `fuse-gtest-files` | no | 1 | ? | unknown |  |
| `git` | no | 1 | ? | unknown |  |
| `gobject` | no | 1 | ? | unknown |  |
| `idd-parser` | no | 1 | ? | unknown |  |
| `idd-parser-library` | no | 1 | ? | unknown |  |
| `idf-parser-library` | no | 1 | ? | unknown |  |
| `idf-summary-class` | no | 1 | ? | unknown |  |
| `international` | no | 1 | ? | unknown |  |
| `licensetext` | no | 1 | ? | unknown |  |
| `matplotlib` | no | 1 | ? | unknown |  |
| `md5` | no | 1 | ? | unknown |  |
| `modify-schema` | no | 1 | ? | unknown |  |
| `packaging` | no | 1 | ? | unknown |  |
| `settings` | no | 1 | ? | unknown |  |
| `six` | no | 1 | ? | unknown |  |
| `tabulate` | no | 1 | ? | unknown |  |
| `this-does-not-exist` | no | 1 | ? | unknown |  |
| `unicode` | no | 1 | ? | unknown |  |
| `urlparse` | no | 1 | ? | unknown |  |
| `wheel` | yes | 0 | ? | unknown |  |
| `bs4` | no | 1 | python:bs4 | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |
| `numpy` | no | 1 | python:numpy | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |
| `pandas` | no | 1 | python:pandas | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |
| `requests` | no | 1 | python:requests | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |
| `tqdm` | no | 1 | python:tqdm | good | The same library through CPython interop: a lifted binary still needs CPython and the package. |

### Pieces, in port order

- wave 0: `cmake/` (613 lines)
- wave 0: `cmake/codesign_doc/` (178 lines)
- wave 0: `doc/cmake/` (283 lines)
- wave 0: `doc/readthedocs/sphinx/` (266 lines)
- wave 0: `doc/tools/` (2121 lines)
- wave 0: `idd/schema/` (1262 lines)
- wave 0: `mojo/oracles/psychrometrics/` (276 lines)
- wave 0: `scripts/dev/` (7773 lines)
- wave 0: `scripts/diagnostics/` (514 lines)
- wave 0: `scripts/package_tests/` (275 lines)
- wave 0: `scripts/package_tests/ep_testing/` (93 lines)
- wave 0: `src/EnergyPlus/api/` (3458 lines)
- wave 0: `src/Transition/` (278 lines)
- wave 0: `testfiles/` (4725 lines)
- wave 0: `testfiles/API/` (530 lines)
- wave 0: `third_party/EP-Launch-Lite/EPLaunchLite/` (673 lines)
- wave 0: `third_party/eigen/debug/gdb/` (163 lines)
- wave 0: `third_party/eigen/scripts/` (62 lines)
- wave 0: `third_party/gtest/googlemock/scripts/` (197 lines)
- wave 0: `third_party/gtest/googlemock/scripts/generator/` (25 lines)
- wave 0: `third_party/gtest/googlemock/scripts/generator/cpp/` (2031 lines)
- wave 0: `third_party/gtest/googletest/scripts/` (2312 lines)
- wave 0: `third_party/re2/benchlog/` (70 lines)
- wave 0: `third_party/re2/re2/` (451 lines)
- wave 0: `tst/EnergyPlus/api/` (721 lines)
- wave 0: `tst/EnergyPlus/api/TestRuntimeReleasesTheGIL/` (55 lines)
- wave 0: `workflows/` (1487 lines)
- wave 1: `bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Resources/` (274 lines)
- wave 1: `third_party/EP-Launch-Lite/EP-Launch-Lite.py` (15 lines)

### Decisions for the user

**D1** (shape): The app is a cli, entered through cmake/PythonFixUpTclTk.py, cmake/PythonInstallCLITools.py, cmake/ReverseDDPostProcess.py, doc/cmake/build_search_index.py, doc/cmake/fix_chunked_html.py, doc/tools/parse_ems_actuators.py, doc/tools/parse_latex_log.py, idd/schema/generate_epJSON_schema.py, mojo/oracles/psychrometrics/gen.py, scripts/dev/adjust_ctests_costs.py, scripts/dev/analyze_state.py, scripts/dev/build_regression_summary.py, scripts/dev/check_constexpr.py, scripts/dev/check_error_summary_increment.py, scripts/dev/check_for_bom_in_idfs.py, scripts/dev/check_for_c_style_comments.py, scripts/dev/check_for_enum_scope_usage.py, scripts/dev/check_for_malformed_enums.py, scripts/dev/check_for_switch_case_parentheses.py, scripts/dev/check_for_tabs.py, scripts/dev/check_format_strings.py, scripts/dev/check_non_utf8.py, scripts/dev/check_stray_fields_in_idd.py, scripts/dev/colorize_cppcheck_results.py, scripts/dev/compare_output_reports.py, scripts/dev/ensure_unique_html_tables.py, scripts/dev/find_byref_bool_override.py, scripts/dev/find_included_cc_files.py, scripts/dev/gha_regressions.py, scripts/dev/license-check.py, scripts/dev/license-update.py, scripts/dev/licensetext.py, scripts/dev/make_pretty.py, scripts/dev/update_gha_actions.py, scripts/dev/update_nist_escalation.py, scripts/dev/validate_idd_units.py, scripts/dev/verify_idfs_in_cmake.py, scripts/dev/verify_signature.py, scripts/diagnostics/afn_auditor.py, scripts/package_tests/runner.py, src/EnergyPlus/api/plugin_tester.py, src/Transition/transition_coil_heating_gas.py, testfiles/API/tk_gui_demonstration.py, third_party/gtest/googlemock/scripts/fuse_gmock_files.py, third_party/gtest/googlemock/scripts/generator/cpp/ast.py, third_party/gtest/googlemock/scripts/generator/cpp/gmock_class.py, third_party/gtest/googlemock/scripts/generator/cpp/tokenize.py, third_party/gtest/googlemock/scripts/generator/gmock_gen.py, third_party/gtest/googletest/scripts/fuse_gtest_files.py, third_party/gtest/googletest/scripts/gen_gtest_pred_impl.py, third_party/gtest/googletest/scripts/release_docs.py, third_party/gtest/googletest/scripts/run_with_path.py, third_party/gtest/googletest/scripts/upload.py, third_party/gtest/googletest/scripts/upload_gtest.py, third_party/re2/benchlog/benchplot.py, third_party/re2/re2/make_unicode_casefold.py, third_party/re2/re2/make_unicode_groups.py. Port every entry point, in that shape?

> Yes: a clap front door (`app front-door`) takes every command over first

**D2** (blocked bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Resources/): bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Resources/ is blocked: Uses dynamic code (eval, new Function or computed imports). Rework that part in Rust, or keep the unit outside?

> Research the blocker first; then port it with the piece that uses it

**D3** (dependency pyenergyplus): What replaces pyenergyplus in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/pyenergyplus.md before porting what uses it

**D4** (dependency gtk): What replaces gtk in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/gtk.md before porting what uses it

**D5** (dependency sets): What replaces sets in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/sets.md before porting what uses it

**D6** (dependency urllib2): What replaces urllib2 in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/urllib2.md before porting what uses it

**D7** (dependency --builtin--): What replaces --builtin-- in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/--builtin--.md before porting what uses it

**D8** (dependency auditor): What replaces auditor in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/auditor.md before porting what uses it

**D9** (dependency base-hook): What replaces base-hook in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/base-hook.md before porting what uses it

**D10** (dependency common): What replaces common in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/common.md before porting what uses it

**D11** (dependency cookielib): What replaces cookielib in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/cookielib.md before porting what uses it

**D12** (dependency energyplus-api-helpers): What replaces energyplus-api-helpers in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/energyplus-api-helpers.md before porting what uses it

**D13** (dependency energyplus-regressions): What replaces energyplus-regressions in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/energyplus-regressions.md before porting what uses it

**D14** (dependency energypluspath): What replaces energypluspath in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/energypluspath.md before porting what uses it

**D15** (dependency energyplusthread): What replaces energyplusthread in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/energyplusthread.md before porting what uses it

**D16** (dependency eplaunch): What replaces eplaunch in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/eplaunch.md before porting what uses it

**D17** (dependency filetypes): What replaces filetypes in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/filetypes.md before porting what uses it

**D18** (dependency fuse-gtest-files): What replaces fuse-gtest-files in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/fuse-gtest-files.md before porting what uses it

**D19** (dependency git): What replaces git in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/git.md before porting what uses it

**D20** (dependency gobject): What replaces gobject in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/gobject.md before porting what uses it

**D21** (dependency idd-parser): What replaces idd-parser in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/idd-parser.md before porting what uses it

**D22** (dependency idd-parser-library): What replaces idd-parser-library in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/idd-parser-library.md before porting what uses it

**D23** (dependency idf-parser-library): What replaces idf-parser-library in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/idf-parser-library.md before porting what uses it

**D24** (dependency idf-summary-class): What replaces idf-summary-class in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/idf-summary-class.md before porting what uses it

**D25** (dependency international): What replaces international in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/international.md before porting what uses it

**D26** (dependency licensetext): What replaces licensetext in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/licensetext.md before porting what uses it

**D27** (dependency matplotlib): What replaces matplotlib in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/matplotlib.md before porting what uses it

**D28** (dependency md5): What replaces md5 in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/md5.md before porting what uses it

**D29** (dependency modify-schema): What replaces modify-schema in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/modify-schema.md before porting what uses it

**D30** (dependency packaging): What replaces packaging in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/packaging.md before porting what uses it

**D31** (dependency settings): What replaces settings in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/settings.md before porting what uses it

**D32** (dependency six): What replaces six in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/six.md before porting what uses it

**D33** (dependency tabulate): What replaces tabulate in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/tabulate.md before porting what uses it

**D34** (dependency this-does-not-exist): What replaces this-does-not-exist in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/this-does-not-exist.md before porting what uses it

**D35** (dependency unicode): What replaces unicode in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/unicode.md before porting what uses it

**D36** (dependency urlparse): What replaces urlparse in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/urlparse.md before porting what uses it

**D37** (dependency wheel): What replaces wheel in Mojo (declared, no unit imports it): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/wheel.md before porting what uses it

