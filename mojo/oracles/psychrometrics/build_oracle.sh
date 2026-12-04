#!/usr/bin/env bash
# Builds oracle/libep_psy_oracle.so: the real EnergyPlus Psychrometrics (oracle/ep_psy_oracle.cc
# over the static libraries of an EnergyPlus build), compiled with the flags that build uses
# for src/EnergyPlus/Psychrometrics.cc. Prints the CXXFLAGS mojo-anything needs to link the
# facade against it.
#
# EP_BUILD is an EnergyPlus build of this checkout (default <repo>/build):
#   cmake -S <repo> -B <build> -G Ninja -DCMAKE_BUILD_TYPE=Release -DLINK_WITH_PYTHON=OFF \
#         -DBUILD_FORTRAN=OFF -DBUILD_TESTING=OFF && ninja -C <build> -j4 energyplus
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/../../.." && pwd)"
build="${EP_BUILD:-$repo/build}"
products="$build/Products"
[ -f "$products/libenergypluslib.a" ] || { echo "no $products/libenergypluslib.a: build EnergyPlus first" >&2; exit 1; }

# The compile command ninja runs for Psychrometrics.cc, reduced to the flags that matter for
# code generation and headers: defines, include paths, the standard, optimisation and -f/-m
# options. -fvisibility=hidden stays: only the oracle's own entry points are exported.
cmd="$(ninja -C "$build" -t commands src/EnergyPlus/CMakeFiles/energypluslib.dir/Psychrometrics.cc.o | tail -1)"
flags=()
read -r -a tokens <<< "$cmd"
i=0
while [ $i -lt ${#tokens[@]} ]; do
    t="${tokens[$i]}"
    case "$t" in
        -isystem) flags+=(-isystem "${tokens[$((i + 1))]}"); i=$((i + 1)) ;;
        -D*|-I*|-std=*|-O*|-m*) flags+=("$t") ;;
        -f*) case "$t" in -fdiagnostics*) ;; *) flags+=("$t") ;; esac ;;
    esac
    i=$((i + 1))
done

libs=()
for l in "$products"/*.a "$build"/third_party/kiva/*.a; do
    [ -f "$l" ] && libs+=("$l")
done

(cd "$build" && g++ -shared -fPIC "${flags[@]}" -o "$here/oracle/libep_psy_oracle.so" \
    "$here/oracle/ep_psy_oracle.cc" -Wl,--start-group "${libs[@]}" -Wl,--end-group -lm -ldl -lutil -lpthread)
# The flags, with the checkout and build folders written as <repo> and <build>, for the ledger.
printf '%s\n' "${flags[@]}" | sed -e "s|$build|<build>|g" -e "s|$repo|<repo>|g" > "$here/oracle/flags.txt"
echo "CXXFLAGS=\"-L$here/oracle -Wl,--no-as-needed -lep_psy_oracle -Wl,-rpath,$here/oracle\""
