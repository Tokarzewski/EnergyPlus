# Rust migration plan: EnergyPlus-MojoPort (C++)

29 packages, 684 source files (1097567 lines), 4 test files, 0 UI files, grouped into 559 units.

| Ready | Caution | Blocked | Keep in source language |
| ---: | ---: | ---: | ---: |
| 119 | 440 | 0 | 0 |

> 144 files had parse errors; their units are marked partial.

## Start here

Best first ports: safe to port (readiness) and worth porting (loops and string work, tests, size).

| # | Unit | Lines | Priority | Readiness | Tests | Bridge | Main risks |
| ---: | --- | ---: | ---: | ---: | ---: | --- | --- |
| 1 | `mojo/oracles/psychrometrics/facade/` | 231 | 67 | 98 | 0 | C ABI | - |
| 2 | `src/EnergyPlus/TARCOGCommon.cc` | 361 | 60 | 61 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (10) |
| 3 | `src/EnergyPlus/DXFEarClipping.cc` | 551 | 55 | 61 | 0 | C ABI | Division and modulo (5) |
| 4 | `src/EnergyPlus/HVACDuct.cc` | 295 | 48 | 61 | 0 | C ABI | - |
| 5 | `src/EnergyPlus/ExtendedHeatIndex.cc` | 524 | 48 | 61 | 0 | C ABI | Division and modulo (118) |
| 6 | `src/EnergyPlus/FileSystem.cc` | 391 | 45 | 50 | 0 | C ABI | Pointers and manual memory (1); Null references (3); Division and modulo (1) |
| 7 | `src/EnergyPlus/TARCOGArgs.cc` | 658 | 42 | 55 | 0 | C ABI | Division and modulo (11); Integer width and overflow (4) |

### `mojo/oracles/psychrometrics/facade/`

231 lines in 2 files, wave 0, priority 67, readiness 98, bridge **C ABI**.

- Leaf: imports no other unit.

### `src/EnergyPlus/TARCOGCommon.cc`

361 lines in 1 files, wave 0, priority 60, readiness 61, bridge **C ABI**.

- 5 system libraries dependencies not in the crate table: check them by hand.
- Leaf: imports no other unit.
- Pointers and manual memory x2: `src/EnergyPlus/TARCOGCommon.cc:90`, `src/EnergyPlus/TARCOGCommon.cc:113`
- Division and modulo x10: `src/EnergyPlus/TARCOGCommon.cc:91`, `src/EnergyPlus/TARCOGCommon.cc:93`, `src/EnergyPlus/TARCOGCommon.cc:93`

### `src/EnergyPlus/DXFEarClipping.cc`

551 lines in 1 files, wave 0, priority 55, readiness 61, bridge **C ABI**.

- 6 system libraries dependencies not in the crate table: check them by hand.
- Leaf: imports no other unit.
- Division and modulo x5: `src/EnergyPlus/DXFEarClipping.cc:126`, `src/EnergyPlus/DXFEarClipping.cc:345`, `src/EnergyPlus/DXFEarClipping.cc:398`

### `src/EnergyPlus/HVACDuct.cc`

295 lines in 1 files, wave 0, priority 48, readiness 61, bridge **C ABI**.

- 9 system libraries dependencies not in the crate table: check them by hand.
- Leaf: imports no other unit.

### `src/EnergyPlus/ExtendedHeatIndex.cc`

524 lines in 1 files, wave 0, priority 48, readiness 61, bridge **C ABI**.

- 4 system libraries dependencies not in the crate table: check them by hand.
- Leaf: imports no other unit.
- Division and modulo x118: `src/EnergyPlus/ExtendedHeatIndex.cc:96`, `src/EnergyPlus/ExtendedHeatIndex.cc:96`, `src/EnergyPlus/ExtendedHeatIndex.cc:96`

## Order by package

Packages come after the workspace packages they use. Inside a package, port by wave: a unit's imports are in earlier waves.

### 1. EnergyPlus-MojoPort (`.`, portable, 3 test files)

| Wave | Unit | Status | Lines | Readiness | Bridge | Main risks |
| ---: | --- | --- | ---: | ---: | --- | --- |
| 0 | `mojo/oracles/psychrometrics/facade/` | ready | 231 | 98 | C ABI | - |
| 0 | `bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Frameworks/Python.framework/Versions/2.7/include/python2.7/` | ready | 875 | 82 | C ABI | - |
| 0 | `bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Resources/include/python2.7/` | ready | 875 | 82 | C ABI | - |
| 0 | `mojo/oracles/psychrometrics/oracle/` | caution | 196 | 76 | C ABI | Pointers and manual memory (5) |

### 2. idd (`idd`, portable, 0 test files)

| Wave | Unit | Status | Lines | Readiness | Bridge | Main risks |
| ---: | --- | --- | ---: | ---: | --- | --- |
| 0 | `idd/embedded/` | caution | 184 | 70 | C ABI | Pointers and manual memory (2); Division and modulo (2) |

### 3. src/ConvertInputFormat (`src/ConvertInputFormat`, portable, 0 test files)

| Wave | Unit | Status | Lines | Readiness | Bridge | Main risks |
| ---: | --- | --- | ---: | ---: | --- | --- |
| 1 | `src/ConvertInputFormat/main.cpp` | caution | 525 | 53 | C ABI | Pointers and manual memory (4); Division and modulo (2) |

### 4. src/EnergyPlus (`src/EnergyPlus`, portable, 1 test files)

| Wave | Unit | Status | Lines | Readiness | Bridge | Main risks |
| ---: | --- | --- | ---: | ---: | --- | --- |
| 0 | `src/EnergyPlus/PlantComponent.hh` | ready | 88 | 100 | C ABI | - |
| 0 | `src/EnergyPlus/Platform.hh` | ready | 69 | 100 | C ABI | Reflection and prototypes (1) |
| 0 | `src/EnergyPlus/Shape.hh` | ready | 60 | 100 | C ABI | - |
| 0 | `src/EnergyPlus/ConfiguredFunctions.hh` | ready | 55 | 99 | C ABI | - |
| 0 | `src/EnergyPlus/ConfiguredFunctions.in.cc` | caution | 58 | 99 | C ABI | - |
| 0 | `src/EnergyPlus/DataPrecisionGlobals.hh` | ready | 60 | 99 | C ABI | - |
| 0 | `src/EnergyPlus/FilledArray.hh` | ready | 82 | 99 | C ABI | Dynamic typing (2) |
| 0 | `src/EnergyPlus/DataHVACSystems.hh` | ready | 87 | 98 | C ABI | - |
| 0 | `src/EnergyPlus/DataStringGlobals.in.cc` | ready | 66 | 98 | C ABI | - |
| 0 | `src/EnergyPlus/DataDElight.hh` | ready | 64 | 96 | C ABI | Division and modulo (1) |
| 0 | `src/EnergyPlus/TARCOGGassesParams.hh` | ready | 70 | 96 | C ABI | Integer width and overflow (1) |
| 0 | `src/EnergyPlus/HVACSystemRootFindingAlgorithm.hh` | ready | 80 | 94 | C ABI | Class inheritance (1); Integer width and overflow (1) |
| 0 | `src/EnergyPlus/TARCOGParams.cc` | ready | 66 | 94 | C ABI | Integer width and overflow (3) |
| 0 | `src/EnergyPlus/PsychCacheData.hh` | ready | 187 | 93 | C ABI | Class inheritance (1) |
| 0 | `src/EnergyPlus/DataReportingFlags.hh` | ready | 86 | 92 | C ABI | Class inheritance (1) |
| 0 | `src/EnergyPlus/DataRootFinder.hh` | ready | 145 | 92 | C ABI | - |
| 0 | `src/EnergyPlus/Timer.cc` | caution | 104 | 91 | C ABI | Division and modulo (4); Exceptions (2) |
| 0 | `src/EnergyPlus/DataAirSystems.cc` | caution | 85 | 90 | C ABI | - |
| 0 | `src/EnergyPlus/WindowsGuiLauncher.cc` | caution | 88 | 89 | C ABI | Null references (5); Integer width and overflow (2) |
| 0 | `src/EnergyPlus/DataShadowingCombinations.hh` | ready | 87 | 88 | C ABI | Class inheritance (1) |
| 0 | `src/EnergyPlus/DataTimings.hh` | ready | 86 | 88 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/main.cc` | ready | 59 | 88 | C ABI | Pointers and manual memory (2) |
| 0 | `src/EnergyPlus/DataComplexFenestration.hh` | ready | 59 | 87 | C ABI | - |
| 0 | `src/EnergyPlus/DataHVACControllers.hh` | ready | 120 | 87 | C ABI | Class inheritance (1) |
| 0 | `src/EnergyPlus/DataRuntimeLanguage.cc` | caution | 184 | 87 | C ABI | - |
| 0 | `src/EnergyPlus/FromChars.hh` | caution | 113 | 87 | C ABI | Pointers and manual memory (6); Dynamic typing (1) |
| 0 | `src/EnergyPlus/StringUtilities.hh` | ready | 158 | 87 | C ABI | Dynamic typing (4) |
| 0 | `src/EnergyPlus/ConvectionConstants.hh` | ready | 557 | 86 | C ABI | - |
| 0 | `src/EnergyPlus/DataConversions.hh` | ready | 68 | 86 | C ABI | Pointers and manual memory (2); Division and modulo (6) |
| 0 | `src/EnergyPlus/OutputReportData.cc` | caution | 91 | 86 | C ABI | - |
| 0 | `src/EnergyPlus/DataMoistureBalance.hh` | ready | 85 | 84 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataMoistureBalanceEMPD.hh` | ready | 81 | 84 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataStringGlobals.hh` | ready | 137 | 83 | C ABI | Class inheritance (1) |
| 0 | `src/EnergyPlus/fenv_missing.h` | ready | 180 | 83 | C ABI | Pointers and manual memory (14) |
| 0 | `src/EnergyPlus/AirTerminalUnit.hh` | ready | 111 | 82 | C ABI | Pointers and manual memory (1); Null references (2) |
| 0 | `src/EnergyPlus/DataErrorTracking.hh` | ready | 131 | 82 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/EnergyPlusLogger.cc` | caution | 88 | 82 | C ABI | Pointers and manual memory (6) |
| 0 | `src/EnergyPlus/WindowModel.cc` | caution | 127 | 81 | C ABI | Integer width and overflow (3) |
| 0 | `src/EnergyPlus/DataHVACGlobals.cc` | caution | 389 | 80 | C ABI | Integer width and overflow (21) |
| 0 | `src/EnergyPlus/DataBranchAirLoopPlant.hh` | ready | 113 | 79 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataSurfaceColors.cc` | caution | 175 | 79 | C ABI | Pointers and manual memory (1) |
| 0 | `src/EnergyPlus/DataVectorTypes.hh` | ready | 527 | 79 | C ABI | - |
| 0 | `src/EnergyPlus/DataViewFactorInformation.hh` | ready | 114 | 79 | C ABI | Class inheritance (1) |
| 0 | `src/EnergyPlus/DataDaylightingDevices.hh` | ready | 137 | 78 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/GlobalNames.cc` | caution | 231 | 78 | C ABI | Hash iteration order (3) |
| 0 | `src/EnergyPlus/NonZoneEquipmentManager.cc` | caution | 115 | 77 | C ABI | - |
| 0 | `src/EnergyPlus/DataWindowEquivalentLayer.hh` | ready | 279 | 76 | C ABI | Integer width and overflow (2); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataConvergParams.hh` | ready | 173 | 75 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataIPShortCuts.hh` | ready | 76 | 75 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataEnvironment.cc` | caution | 230 | 74 | C ABI | Division and modulo (5) |
| 0 | `src/EnergyPlus/Formatters.hh` | caution | 200 | 74 | C ABI | Pointers and manual memory (5); Dynamic typing (11) |
| 0 | `src/EnergyPlus/DataHeatBalFanSys.hh` | ready | 187 | 73 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataHeatBalSurface.hh` | ready | 223 | 72 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataOutputs.cc` | caution | 188 | 72 | C ABI | Pointers and manual memory (2); Null references (4) |
| 0 | `src/EnergyPlus/DataZoneEnergyDemands.cc` | caution | 383 | 72 | C ABI | Division and modulo (1) |
| 0 | `src/EnergyPlus/MatrixDataManager.cc` | caution | 229 | 72 | C ABI | Division and modulo (1) |
| 0 | `src/EnergyPlus/TARCOGDeflection.cc` | caution | 242 | 72 | C ABI | Division and modulo (7) |
| 0 | `src/EnergyPlus/Vectors.cc` | caution | 378 | 72 | C ABI | Division and modulo (7) |
| 0 | `src/EnergyPlus/DataBranchNodeConnections.hh` | ready | 127 | 71 | C ABI | Pointers and manual memory (1); Class inheritance (1) |
| 0 | `src/EnergyPlus/DataDefineEquip.hh` | ready | 148 | 71 | C ABI | Pointers and manual memory (1); Null references (2) |
| 0 | `src/EnergyPlus/DataPhotovoltaics.hh` | ready | 328 | 70 | C ABI | Pointers and manual memory (1); Null references (2) |
| 0 | `src/EnergyPlus/EPVector.hh` | ready | 306 | 69 | C ABI | Pointers and manual memory (7); Dynamic typing (11) |
| 0 | `src/EnergyPlus/SurfaceOctree.cc` | caution | 224 | 69 | C ABI | Pointers and manual memory (12); Null references (6) |
| 0 | `src/EnergyPlus/DataGlobalConstants.hh` | ready | 598 | 66 | C ABI | Integer width and overflow (68); Division and modulo (8) |
| 0 | `src/EnergyPlus/DataGlobals.hh` | ready | 184 | 64 | C ABI | Pointers and manual memory (3); Null references (10) |
| 0 | `src/EnergyPlus/DisplayRoutines.cc` | caution | 169 | 64 | C ABI | Pointers and manual memory (1); Null references (8) |
| 0 | `src/EnergyPlus/TARCOGGasses90.cc` | caution | 241 | 64 | C ABI | Division and modulo (26) |
| 0 | `src/EnergyPlus/DataWater.hh` | ready | 303 | 62 | C ABI | Pointers and manual memory (4); Null references (8) |
| 0 | `src/EnergyPlus/DXFEarClipping.cc` | ready | 551 | 61 | C ABI | Division and modulo (5) |
| 0 | `src/EnergyPlus/ExtendedHeatIndex.cc` | ready | 524 | 61 | C ABI | Division and modulo (118) |
| 0 | `src/EnergyPlus/HVACDuct.cc` | ready | 295 | 61 | C ABI | - |
| 0 | `src/EnergyPlus/TARCOGCommon.cc` | ready | 361 | 61 | C ABI | Pointers and manual memory (2); Division and modulo (10) |
| 0 | `src/EnergyPlus/DataGenerators.hh` | ready | 289 | 60 | C ABI | Pointers and manual memory (3); Null references (4) |
| 0 | `src/EnergyPlus/DataSurfaceLists.cc` | caution | 318 | 60 | C ABI | Pointers and manual memory (3) |
| 0 | `src/EnergyPlus/PierceSurface.hh` | caution | 399 | 59 | C ABI | Pointers and manual memory (2); Division and modulo (3) |
| 0 | `src/EnergyPlus/TARCOGArgs.cc` | ready | 658 | 55 | C ABI | Division and modulo (11); Integer width and overflow (4) |
| 0 | `src/EnergyPlus/DataBSDFWindow.hh` | ready | 348 | 54 | C ABI | Pointers and manual memory (1); Integer width and overflow (2) |
| 0 | `src/EnergyPlus/DataDaylighting.hh` | ready | 261 | 54 | C ABI | Pointers and manual memory (1); Integer width and overflow (13) |
| 0 | `src/EnergyPlus/Geometry/` | caution | 538 | 54 | C ABI | Pointers and manual memory (18); Division and modulo (10) |
| 0 | `src/EnergyPlus/EnergyPlus.hh` | ready | 141 | 52 | C ABI | Class inheritance (1); Reflection and prototypes (1) |
| 0 | `src/EnergyPlus/WindowManagerExteriorData.cc` | caution | 230 | 52 | C ABI | Pointers and manual memory (2); Division and modulo (2) |
| 0 | `src/EnergyPlus/PythonEngine.cc` | ready | 176 | 51 | C ABI | Pointers and manual memory (2); Null references (4) |
| 0 | `src/EnergyPlus/DataAirLoop.hh` | caution | 239 | 50 | C ABI | Pointers and manual memory (2); Null references (2) |
| 0 | `src/EnergyPlus/FileSystem.cc` | ready | 391 | 50 | C ABI | Pointers and manual memory (1); Null references (3) |
| 0 | `src/EnergyPlus/HeatBalanceInternalHeatGains.cc` | caution | 191 | 50 | C ABI | Pointers and manual memory (21); Null references (14) |
| 0 | `src/EnergyPlus/DataContaminantBalance.hh` | caution | 256 | 48 | C ABI | Pointers and manual memory (17); Null references (32) |
| 0 | `src/EnergyPlus/PhaseChangeModeling/` | caution | 372 | 48 | C ABI | Pointers and manual memory (5); Division and modulo (12) |
| 0 | `src/EnergyPlus/DataZoneControls.hh` | caution | 296 | 46 | C ABI | Pointers and manual memory (13); Null references (26) |
| 0 | `src/EnergyPlus/PythonHelpers.cc` | caution | 273 | 46 | C ABI | Pointers and manual memory (38); Null references (22) |
| 0 | `src/EnergyPlus/DataSystemVariables.cc` | caution | 252 | 44 | C ABI | Pointers and manual memory (27); Division and modulo (6) |
| 0 | `src/EnergyPlus/ThermalEN673Calc.cc` | caution | 522 | 44 | C ABI | Division and modulo (43) |
| 0 | `src/EnergyPlus/OutputReportPredefined.cc` | caution | 1947 | 43 | C ABI | - |
| 0 | `src/EnergyPlus/SplitterComponent.cc` | caution | 551 | 43 | C ABI | Pointers and manual memory (3); Division and modulo (2) |
| 0 | `src/EnergyPlus/ConstructionAssignmentSet.cc` | caution | 454 | 41 | C ABI | Pointers and manual memory (11); Null references (16) |
| 0 | `src/EnergyPlus/DataLoopNode.hh` | caution | 530 | 40 | C ABI | Pointers and manual memory (5); Null references (8) |
| 0 | `src/EnergyPlus/DataRoomAirModel.hh` | caution | 710 | 38 | C ABI | Pointers and manual memory (4); Null references (8) |
| 0 | `src/EnergyPlus/TARCOGMain.cc` | caution | 1061 | 37 | C ABI | - |
| 0 | `src/EnergyPlus/ExteriorEnergyUse.cc` | caution | 422 | 35 | C ABI | Pointers and manual memory (1); Null references (6) |
| 0 | `src/EnergyPlus/TARCOGOutput.cc` | caution | 1192 | 35 | C ABI | Integer width and overflow (2) |
| 0 | `src/EnergyPlus/OutAirNodeManager.cc` | caution | 553 | 33 | C ABI | Null references (24) |
| 0 | `src/EnergyPlus/RootFinder.cc` | caution | 1758 | 33 | C ABI | Division and modulo (9) |
| 0 | `src/EnergyPlus/Pipes.cc` | caution | 235 | 32 | C ABI | Pointers and manual memory (2) |
| 0 | `src/EnergyPlus/ReturnAirPathManager.cc` | caution | 235 | 32 | C ABI | Division and modulo (1) |
| 0 | `src/EnergyPlus/TarcogShading.cc` | caution | 1111 | 31 | C ABI | Division and modulo (69) |
| 0 | `src/EnergyPlus/SizingAnalysisObjects.cc` | caution | 566 | 29 | C ABI | Pointers and manual memory (3); Division and modulo (12) |
| 0 | `src/EnergyPlus/HVACSizingSimulationManager.cc` | caution | 319 | 28 | C ABI | - |
| 0 | `src/EnergyPlus/SZVAVModel.cc` | caution | 999 | 28 | C ABI | Division and modulo (9) |
| 0 | `src/EnergyPlus/GeneratorDynamicsManager.cc` | caution | 695 | 27 | C ABI | Division and modulo (41) |
| 0 | `src/EnergyPlus/HybridModel.cc` | caution | 427 | 26 | C ABI | Pointers and manual memory (11); Null references (72) |
| 0 | `src/EnergyPlus/PlantPressureSystem.cc` | caution | 813 | 26 | C ABI | Division and modulo (5) |
| 0 | `src/EnergyPlus/PVWatts.cc` | caution | 419 | 24 | C ABI | Pointers and manual memory (7); Null references (4) |
| 0 | `src/EnergyPlus/GeneratorFuelSupply.cc` | caution | 613 | 23 | C ABI | Pointers and manual memory (2); Division and modulo (11) |
| 0 | `src/EnergyPlus/BaseboardElectric.cc` | caution | 437 | 21 | C ABI | Pointers and manual memory (1); Null references (2) |
| 0 | `src/EnergyPlus/MixerComponent.cc` | caution | 604 | 20 | C ABI | Pointers and manual memory (2); Division and modulo (11) |
| 0 | `src/EnergyPlus/PlantValves.cc` | caution | 439 | 20 | C ABI | Pointers and manual memory (2); Division and modulo (2) |
| 0 | `src/EnergyPlus/Psychrometrics.cc` | caution | 1304 | 18 | C ABI | Pointers and manual memory (12); Division and modulo (13) |
| 0 | `src/EnergyPlus/CommandLineInterface.cc` | caution | 864 | 13 | C ABI | Pointers and manual memory (7); Division and modulo (12) |
| 0 | `src/EnergyPlus/MundtSimMgr.cc` | caution | 693 | 13 | C ABI | Division and modulo (6) |
| 0 | `src/EnergyPlus/SolarReflectionManager.cc` | caution | 1250 | 12 | C ABI | Division and modulo (16) |
| 0 | `src/EnergyPlus/DataSurfaces.cc` | caution | 796 | 10 | C ABI | Pointers and manual memory (7); Division and modulo (16) |
| 0 | `src/EnergyPlus/HVACInterfaceManager.cc` | caution | 1159 | 10 | C ABI | Division and modulo (40); Integer width and overflow (1) |
| 0 | `src/EnergyPlus/PollutionModule.cc` | caution | 693 | 10 | C ABI | Pointers and manual memory (4); Integer width and overflow (98) |
| 0 | `src/EnergyPlus/CoolTower.cc` | caution | 613 | 9 | C ABI | Pointers and manual memory (1); Division and modulo (5) |
| 0 | `src/EnergyPlus/HeatPumpWaterToWaterCOOLING.cc` | caution | 747 | 5 | C ABI | Pointers and manual memory (1); Division and modulo (19) |
| 0 | `src/EnergyPlus/PlantLoadProfile.cc` | caution | 519 | 5 | C ABI | Pointers and manual memory (1); Division and modulo (5) |
| 0 | `src/EnergyPlus/DuctLoss.cc` | caution | 996 | 4 | C ABI | Null references (4); Division and modulo (1) |
| 0 | `src/EnergyPlus/DataHeatBalance.cc` | caution | 952 | 3 | C ABI | Pointers and manual memory (19); Null references (6) |
| 0 | `src/EnergyPlus/PlantComponentTemperatureSources.cc` | caution | 484 | 3 | C ABI | Pointers and manual memory (2); Division and modulo (2) |
| 0 | `src/EnergyPlus/ThermalChimney.cc` | caution | 1003 | 3 | C ABI | Division and modulo (17); Null references (2) |
| 0 | `src/EnergyPlus/Construction.cc` | caution | 1791 | 2 | C ABI | Pointers and manual memory (5); Division and modulo (80) |
| 0 | `src/EnergyPlus/EarthTube.cc` | caution | 1066 | 2 | C ABI | Pointers and manual memory (1); Division and modulo (76) |
| 0 | `src/EnergyPlus/CrossVentMgr.cc` | caution | 797 | 1 | C ABI | Division and modulo (26); Integer width and overflow (5) |
| 0 | `src/EnergyPlus/General.cc` | caution | 1383 | 1 | C ABI | Division and modulo (23); Integer width and overflow (6) |
| 0 | `src/EnergyPlus/ZonePlenum.cc` | caution | 1174 | 1 | C ABI | Pointers and manual memory (7); Division and modulo (5) |
| 0 | `src/EnergyPlus/AirLoopHVACDOAS.cc` | caution | 922 | 0 | C ABI | Pointers and manual memory (4); Null references (8) |
| 0 | `src/EnergyPlus/Autosizing/` | caution | 6867 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (75) |
| 0 | `src/EnergyPlus/BaseboardRadiator.cc` | caution | 959 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (10) |
| 0 | `src/EnergyPlus/BoilerSteam.cc` | caution | 772 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (10) |
| 0 | `src/EnergyPlus/Boilers.cc` | caution | 950 | 0 | C ABI | Pointers and manual memory (4); Null references (12) |
| 0 | `src/EnergyPlus/BranchInputManager.cc` | caution | 2612 | 0 | C ABI | Pointers and manual memory (2); Integer width and overflow (17) |
| 0 | `src/EnergyPlus/BranchNodeConnections.cc` | caution | 2376 | 0 | C ABI | Pointers and manual memory (2) |
| 0 | `src/EnergyPlus/CTElectricGenerator.cc` | caution | 734 | 0 | C ABI | Pointers and manual memory (2); Null references (10) |
| 0 | `src/EnergyPlus/ChilledCeilingPanelSimple.cc` | caution | 1445 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (17) |
| 0 | `src/EnergyPlus/ChillerAbsorption.cc` | caution | 1627 | 0 | C ABI | Pointers and manual memory (5); Division and modulo (31) |
| 0 | `src/EnergyPlus/ChillerElectricASHRAE205.cc` | caution | 1492 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (21) |
| 0 | `src/EnergyPlus/ChillerElectricEIR.cc` | caution | 2420 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (38) |
| 0 | `src/EnergyPlus/ChillerExhaustAbsorption.cc` | caution | 1907 | 0 | C ABI | Pointers and manual memory (2); Null references (36) |
| 0 | `src/EnergyPlus/ChillerGasAbsorption.cc` | caution | 1856 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (24) |
| 0 | `src/EnergyPlus/ChillerIndirectAbsorption.cc` | caution | 1945 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (30) |
| 0 | `src/EnergyPlus/ChillerReformulatedEIR.cc` | caution | 2572 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (44) |
| 0 | `src/EnergyPlus/Coils/` | caution | 3416 | 0 | C ABI | Pointers and manual memory (9); Division and modulo (69) |
| 0 | `src/EnergyPlus/CondenserLoopTowers.cc` | caution | 5900 | 0 | C ABI | Pointers and manual memory (4); Hash iteration order (1) |
| 0 | `src/EnergyPlus/ConvectionCoefficients.cc` | caution | 5715 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (145) |
| 0 | `src/EnergyPlus/CostEstimateManager.cc` | caution | 936 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (16) |
| 0 | `src/EnergyPlus/CurveManager.cc` | caution | 3252 | 0 | C ABI | Pointers and manual memory (58); Division and modulo (29) |
| 0 | `src/EnergyPlus/DElightManagerF.cc` | caution | 775 | 0 | C ABI | Pointers and manual memory (4); Integer width and overflow (3) |
| 0 | `src/EnergyPlus/DXCoils.cc` | caution | 16670 | 0 | C ABI | Pointers and manual memory (8); Integer width and overflow (285) |
| 0 | `src/EnergyPlus/Data/` | caution | 1463 | 0 | C ABI | Pointers and manual memory (1) |
| 0 | `src/EnergyPlus/DataSizing.cc` | caution | 1371 | 0 | C ABI | Pointers and manual memory (5); Division and modulo (23) |
| 0 | `src/EnergyPlus/DataZoneEquipment.cc` | caution | 2258 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (26) |
| 0 | `src/EnergyPlus/DaylightingDevices.cc` | caution | 1577 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (30) |
| 0 | `src/EnergyPlus/DaylightingManager.cc` | caution | 8878 | 0 | C ABI | Pointers and manual memory (57); Integer width and overflow (176) |
| 0 | `src/EnergyPlus/DemandManager.cc` | caution | 1311 | 0 | C ABI | Null references (22); Division and modulo (7) |
| 0 | `src/EnergyPlus/DesiccantDehumidifiers.cc` | caution | 2783 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (22) |
| 0 | `src/EnergyPlus/DisplacementVentMgr.cc` | caution | 958 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (91) |
| 0 | `src/EnergyPlus/DualDuct.cc` | caution | 1909 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (42) |
| 0 | `src/EnergyPlus/EMSManager.cc` | caution | 1996 | 0 | C ABI | Pointers and manual memory (22); Integer width and overflow (6) |
| 0 | `src/EnergyPlus/EcoRoofManager.cc` | caution | 1079 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (111) |
| 0 | `src/EnergyPlus/EconomicLifeCycleCost.cc` | caution | 2385 | 0 | C ABI | Division and modulo (5) |
| 0 | `src/EnergyPlus/EconomicTariff.cc` | caution | 4491 | 0 | C ABI | Integer width and overflow (201); Null references (22) |
| 0 | `src/EnergyPlus/ElectricBaseboardRadiator.cc` | caution | 856 | 0 | C ABI | Pointers and manual memory (3); Division and modulo (5) |
| 0 | `src/EnergyPlus/ElectricPowerServiceManager.cc` | caution | 4503 | 0 | C ABI | Pointers and manual memory (47); Null references (122) |
| 0 | `src/EnergyPlus/EvaporativeCoolers.cc` | caution | 3955 | 0 | C ABI | Pointers and manual memory (6); Division and modulo (43) |
| 0 | `src/EnergyPlus/EvaporativeFluidCoolers.cc` | caution | 2637 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (38) |
| 0 | `src/EnergyPlus/ExhaustAirSystemManager.cc` | caution | 671 | 0 | C ABI | Pointers and manual memory (4); Null references (18) |
| 0 | `src/EnergyPlus/ExternalInterface.cc` | caution | 2053 | 0 | C ABI | Pointers and manual memory (120); Division and modulo (4) |
| 0 | `src/EnergyPlus/FanCoilUnits.cc` | caution | 4109 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (48) |
| 0 | `src/EnergyPlus/Fans.cc` | caution | 2800 | 0 | C ABI | Pointers and manual memory (26); Division and modulo (103) |
| 0 | `src/EnergyPlus/FaultsManager.cc` | caution | 1873 | 0 | C ABI | Pointers and manual memory (4); Null references (56) |
| 0 | `src/EnergyPlus/FluidCoolers.cc` | caution | 1857 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (15) |
| 0 | `src/EnergyPlus/FluidProperties.cc` | caution | 6444 | 0 | C ABI | Pointers and manual memory (40); Integer width and overflow (63) |
| 0 | `src/EnergyPlus/FuelCellElectricGenerator.cc` | caution | 3025 | 0 | C ABI | Pointers and manual memory (14); Division and modulo (176) |
| 0 | `src/EnergyPlus/Furnaces.cc` | caution | 10287 | 0 | C ABI | Pointers and manual memory (4); Division and modulo (86) |
| 0 | `src/EnergyPlus/GeneralRoutines.cc` | caution | 1578 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (25) |
| 0 | `src/EnergyPlus/GroundHeatExchangers/` | caution | 3138 | 0 | C ABI | Pointers and manual memory (21); Division and modulo (222) |
| 0 | `src/EnergyPlus/GroundTemperatureModeling/` | caution | 2125 | 0 | C ABI | Pointers and manual memory (34); Division and modulo (88) |
| 0 | `src/EnergyPlus/HVACControllers.cc` | caution | 2413 | 0 | C ABI | Pointers and manual memory (8); Division and modulo (6) |
| 0 | `src/EnergyPlus/HVACCooledBeam.cc` | caution | 1100 | 0 | C ABI | Division and modulo (23); Null references (2) |
| 0 | `src/EnergyPlus/HVACDXHeatPumpSystem.cc` | caution | 1024 | 0 | C ABI | Integer width and overflow (10); Division and modulo (9) |
| 0 | `src/EnergyPlus/HVACFourPipeBeam.cc` | caution | 1320 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (34) |
| 0 | `src/EnergyPlus/HVACHXAssistedCoolingCoil.cc` | caution | 1572 | 0 | C ABI | Pointers and manual memory (1); Integer width and overflow (46) |
| 0 | `src/EnergyPlus/HVACManager.cc` | caution | 2807 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (81) |
| 0 | `src/EnergyPlus/HVACMultiSpeedHeatPump.cc` | caution | 4157 | 0 | C ABI | Pointers and manual memory (3); Division and modulo (29) |
| 0 | `src/EnergyPlus/HVACSingleDuctInduc.cc` | caution | 1145 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (17) |
| 0 | `src/EnergyPlus/HVACStandAloneERV.cc` | caution | 1532 | 0 | C ABI | Pointers and manual memory (4); Integer width and overflow (7) |
| 0 | `src/EnergyPlus/HVACUnitaryBypassVAV.cc` | caution | 3601 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (26) |
| 0 | `src/EnergyPlus/HVACVariableRefrigerantFlow.cc` | caution | 13831 | 0 | C ABI | Pointers and manual memory (19); Division and modulo (272) |
| 0 | `src/EnergyPlus/HWBaseboardRadiator.cc` | caution | 1479 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (23) |
| 0 | `src/EnergyPlus/HeatBalFiniteDiffManager.cc` | caution | 2462 | 0 | C ABI | Pointers and manual memory (26); Division and modulo (75) |
| 0 | `src/EnergyPlus/HeatBalanceAirManager.cc` | caution | 4434 | 0 | C ABI | Pointers and manual memory (4); Null references (74) |
| 0 | `src/EnergyPlus/HeatBalanceHAMTManager.cc` | caution | 1490 | 0 | C ABI | Pointers and manual memory (23); Division and modulo (62) |
| 0 | `src/EnergyPlus/HeatBalanceIntRadExchange.cc` | caution | 2014 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (22) |
| 0 | `src/EnergyPlus/HeatBalanceKivaManager.cc` | caution | 1131 | 0 | C ABI | Pointers and manual memory (24); Division and modulo (18) |
| 0 | `src/EnergyPlus/HeatBalanceManager.cc` | caution | 5730 | 0 | C ABI | Pointers and manual memory (22); Null references (32) |
| 0 | `src/EnergyPlus/HeatBalanceSurfaceManager.cc` | caution | 9546 | 0 | C ABI | Pointers and manual memory (37); Division and modulo (135) |
| 0 | `src/EnergyPlus/HeatPumpWaterToWaterHEATING.cc` | caution | 702 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (19) |
| 0 | `src/EnergyPlus/HeatPumpWaterToWaterSimple.cc` | caution | 1701 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (32) |
| 0 | `src/EnergyPlus/HeatRecovery.cc` | caution | 4628 | 0 | C ABI | Division and modulo (105); Integer width and overflow (19) |
| 0 | `src/EnergyPlus/HeatingCoils.cc` | caution | 3038 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (38) |
| 0 | `src/EnergyPlus/HighTempRadiantSystem.cc` | caution | 1106 | 0 | C ABI | Division and modulo (11); Null references (4) |
| 0 | `src/EnergyPlus/Humidifiers.cc` | caution | 1256 | 0 | C ABI | Pointers and manual memory (4); Division and modulo (20) |
| 0 | `src/EnergyPlus/HybridEvapCoolingModel.cc` | caution | 1806 | 0 | C ABI | Pointers and manual memory (9); Division and modulo (22) |
| 0 | `src/EnergyPlus/HybridUnitaryAirConditioners.cc` | caution | 1246 | 0 | C ABI | Null references (10); Integer width and overflow (2) |
| 0 | `src/EnergyPlus/ICEngineElectricGenerator.cc` | caution | 753 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (10) |
| 0 | `src/EnergyPlus/IceThermalStorage.cc` | caution | 1935 | 0 | C ABI | Pointers and manual memory (8); Division and modulo (70) |
| 0 | `src/EnergyPlus/IndoorGreen.cc` | caution | 521 | 0 | C ABI | Pointers and manual memory (5); Division and modulo (26) |
| 0 | `src/EnergyPlus/InputProcessing/` | caution | 3621 | 0 | C ABI | Pointers and manual memory (55); Hash iteration order (3) |
| 0 | `src/EnergyPlus/IntegratedHeatPump.cc` | caution | 2096 | 0 | C ABI | Division and modulo (4) |
| 0 | `src/EnergyPlus/InternalHeatGains.cc` | caution | 10242 | 0 | C ABI | Pointers and manual memory (73); Hash iteration order (1) |
| 0 | `src/EnergyPlus/LowTempRadiantSystem.cc` | caution | 5231 | 0 | C ABI | Pointers and manual memory (9); Division and modulo (81) |
| 0 | `src/EnergyPlus/Material.cc` | caution | 3165 | 0 | C ABI | Pointers and manual memory (55); Division and modulo (69) |
| 0 | `src/EnergyPlus/MicroCHPElectricGenerator.cc` | caution | 1281 | 0 | C ABI | Pointers and manual memory (4); Division and modulo (43) |
| 0 | `src/EnergyPlus/MicroturbineElectricGenerator.cc` | caution | 1766 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (19) |
| 0 | `src/EnergyPlus/MixedAir.cc` | caution | 5232 | 0 | C ABI | Pointers and manual memory (6); Division and modulo (53) |
| 0 | `src/EnergyPlus/MoistureBalanceEMPDManager.cc` | caution | 687 | 0 | C ABI | Pointers and manual memory (11); Division and modulo (24) |
| 0 | `src/EnergyPlus/NodeInputManager.cc` | caution | 1154 | 0 | C ABI | Pointers and manual memory (2); Null references (34) |
| 0 | `src/EnergyPlus/OutdoorAirUnit.cc` | caution | 2087 | 0 | C ABI | Pointers and manual memory (2); Null references (14) |
| 0 | `src/EnergyPlus/OutputProcessor.cc` | caution | 4273 | 0 | C ABI | Pointers and manual memory (99); Integer width and overflow (206) |
| 0 | `src/EnergyPlus/OutputReportTabular.cc` | caution | 18234 | 0 | C ABI | Pointers and manual memory (57); Hash iteration order (1) |
| 0 | `src/EnergyPlus/OutputReportTabularAnnual.cc` | caution | 1454 | 0 | C ABI | Pointers and manual memory (3); Division and modulo (11) |
| 0 | `src/EnergyPlus/OutputReports.cc` | caution | 1601 | 0 | C ABI | Pointers and manual memory (71); Integer width and overflow (9) |
| 0 | `src/EnergyPlus/OutsideEnergySources.cc` | caution | 538 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (3) |
| 0 | `src/EnergyPlus/PCMThermalStorage.cc` | caution | 548 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (6) |
| 0 | `src/EnergyPlus/PackagedThermalStorageCoil.cc` | caution | 3952 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (74) |
| 0 | `src/EnergyPlus/PhotovoltaicThermalCollectors.cc` | caution | 1791 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (86) |
| 0 | `src/EnergyPlus/Photovoltaics.cc` | caution | 2010 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (50) |
| 0 | `src/EnergyPlus/PipeHeatTransfer.cc` | caution | 1614 | 0 | C ABI | Pointers and manual memory (6); Division and modulo (56) |
| 0 | `src/EnergyPlus/Plant/` | caution | 10286 | 0 | C ABI | Pointers and manual memory (15); Division and modulo (28) |
| 0 | `src/EnergyPlus/PlantCentralGSHP.cc` | caution | 2966 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (70) |
| 0 | `src/EnergyPlus/PlantChillers.cc` | caution | 6948 | 0 | C ABI | Pointers and manual memory (8); Division and modulo (131) |
| 0 | `src/EnergyPlus/PlantCondLoopOperation.cc` | caution | 3922 | 0 | C ABI | Pointers and manual memory (23); Hash iteration order (1) |
| 0 | `src/EnergyPlus/PlantHeatExchangerFluidToFluid.cc` | caution | 1938 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (33) |
| 0 | `src/EnergyPlus/PlantLoopHeatPumpEIR.cc` | caution | 4466 | 0 | C ABI | Pointers and manual memory (13); Division and modulo (70) |
| 0 | `src/EnergyPlus/PlantPipingSystemsManager.cc` | caution | 5293 | 0 | C ABI | Pointers and manual memory (26); Division and modulo (238) |
| 0 | `src/EnergyPlus/PlantUtilities.cc` | caution | 1826 | 0 | C ABI | Pointers and manual memory (21); Division and modulo (2) |
| 0 | `src/EnergyPlus/PluginManager.cc` | caution | 1264 | 0 | C ABI | Pointers and manual memory (17); Null references (46) |
| 0 | `src/EnergyPlus/PondGroundHeatExchanger.cc` | caution | 762 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (36) |
| 0 | `src/EnergyPlus/PoweredInductionUnits.cc` | caution | 2519 | 0 | C ABI | Pointers and manual memory (3); Division and modulo (25) |
| 0 | `src/EnergyPlus/Pumps.cc` | caution | 2139 | 0 | C ABI | Pointers and manual memory (14); Null references (50) |
| 0 | `src/EnergyPlus/PurchasedAirManager.cc` | caution | 3161 | 0 | C ABI | Division and modulo (41); Integer width and overflow (14) |
| 0 | `src/EnergyPlus/RefrigeratedCase.cc` | caution | 15156 | 0 | C ABI | Pointers and manual memory (21); Division and modulo (176) |
| 0 | `src/EnergyPlus/ReportCoilSelection.cc` | caution | 1894 | 0 | C ABI | Pointers and manual memory (33); Integer width and overflow (33) |
| 0 | `src/EnergyPlus/ResultsFramework.cc` | caution | 1042 | 0 | C ABI | Pointers and manual memory (7); Integer width and overflow (37) |
| 0 | `src/EnergyPlus/RoomAirModelAirflowNetwork.cc` | caution | 1033 | 0 | C ABI | Division and modulo (24) |
| 0 | `src/EnergyPlus/RoomAirModelManager.cc` | caution | 2700 | 0 | C ABI | Pointers and manual memory (5); Null references (8) |
| 0 | `src/EnergyPlus/RoomAirModelUserTempPattern.cc` | caution | 671 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (14) |
| 0 | `src/EnergyPlus/RuntimeLanguageProcessor.cc` | caution | 3632 | 0 | C ABI | Pointers and manual memory (6); String offsets and slicing (1) |
| 0 | `src/EnergyPlus/SQLiteProcedures.cc` | caution | 2472 | 0 | C ABI | Pointers and manual memory (57); Null references (117) |
| 0 | `src/EnergyPlus/ScheduleManager.cc` | caution | 3893 | 0 | C ABI | Pointers and manual memory (121); Integer width and overflow (82) |
| 0 | `src/EnergyPlus/SetPointManager.cc` | caution | 4062 | 0 | C ABI | Pointers and manual memory (114); Null references (150) |
| 0 | `src/EnergyPlus/SimAirServingZones.cc` | caution | 7104 | 0 | C ABI | Pointers and manual memory (9); Division and modulo (124) |
| 0 | `src/EnergyPlus/SimulationManager.cc` | caution | 2689 | 0 | C ABI | Division and modulo (8); Null references (6) |
| 0 | `src/EnergyPlus/SingleDuct.cc` | caution | 5462 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (65) |
| 0 | `src/EnergyPlus/SizingManager.cc` | caution | 4974 | 0 | C ABI | Pointers and manual memory (5); Division and modulo (54) |
| 0 | `src/EnergyPlus/SolarCollectors.cc` | caution | 1866 | 0 | C ABI | Pointers and manual memory (3); Division and modulo (112) |
| 0 | `src/EnergyPlus/SolarShading.cc` | caution | 11635 | 0 | C ABI | Pointers and manual memory (53); Hash iteration order (1) |
| 0 | `src/EnergyPlus/StandardRatings.cc` | caution | 6947 | 0 | C ABI | Division and modulo (231); Integer width and overflow (53) |
| 0 | `src/EnergyPlus/SteamBaseboardRadiator.cc` | caution | 1468 | 0 | C ABI | Pointers and manual memory (5); Division and modulo (6) |
| 0 | `src/EnergyPlus/SteamCoils.cc` | caution | 1783 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (13) |
| 0 | `src/EnergyPlus/SurfaceGeometry.cc` | caution | 14308 | 0 | C ABI | Pointers and manual memory (54); Division and modulo (215) |
| 0 | `src/EnergyPlus/SurfaceGroundHeatExchanger.cc` | caution | 1260 | 0 | C ABI | Pointers and manual memory (4); Division and modulo (21) |
| 0 | `src/EnergyPlus/SwimmingPool.cc` | caution | 1043 | 0 | C ABI | Pointers and manual memory (2); Null references (22) |
| 0 | `src/EnergyPlus/SystemAvailabilityManager.cc` | caution | 4512 | 0 | C ABI | Null references (66); Integer width and overflow (30) |
| 0 | `src/EnergyPlus/SystemReports.cc` | caution | 4742 | 0 | C ABI | Pointers and manual memory (9); Hash iteration order (1) |
| 0 | `src/EnergyPlus/ThermalComfort.cc` | caution | 2867 | 0 | C ABI | Division and modulo (104) |
| 0 | `src/EnergyPlus/ThermalISO15099Calc.cc` | caution | 2832 | 0 | C ABI | Division and modulo (90) |
| 0 | `src/EnergyPlus/TranspiredCollector.cc` | caution | 1798 | 0 | C ABI | Pointers and manual memory (15); Division and modulo (86) |
| 0 | `src/EnergyPlus/UFADManager.cc` | caution | 1454 | 0 | C ABI | Pointers and manual memory (6); Division and modulo (152) |
| 0 | `src/EnergyPlus/UnitHeater.cc` | caution | 1566 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (7) |
| 0 | `src/EnergyPlus/UnitVentilator.cc` | caution | 3098 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (22) |
| 0 | `src/EnergyPlus/UnitarySystem.cc` | caution | 17215 | 0 | C ABI | Pointers and manual memory (16); Division and modulo (157) |
| 0 | `src/EnergyPlus/UserDefinedComponents.cc` | caution | 2770 | 0 | C ABI | Pointers and manual memory (30); Integer width and overflow (1) |
| 0 | `src/EnergyPlus/UtilityRoutines.cc` | caution | 1544 | 0 | C ABI | Pointers and manual memory (18); Null references (8) |
| 0 | `src/EnergyPlus/VariableSpeedCoils.cc` | caution | 7216 | 0 | C ABI | Division and modulo (158); Null references (12) |
| 0 | `src/EnergyPlus/VentilatedSlab.cc` | caution | 4016 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (45) |
| 0 | `src/EnergyPlus/WaterCoils.cc` | caution | 5569 | 0 | C ABI | Pointers and manual memory (1); Division and modulo (258) |
| 0 | `src/EnergyPlus/WaterManager.cc` | caution | 1510 | 0 | C ABI | Division and modulo (17); Null references (12) |
| 0 | `src/EnergyPlus/WaterThermalTanks.cc` | caution | 11802 | 0 | C ABI | Pointers and manual memory (20); Division and modulo (192) |
| 0 | `src/EnergyPlus/WaterToAirHeatPump.cc` | caution | 2099 | 0 | C ABI | Pointers and manual memory (2); Division and modulo (74) |
| 0 | `src/EnergyPlus/WaterToAirHeatPumpSimple.cc` | caution | 3622 | 0 | C ABI | Division and modulo (163); Null references (18) |
| 0 | `src/EnergyPlus/WaterUse.cc` | caution | 1568 | 0 | C ABI | Pointers and manual memory (4); Null references (56) |
| 0 | `src/EnergyPlus/WeatherManager.cc` | caution | 8017 | 0 | C ABI | Pointers and manual memory (22); Division and modulo (88) |
| 0 | `src/EnergyPlus/WindTurbine.cc` | caution | 1025 | 0 | C ABI | Division and modulo (23); Null references (2) |
| 0 | `src/EnergyPlus/WindowAC.cc` | caution | 1329 | 0 | C ABI | Pointers and manual memory (1); Null references (6) |
| 0 | `src/EnergyPlus/WindowComplexManager.cc` | caution | 3216 | 0 | C ABI | Pointers and manual memory (5); Division and modulo (45) |
| 0 | `src/EnergyPlus/WindowEquivalentLayer.cc` | caution | 7114 | 0 | C ABI | Pointers and manual memory (21); Division and modulo (374) |
| 0 | `src/EnergyPlus/WindowManager.cc` | caution | 7292 | 0 | C ABI | Pointers and manual memory (53); Division and modulo (420) |
| 0 | `src/EnergyPlus/WindowManagerExteriorThermal.cc` | caution | 856 | 0 | C ABI | Pointers and manual memory (18); Null references (22) |
| 0 | `src/EnergyPlus/ZoneAirLoopEquipmentManager.cc` | caution | 781 | 0 | C ABI | Integer width and overflow (4); Division and modulo (1) |
| 0 | `src/EnergyPlus/ZoneContaminantPredictorCorrector.cc` | caution | 2228 | 0 | C ABI | Pointers and manual memory (8); Null references (122) |
| 0 | `src/EnergyPlus/ZoneDehumidifier.cc` | caution | 932 | 0 | C ABI | Pointers and manual memory (1); Null references (10) |
| 0 | `src/EnergyPlus/ZoneEquipmentManager.cc` | caution | 6701 | 0 | C ABI | Pointers and manual memory (7); Division and modulo (94) |
| 0 | `src/EnergyPlus/ZoneTempPredictorCorrector.cc` | caution | 6400 | 0 | C ABI | Pointers and manual memory (13); Division and modulo (165) |
| 0 | `src/EnergyPlus/api/` | caution | 2679 | 0 | C ABI | Pointers and manual memory (458); String offsets and slicing (20) |
| 1 | `src/EnergyPlus/IOFiles.cc` | caution | 458 | 62 | C ABI | Pointers and manual memory (11); Null references (8) |
| 1 | `src/EnergyPlus/WindowManagerExteriorOptical.cc` | caution | 585 | 21 | C ABI | Pointers and manual memory (30); Null references (28) |

### 5. src/EnergyPlus/AirflowNetwork (`src/EnergyPlus/AirflowNetwork`, portable, 0 test files)

| Wave | Unit | Status | Lines | Readiness | Bridge | Main risks |
| ---: | --- | --- | ---: | ---: | --- | --- |
| 0 | `src/EnergyPlus/AirflowNetwork/src/Properties.cpp` | caution | 165 | 84 | C ABI | Division and modulo (3) |
| 0 | `src/EnergyPlus/AirflowNetwork/src/Solver.cpp` | caution | 13570 | 0 | C ABI | Pointers and manual memory (35); Hash iteration order (1) |
| 1 | `src/EnergyPlus/AirflowNetwork/include/AirflowNetwork/` | caution | 2260 | 0 | C ABI | Pointers and manual memory (9); Hash iteration order (3) |
| 1 | `src/EnergyPlus/AirflowNetwork/src/Elements.cpp` | caution | 4182 | 0 | C ABI | Division and modulo (520) |

### 6. tst/EnergyPlus/unit (`tst/EnergyPlus/unit`, portable, 0 test files)

| Wave | Unit | Status | Lines | Readiness | Bridge | Main risks |
| ---: | --- | --- | ---: | ---: | --- | --- |
| 0 | `tst/EnergyPlus/unit/main.cc` | ready | 81 | 79 | C ABI | Pointers and manual memory (5) |
| 0 | `tst/EnergyPlus/unit/PhaseChangeModeling/` | caution | 528 | 75 | C ABI | Class inheritance (1); Division and modulo (1) |
| 0 | `tst/EnergyPlus/unit/Formatters.unit.cc` | ready | 155 | 72 | C ABI | Pointers and manual memory (1) |
| 0 | `tst/EnergyPlus/unit/FilledArray.unit.cc` | ready | 138 | 71 | C ABI | Pointers and manual memory (3); Integer width and overflow (2) |
| 0 | `tst/EnergyPlus/unit/TestHelpers/` | caution | 364 | 66 | C ABI | Pointers and manual memory (4); Reflection and prototypes (4) |
| 0 | `tst/EnergyPlus/unit/Geometry/` | caution | 654 | 48 | C ABI | Pointers and manual memory (4); Division and modulo (3) |
| 1 | `tst/EnergyPlus/unit/CustomMatchers.unit.cc` | ready | 82 | 90 | C ABI | - |
| 1 | `tst/EnergyPlus/unit/Fixtures/` | caution | 978 | 0 | C ABI | Pointers and manual memory (20); Null references (10) |
| 2 | `tst/EnergyPlus/unit/SolarCollectors.unit.cc` | ready | 69 | 90 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/SurfaceGroundHeatExchanger.unit.cc` | ready | 71 | 90 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/EPVector.unit.cc` | ready | 150 | 88 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/CsvParser.unit.cc` | caution | 236 | 86 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/IdfParser.unit.cc` | ready | 395 | 86 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/RoomAirModelUserTempPattern.unit.cc` | ready | 62 | 86 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/StringUtilities.unit.cc` | ready | 88 | 86 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/Timer.unit.cc` | ready | 126 | 86 | C ABI | Null references (2) |
| 2 | `tst/EnergyPlus/unit/SiteGroundDomain.unit.cc` | ready | 81 | 83 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/DataSystemVariables.unit.cc` | ready | 63 | 82 | C ABI | Pointers and manual memory (1) |
| 2 | `tst/EnergyPlus/unit/Vectors.unit.cc` | ready | 111 | 82 | C ABI | Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/ChillerIndirectAbsorption.unit.cc` | ready | 102 | 81 | C ABI | Pointers and manual memory (1) |
| 2 | `tst/EnergyPlus/unit/GeneralRoutines.unit.cc` | ready | 149 | 80 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/CTElectricGenerator.unit.cc` | ready | 132 | 78 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/FileSystem.unit.cc` | ready | 262 | 78 | C ABI | Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/ICEngineElectricGenerator.unit.cc` | ready | 121 | 78 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/SiteBuildingSurfaceGroundTemperatures.unit.cc` | ready | 81 | 77 | C ABI | Pointers and manual memory (8) |
| 2 | `tst/EnergyPlus/unit/SiteDeepGroundTemperatures.unit.cc` | ready | 81 | 77 | C ABI | Pointers and manual memory (8) |
| 2 | `tst/EnergyPlus/unit/SiteFCFactorMethodGroundTemperatures.unit.cc` | ready | 81 | 77 | C ABI | Pointers and manual memory (8) |
| 2 | `tst/EnergyPlus/unit/SiteShallowGroundTemperatures.unit.cc` | ready | 81 | 77 | C ABI | Pointers and manual memory (8) |
| 2 | `tst/EnergyPlus/unit/DataRuntimeLanguage.unit.cc` | ready | 76 | 76 | C ABI | Pointers and manual memory (4) |
| 2 | `tst/EnergyPlus/unit/DataSurfaceColors.unit.cc` | ready | 80 | 76 | C ABI | Pointers and manual memory (4) |
| 2 | `tst/EnergyPlus/unit/UFADManager.unit.cc` | ready | 149 | 76 | C ABI | Pointers and manual memory (1) |
| 2 | `tst/EnergyPlus/unit/Vector.unit.cc` | ready | 149 | 76 | C ABI | Pointers and manual memory (1) |
| 2 | `tst/EnergyPlus/unit/MicroturbineElectricGenerator.unit.cc` | ready | 122 | 74 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/KusudaAchenbachGroundTemperatureModel.unit.cc` | ready | 109 | 73 | C ABI | Pointers and manual memory (15) |
| 2 | `tst/EnergyPlus/unit/DataEnvironment.unit.cc` | ready | 73 | 72 | C ABI | Pointers and manual memory (9) |
| 2 | `tst/EnergyPlus/unit/WindTurbine.unit.cc` | ready | 99 | 72 | C ABI | Pointers and manual memory (4) |
| 2 | `tst/EnergyPlus/unit/XingGroundTemperatureModel.unit.cc` | ready | 117 | 72 | C ABI | Pointers and manual memory (15) |
| 2 | `tst/EnergyPlus/unit/WindowLayerEffectiveMultipliers.unit.cc` | ready | 193 | 71 | C ABI | - |
| 2 | `tst/EnergyPlus/unit/ConstructionInternalSource.unit.cc` | ready | 124 | 70 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/PluginManager.unit.cc` | ready | 97 | 70 | C ABI | Pointers and manual memory (13) |
| 2 | `tst/EnergyPlus/unit/OutputFiles.unit.cc` | ready | 286 | 69 | C ABI | Pointers and manual memory (3) |
| 2 | `tst/EnergyPlus/unit/ZonePlenum.unit.cc` | ready | 161 | 69 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/ExteriorEnergyUse.unit.cc` | ready | 75 | 68 | C ABI | Pointers and manual memory (4) |
| 2 | `tst/EnergyPlus/unit/Datasets.unit.cc` | ready | 256 | 66 | C ABI | Division and modulo (46) |
| 2 | `tst/EnergyPlus/unit/PlantComponentTemperatureSources.unit.cc` | ready | 110 | 66 | C ABI | Pointers and manual memory (5) |
| 2 | `tst/EnergyPlus/unit/PCMThermalTank.unit.cc` | ready | 131 | 64 | C ABI | Pointers and manual memory (4); Null references (2) |
| 2 | `tst/EnergyPlus/unit/PierceSurface.unit.cc` | caution | 575 | 64 | C ABI | Pointers and manual memory (2); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/FluidProperties.unit.cc` | ready | 153 | 63 | C ABI | Pointers and manual memory (34) |
| 2 | `tst/EnergyPlus/unit/PollutionModule.unit.cc` | ready | 572 | 63 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/Plant/` | ready | 215 | 62 | C ABI | Pointers and manual memory (3) |
| 2 | `tst/EnergyPlus/unit/IceThermalStorage.unit.cc` | ready | 137 | 61 | C ABI | Pointers and manual memory (12) |
| 2 | `tst/EnergyPlus/unit/Pipes.unit.cc` | ready | 121 | 61 | C ABI | Pointers and manual memory (6) |
| 2 | `tst/EnergyPlus/unit/RootFinder.unit.cc` | ready | 141 | 61 | C ABI | Pointers and manual memory (13); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/Construction.unit.cc` | ready | 116 | 60 | C ABI | Pointers and manual memory (31) |
| 2 | `tst/EnergyPlus/unit/EarthTube.unit.cc` | ready | 188 | 60 | C ABI | Pointers and manual memory (6) |
| 2 | `tst/EnergyPlus/unit/RuntimeLanguageProcessor.unit.cc` | ready | 124 | 60 | C ABI | Pointers and manual memory (8) |
| 2 | `tst/EnergyPlus/unit/HighTempRadiantSystem.unit.cc` | ready | 143 | 59 | C ABI | Pointers and manual memory (4) |
| 2 | `tst/EnergyPlus/unit/ZoneDehumidifier.unit.cc` | ready | 139 | 59 | C ABI | Pointers and manual memory (4) |
| 2 | `tst/EnergyPlus/unit/DisplacementVentMgr.unit.cc` | ready | 266 | 57 | C ABI | Pointers and manual memory (1) |
| 2 | `tst/EnergyPlus/unit/CoolTower.unit.cc` | ready | 101 | 56 | C ABI | Pointers and manual memory (4) |
| 2 | `tst/EnergyPlus/unit/DemandResponse.unit.cc` | caution | 163 | 56 | C ABI | Pointers and manual memory (6) |
| 2 | `tst/EnergyPlus/unit/OutAirNodeManager.unit.cc` | ready | 138 | 56 | C ABI | Pointers and manual memory (7) |
| 2 | `tst/EnergyPlus/unit/SurfaceOctree.unit.cc` | ready | 408 | 56 | C ABI | Pointers and manual memory (1); Division and modulo (23) |
| 2 | `tst/EnergyPlus/unit/DataPlant.unit.cc` | ready | 304 | 55 | C ABI | Pointers and manual memory (17) |
| 2 | `tst/EnergyPlus/unit/MicroCHPElectricGenerator.unit.cc` | caution | 300 | 54 | C ABI | Pointers and manual memory (10) |
| 2 | `tst/EnergyPlus/unit/ChilledCeilingPanelSimple.unit.cc` | ready | 153 | 53 | C ABI | Pointers and manual memory (11) |
| 2 | `tst/EnergyPlus/unit/HVACDXHeatPumpSystem.unit.cc` | ready | 139 | 53 | C ABI | Pointers and manual memory (6) |
| 2 | `tst/EnergyPlus/unit/ChillerGasAbsorption.unit.cc` | ready | 322 | 52 | C ABI | Pointers and manual memory (14) |
| 2 | `tst/EnergyPlus/unit/AdvancedAFN.unit.cc` | caution | 149 | 49 | C ABI | Pointers and manual memory (12) |
| 2 | `tst/EnergyPlus/unit/SecondaryDXCoils.unit.cc` | caution | 241 | 49 | C ABI | Pointers and manual memory (8) |
| 2 | `tst/EnergyPlus/unit/ExtendedHI.unit.cc` | caution | 561 | 48 | C ABI | Pointers and manual memory (7); Division and modulo (6) |
| 2 | `tst/EnergyPlus/unit/OutputReports.unit.cc` | caution | 159 | 48 | C ABI | Pointers and manual memory (6) |
| 2 | `tst/EnergyPlus/unit/HVACCooledBeam.unit.cc` | caution | 102 | 47 | C ABI | Pointers and manual memory (22) |
| 2 | `tst/EnergyPlus/unit/UnitVentilator.unit.cc` | caution | 292 | 47 | C ABI | Pointers and manual memory (17) |
| 2 | `tst/EnergyPlus/unit/DaylightingDevices.unit.cc` | caution | 217 | 45 | C ABI | Pointers and manual memory (9); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/NodeInputManager.unit.cc` | caution | 117 | 45 | C ABI | Pointers and manual memory (13) |
| 2 | `tst/EnergyPlus/unit/Psychrometrics.unit.cc` | caution | 462 | 45 | C ABI | Pointers and manual memory (36); Division and modulo (6) |
| 2 | `tst/EnergyPlus/unit/BranchInputManager.unit.cc` | caution | 576 | 43 | C ABI | Pointers and manual memory (23) |
| 2 | `tst/EnergyPlus/unit/WinCalcEngine.unit.cc` | caution | 268 | 43 | C ABI | Pointers and manual memory (21) |
| 2 | `tst/EnergyPlus/unit/ChillerConstantCOP.unit.cc` | caution | 249 | 41 | C ABI | Pointers and manual memory (16) |
| 2 | `tst/EnergyPlus/unit/CommandLineInterface.unit.cc` | caution | 402 | 41 | C ABI | Pointers and manual memory (4); Division and modulo (8) |
| 2 | `tst/EnergyPlus/unit/PlantChillers.unit.cc` | caution | 427 | 41 | C ABI | Pointers and manual memory (31); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/UtilityRoutines.unit.cc` | caution | 308 | 41 | C ABI | Pointers and manual memory (24) |
| 2 | `tst/EnergyPlus/unit/CrossVentMgr.unit.cc` | caution | 159 | 40 | C ABI | Pointers and manual memory (1) |
| 2 | `tst/EnergyPlus/unit/HeatingCoils.unit.cc` | caution | 225 | 40 | C ABI | Pointers and manual memory (21) |
| 2 | `tst/EnergyPlus/unit/PVWatts.unit.cc` | caution | 378 | 40 | C ABI | Pointers and manual memory (22) |
| 2 | `tst/EnergyPlus/unit/BaseboardElectric.unit.cc` | caution | 92 | 39 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/BoilerSteam.unit.cc` | caution | 222 | 37 | C ABI | Pointers and manual memory (13); Integer width and overflow (2) |
| 2 | `tst/EnergyPlus/unit/EconomicLifeCycleCost.unit.cc` | caution | 614 | 37 | C ABI | Pointers and manual memory (8); Integer width and overflow (1) |
| 2 | `tst/EnergyPlus/unit/OutsideEnergySources.unit.cc` | caution | 195 | 37 | C ABI | Pointers and manual memory (18); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/RunPeriod.unit.cc` | caution | 401 | 37 | C ABI | Pointers and manual memory (7) |
| 2 | `tst/EnergyPlus/unit/ICSCollector.unit.cc` | caution | 198 | 36 | C ABI | Pointers and manual memory (5) |
| 2 | `tst/EnergyPlus/unit/Humidifiers.unit.cc` | caution | 271 | 35 | C ABI | Pointers and manual memory (19) |
| 2 | `tst/EnergyPlus/unit/Photovoltaics.unit.cc` | caution | 223 | 35 | C ABI | Pointers and manual memory (13) |
| 2 | `tst/EnergyPlus/unit/WaterToAirHeatPump.unit.cc` | caution | 278 | 35 | C ABI | Pointers and manual memory (10) |
| 2 | `tst/EnergyPlus/unit/ChillerElectric.unit.cc` | caution | 345 | 34 | C ABI | Pointers and manual memory (26); Division and modulo (1) |
| 2 | `tst/EnergyPlus/unit/OutputReportData.unit.cc` | caution | 435 | 34 | C ABI | Pointers and manual memory (88) |
| 2 | `tst/EnergyPlus/unit/FluidCoolers.unit.cc` | caution | 507 | 33 | C ABI | Pointers and manual memory (42) |
| 2 | `tst/EnergyPlus/unit/PlantUtilities.unit.cc` | caution | 418 | 33 | C ABI | Pointers and manual memory (61); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/SimulationManager.unit.cc` | caution | 504 | 33 | C ABI | Pointers and manual memory (22) |
| 2 | `tst/EnergyPlus/unit/MixerComponent.unit.cc` | caution | 283 | 31 | C ABI | Pointers and manual memory (26); Division and modulo (8) |
| 2 | `tst/EnergyPlus/unit/ResultsFramework.unit.cc` | caution | 529 | 31 | C ABI | Pointers and manual memory (10); Integer width and overflow (6) |
| 2 | `tst/EnergyPlus/unit/BoilerHotWater.unit.cc` | caution | 327 | 30 | C ABI | Pointers and manual memory (25); Integer width and overflow (1) |
| 2 | `tst/EnergyPlus/unit/HVACStandaloneERV.unit.cc` | caution | 234 | 30 | C ABI | Pointers and manual memory (14) |
| 2 | `tst/EnergyPlus/unit/HVACInterfaceManager.unit.cc` | caution | 231 | 29 | C ABI | Pointers and manual memory (18) |
| 2 | `tst/EnergyPlus/unit/PlantLoadProfile.unit.cc` | caution | 229 | 28 | C ABI | Pointers and manual memory (23); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/FiniteDifferenceGroundTemperatureModel.unit.cc` | caution | 265 | 25 | C ABI | Pointers and manual memory (26); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/OccupantDiversity.unit.cc` | caution | 2077 | 25 | C ABI | Pointers and manual memory (2) |
| 2 | `tst/EnergyPlus/unit/DataZoneEquipment.unit.cc` | caution | 391 | 24 | C ABI | Pointers and manual memory (19) |
| 2 | `tst/EnergyPlus/unit/IntegratedHeatPump.unit.cc` | caution | 1603 | 24 | C ABI | Pointers and manual memory (28) |
| 2 | `tst/EnergyPlus/unit/SQLite.unit.cc` | caution | 1049 | 24 | C ABI | Pointers and manual memory (67) |
| 2 | `tst/EnergyPlus/unit/Fans.unit.cc` | caution | 432 | 23 | C ABI | Pointers and manual memory (47); Division and modulo (9) |
| 2 | `tst/EnergyPlus/unit/Material.unit.cc` | caution | 563 | 23 | C ABI | Pointers and manual memory (37); Null references (20) |
| 2 | `tst/EnergyPlus/unit/PlantCentralGSHP.unit.cc` | caution | 700 | 23 | C ABI | Pointers and manual memory (41); Division and modulo (4) |
| 2 | `tst/EnergyPlus/unit/DataSurfaces.unit.cc` | caution | 550 | 22 | C ABI | Pointers and manual memory (20); Division and modulo (1) |
| 2 | `tst/EnergyPlus/unit/Pumps.unit.cc` | caution | 847 | 21 | C ABI | Pointers and manual memory (71) |
| 2 | `tst/EnergyPlus/unit/WaterManager.unit.cc` | caution | 326 | 21 | C ABI | Pointers and manual memory (30); Division and modulo (6) |
| 2 | `tst/EnergyPlus/unit/TranspiredCollector.unit.cc` | caution | 211 | 20 | C ABI | Pointers and manual memory (10) |
| 2 | `tst/EnergyPlus/unit/EvaporativeFluidCoolers.unit.cc` | caution | 563 | 19 | C ABI | Pointers and manual memory (46) |
| 2 | `tst/EnergyPlus/unit/SwimmingPool.unit.cc` | caution | 536 | 19 | C ABI | Pointers and manual memory (32); Null references (8) |
| 2 | `tst/EnergyPlus/unit/ElectricBaseboardRadiator.unit.cc` | caution | 623 | 18 | C ABI | Pointers and manual memory (22) |
| 2 | `tst/EnergyPlus/unit/HeatBalanceMovableInsulation.unit.cc` | caution | 344 | 18 | C ABI | Pointers and manual memory (28); Null references (4) |
| 2 | `tst/EnergyPlus/unit/EquipAndOperations.unit.cc` | caution | 566 | 16 | C ABI | Pointers and manual memory (14); Class inheritance (1) |
| 2 | `tst/EnergyPlus/unit/PhotovoltaicThermalCollectors.unit.cc` | caution | 448 | 15 | C ABI | Pointers and manual memory (18); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/SizingAnalysisObjects.unit.cc` | caution | 499 | 15 | C ABI | Pointers and manual memory (21); Integer width and overflow (6) |
| 2 | `tst/EnergyPlus/unit/DataSizing.unit.cc` | caution | 498 | 13 | C ABI | Pointers and manual memory (18); Integer width and overflow (6) |
| 2 | `tst/EnergyPlus/unit/OutputReportTabularAnnual.unit.cc` | caution | 666 | 13 | C ABI | Pointers and manual memory (73); String offsets and slicing (3) |
| 2 | `tst/EnergyPlus/unit/AirTerminalSingleDuctPIUReheat.unit.cc` | caution | 1332 | 12 | C ABI | Pointers and manual memory (11) |
| 2 | `tst/EnergyPlus/unit/General.unit.cc` | caution | 734 | 12 | C ABI | Pointers and manual memory (50); Division and modulo (13) |
| 2 | `tst/EnergyPlus/unit/DOASEffectOnZoneSizing.unit.cc` | caution | 377 | 11 | C ABI | Pointers and manual memory (26) |
| 2 | `tst/EnergyPlus/unit/EcoRoofManager.unit.cc` | caution | 348 | 11 | C ABI | Pointers and manual memory (27) |
| 2 | `tst/EnergyPlus/unit/ChillerReformulatedEIR.unit.cc` | caution | 434 | 9 | C ABI | Pointers and manual memory (55); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/HWBaseboardRadiator.unit.cc` | caution | 406 | 9 | C ABI | Pointers and manual memory (29) |
| 2 | `tst/EnergyPlus/unit/HeatBalanceAirManager.unit.cc` | caution | 1046 | 9 | C ABI | Pointers and manual memory (17) |
| 2 | `tst/EnergyPlus/unit/PlantManager.unit.cc` | caution | 648 | 9 | C ABI | Pointers and manual memory (38); Integer width and overflow (4) |
| 2 | `tst/EnergyPlus/unit/EvaporativeCoolers.unit.cc` | caution | 785 | 8 | C ABI | Pointers and manual memory (53) |
| 2 | `tst/EnergyPlus/unit/HeatBalanceIntRadExchange.unit.cc` | caution | 916 | 8 | C ABI | Pointers and manual memory (26); Division and modulo (18) |
| 2 | `tst/EnergyPlus/unit/DElightManager.unit.cc` | caution | 342 | 7 | C ABI | Pointers and manual memory (10); Integer width and overflow (1) |
| 2 | `tst/EnergyPlus/unit/ChillerExhaustAbsorption.unit.cc` | caution | 1409 | 6 | C ABI | Pointers and manual memory (22) |
| 2 | `tst/EnergyPlus/unit/MoistureBalanceEMPD.unit.cc` | caution | 497 | 5 | C ABI | Pointers and manual memory (25); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/OASystemHWPreheatCoil.unit.cc` | caution | 1826 | 5 | C ABI | Pointers and manual memory (4) |
| 2 | `tst/EnergyPlus/unit/AirLoopHVACDOAS.unit.cc` | caution | 10655 | 0 | C ABI | Pointers and manual memory (54); Exceptions (3) |
| 2 | `tst/EnergyPlus/unit/AirTerminalSingleDuct.unit.cc` | caution | 1686 | 0 | C ABI | Pointers and manual memory (120); Null references (16) |
| 2 | `tst/EnergyPlus/unit/AirTerminalSingleDuctConstantVolumeNoReheat.unit.cc` | caution | 1144 | 0 | C ABI | Pointers and manual memory (69); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/AirTerminalSingleDuctMixer.unit.cc` | caution | 7533 | 0 | C ABI | Pointers and manual memory (112); Integer width and overflow (44) |
| 2 | `tst/EnergyPlus/unit/AirflowNetworkComponents.unit.cc` | caution | 4301 | 0 | C ABI | Pointers and manual memory (47); Division and modulo (8) |
| 2 | `tst/EnergyPlus/unit/AirflowNetworkConditions.unit.cc` | caution | 6290 | 0 | C ABI | Pointers and manual memory (104) |
| 2 | `tst/EnergyPlus/unit/AirflowNetworkHVAC.unit.cc` | caution | 20019 | 0 | C ABI | Pointers and manual memory (162); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/Autosizing/` | caution | 11742 | 0 | C ABI | Pointers and manual memory (1234); Integer width and overflow (548) |
| 2 | `tst/EnergyPlus/unit/BaseboardRadiator.unit.cc` | caution | 596 | 0 | C ABI | Pointers and manual memory (25) |
| 2 | `tst/EnergyPlus/unit/BranchNodeConnections.unit.cc` | caution | 2117 | 0 | C ABI | Pointers and manual memory (32) |
| 2 | `tst/EnergyPlus/unit/ChillerAbsorption.unit.cc` | caution | 1830 | 0 | C ABI | Pointers and manual memory (16); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/ChillerElectricEIR.unit.cc` | caution | 895 | 0 | C ABI | Pointers and manual memory (94); Division and modulo (6) |
| 2 | `tst/EnergyPlus/unit/Coils/` | caution | 2557 | 0 | C ABI | Pointers and manual memory (44); Integer width and overflow (4) |
| 2 | `tst/EnergyPlus/unit/CondenserLoopTowers.unit.cc` | caution | 4930 | 0 | C ABI | Pointers and manual memory (210); Division and modulo (10) |
| 2 | `tst/EnergyPlus/unit/ConstructionAssignmentSet.unit.cc` | caution | 3225 | 0 | C ABI | Pointers and manual memory (130); Null references (10) |
| 2 | `tst/EnergyPlus/unit/ConvectionCoefficients.unit.cc` | caution | 3622 | 0 | C ABI | Pointers and manual memory (228); Integer width and overflow (157) |
| 2 | `tst/EnergyPlus/unit/CurveManager.unit.cc` | caution | 1832 | 0 | C ABI | Pointers and manual memory (21); Division and modulo (13) |
| 2 | `tst/EnergyPlus/unit/DXCoils.unit.cc` | caution | 7860 | 0 | C ABI | Pointers and manual memory (284); Division and modulo (29) |
| 2 | `tst/EnergyPlus/unit/DataHeatBalance.unit.cc` | caution | 1219 | 0 | C ABI | Pointers and manual memory (49) |
| 2 | `tst/EnergyPlus/unit/DaylightingManager.unit.cc` | caution | 3720 | 0 | C ABI | Pointers and manual memory (136); Integer width and overflow (52) |
| 2 | `tst/EnergyPlus/unit/DesiccantDehumidifiers.unit.cc` | caution | 6126 | 0 | C ABI | Pointers and manual memory (32) |
| 2 | `tst/EnergyPlus/unit/DualDuct.unit.cc` | caution | 563 | 0 | C ABI | Pointers and manual memory (61); Null references (6) |
| 2 | `tst/EnergyPlus/unit/DuctLoss.unit.cc` | caution | 1641 | 0 | C ABI | Pointers and manual memory (5) |
| 2 | `tst/EnergyPlus/unit/EMSManager.unit.cc` | caution | 3007 | 0 | C ABI | Pointers and manual memory (229); Null references (10) |
| 2 | `tst/EnergyPlus/unit/EconomicTariff.unit.cc` | caution | 1596 | 0 | C ABI | Pointers and manual memory (114); Integer width and overflow (2) |
| 2 | `tst/EnergyPlus/unit/ElectricPowerServiceManager.unit.cc` | caution | 1320 | 0 | C ABI | Pointers and manual memory (128) |
| 2 | `tst/EnergyPlus/unit/ExhaustSystem.unit.cc` | caution | 790 | 0 | C ABI | Pointers and manual memory (20); Null references (1) |
| 2 | `tst/EnergyPlus/unit/FanCoilUnits.unit.cc` | caution | 4248 | 0 | C ABI | Pointers and manual memory (226); Integer width and overflow (38) |
| 2 | `tst/EnergyPlus/unit/FaultsManager.unit.cc` | caution | 800 | 0 | C ABI | Pointers and manual memory (44); Null references (10) |
| 2 | `tst/EnergyPlus/unit/FuelCellElectricGenerator.unit.cc` | caution | 1856 | 0 | C ABI | Pointers and manual memory (4); Null references (4) |
| 2 | `tst/EnergyPlus/unit/Furnaces.unit.cc` | caution | 1787 | 0 | C ABI | Pointers and manual memory (35); Integer width and overflow (2) |
| 2 | `tst/EnergyPlus/unit/GroundHeatExchangers/` | caution | 4355 | 0 | C ABI | Pointers and manual memory (121); Division and modulo (25) |
| 2 | `tst/EnergyPlus/unit/HVACControllers.unit.cc` | caution | 1003 | 0 | C ABI | Pointers and manual memory (60); Integer width and overflow (5) |
| 2 | `tst/EnergyPlus/unit/HVACDXSystem.unit.cc` | caution | 1128 | 0 | C ABI | Pointers and manual memory (39); Division and modulo (4) |
| 2 | `tst/EnergyPlus/unit/HVACFan.unit.cc` | caution | 1045 | 0 | C ABI | Pointers and manual memory (104); Null references (18) |
| 2 | `tst/EnergyPlus/unit/HVACFourPipeBeam.unit.cc` | caution | 4313 | 0 | C ABI | Pointers and manual memory (45); Division and modulo (1) |
| 2 | `tst/EnergyPlus/unit/HVACHXAssistedCoolingCoil.unit.cc` | caution | 1056 | 0 | C ABI | Pointers and manual memory (23) |
| 2 | `tst/EnergyPlus/unit/HVACManager.unit.cc` | caution | 752 | 0 | C ABI | Pointers and manual memory (28); Division and modulo (7) |
| 2 | `tst/EnergyPlus/unit/HVACMultiSpeedHeatPump.unit.cc` | caution | 2009 | 0 | C ABI | Pointers and manual memory (52); Division and modulo (1) |
| 2 | `tst/EnergyPlus/unit/HVACSizingSimulationManager.unit.cc` | caution | 943 | 0 | C ABI | Pointers and manual memory (73); Integer width and overflow (64) |
| 2 | `tst/EnergyPlus/unit/HVACUnitaryBypassVAV.unit.cc` | caution | 1606 | 0 | C ABI | Pointers and manual memory (63); Class inheritance (1) |
| 2 | `tst/EnergyPlus/unit/HVACVariableRefrigerantFlow.unit.cc` | caution | 26906 | 0 | C ABI | Pointers and manual memory (336); Division and modulo (31) |
| 2 | `tst/EnergyPlus/unit/HeatBalFiniteDiffManager.unit.cc` | caution | 1504 | 0 | C ABI | Pointers and manual memory (45); Integer width and overflow (4) |
| 2 | `tst/EnergyPlus/unit/HeatBalanceKivaManager.unit.cc` | caution | 927 | 0 | C ABI | Pointers and manual memory (33); Integer width and overflow (5) |
| 2 | `tst/EnergyPlus/unit/HeatBalanceManager.unit.cc` | caution | 3737 | 0 | C ABI | Pointers and manual memory (121); Null references (14) |
| 2 | `tst/EnergyPlus/unit/HeatBalanceSurfaceManager.unit.cc` | caution | 8936 | 0 | C ABI | Pointers and manual memory (363); Division and modulo (9) |
| 2 | `tst/EnergyPlus/unit/HeatPumpWaterToWaterSimple.unit.cc` | caution | 1366 | 0 | C ABI | Pointers and manual memory (29) |
| 2 | `tst/EnergyPlus/unit/HeatRecovery.unit.cc` | caution | 3977 | 0 | C ABI | Pointers and manual memory (81); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/HybridModel.unit.cc` | caution | 635 | 0 | C ABI | Pointers and manual memory (48); Division and modulo (4) |
| 2 | `tst/EnergyPlus/unit/IndoorGreen.unit.cc` | caution | 198 | 0 | C ABI | Pointers and manual memory (8); Integer width and overflow (4) |
| 2 | `tst/EnergyPlus/unit/InputProcessor.unit.cc` | caution | 4369 | 0 | C ABI | Pointers and manual memory (96) |
| 2 | `tst/EnergyPlus/unit/InternalHeatGains.unit.cc` | caution | 5961 | 0 | C ABI | Pointers and manual memory (230); Integer width and overflow (28) |
| 2 | `tst/EnergyPlus/unit/LowTempRadiantSystem.unit.cc` | caution | 4241 | 0 | C ABI | Pointers and manual memory (206); Division and modulo (18) |
| 2 | `tst/EnergyPlus/unit/MixedAir.unit.cc` | caution | 7465 | 0 | C ABI | Pointers and manual memory (257); Division and modulo (55) |
| 2 | `tst/EnergyPlus/unit/OutdoorAirUnit.unit.cc` | caution | 897 | 0 | C ABI | Pointers and manual memory (37); Integer width and overflow (8) |
| 2 | `tst/EnergyPlus/unit/OutputProcessor.unit.cc` | caution | 4938 | 0 | C ABI | Pointers and manual memory (487); Integer width and overflow (312) |
| 2 | `tst/EnergyPlus/unit/OutputReportTabular.unit.cc` | caution | 11161 | 0 | C ABI | Pointers and manual memory (509); Division and modulo (166) |
| 2 | `tst/EnergyPlus/unit/PackagedTerminalHeatPump.unit.cc` | caution | 4644 | 0 | C ABI | Pointers and manual memory (90); Integer width and overflow (4) |
| 2 | `tst/EnergyPlus/unit/PlantCondLoopOperation.unit.cc` | caution | 1295 | 0 | C ABI | Pointers and manual memory (70); Class inheritance (1) |
| 2 | `tst/EnergyPlus/unit/PlantHeatExchangerFluidToFluid.unit.cc` | caution | 2298 | 0 | C ABI | Pointers and manual memory (49); Division and modulo (7) |
| 2 | `tst/EnergyPlus/unit/PlantLoopHeatPumpEIR.unit.cc` | caution | 7333 | 0 | C ABI | Pointers and manual memory (619); Division and modulo (46) |
| 2 | `tst/EnergyPlus/unit/PlantPipingSystemsManager.unit.cc` | caution | 2068 | 0 | C ABI | Pointers and manual memory (96); Division and modulo (5) |
| 2 | `tst/EnergyPlus/unit/PoweredInductionUnits.unit.cc` | caution | 2880 | 0 | C ABI | Pointers and manual memory (156); Division and modulo (4) |
| 2 | `tst/EnergyPlus/unit/PurchasedAirManager.unit.cc` | caution | 1335 | 0 | C ABI | Pointers and manual memory (64); Division and modulo (4) |
| 2 | `tst/EnergyPlus/unit/RefrigeratedCase.unit.cc` | caution | 2735 | 0 | C ABI | Pointers and manual memory (25); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/ReportCoilSelection.unit.cc` | caution | 1007 | 0 | C ABI | Pointers and manual memory (111); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/RoomAirflowNetwork.unit.cc` | caution | 757 | 0 | C ABI | Pointers and manual memory (32); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/SZVAVModel.unit.cc` | caution | 1247 | 0 | C ABI | Pointers and manual memory (45); Integer width and overflow (2) |
| 2 | `tst/EnergyPlus/unit/ScheduleManager.unit.cc` | caution | 3093 | 0 | C ABI | Pointers and manual memory (324); Null references (56) |
| 2 | `tst/EnergyPlus/unit/SetPointManager.unit.cc` | caution | 1685 | 0 | C ABI | Pointers and manual memory (155); Null references (20) |
| 2 | `tst/EnergyPlus/unit/SimAirServingZones.unit.cc` | caution | 2193 | 0 | C ABI | Pointers and manual memory (64); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/SingleDuct.unit.cc` | caution | 3176 | 0 | C ABI | Pointers and manual memory (141); Division and modulo (9) |
| 2 | `tst/EnergyPlus/unit/SizeWaterHeatingCoil.unit.cc` | caution | 1370 | 0 | C ABI | Pointers and manual memory (76) |
| 2 | `tst/EnergyPlus/unit/SizingManager.unit.cc` | caution | 3951 | 0 | C ABI | Pointers and manual memory (345) |
| 2 | `tst/EnergyPlus/unit/SolarShading.unit.cc` | caution | 7352 | 0 | C ABI | Pointers and manual memory (329); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/Standard621SimplifiedProcedure.unit.cc` | caution | 3170 | 0 | C ABI | Pointers and manual memory (3) |
| 2 | `tst/EnergyPlus/unit/StandardRatings.unit.cc` | caution | 11800 | 0 | C ABI | Pointers and manual memory (244); Division and modulo (9) |
| 2 | `tst/EnergyPlus/unit/SurfaceGeometry.unit.cc` | caution | 15246 | 0 | C ABI | Pointers and manual memory (423); Division and modulo (10) |
| 2 | `tst/EnergyPlus/unit/SystemAvailabilityManager.unit.cc` | caution | 829 | 0 | C ABI | Pointers and manual memory (62); Integer width and overflow (78) |
| 2 | `tst/EnergyPlus/unit/SystemReports.unit.cc` | caution | 334 | 0 | C ABI | Pointers and manual memory (15) |
| 2 | `tst/EnergyPlus/unit/ThermalChimney.unit.cc` | caution | 1076 | 0 | C ABI | Pointers and manual memory (13) |
| 2 | `tst/EnergyPlus/unit/ThermalComfort.unit.cc` | caution | 2022 | 0 | C ABI | Pointers and manual memory (73); Division and modulo (1) |
| 2 | `tst/EnergyPlus/unit/UnitHeater.unit.cc` | caution | 2219 | 0 | C ABI | Pointers and manual memory (29) |
| 2 | `tst/EnergyPlus/unit/UnitaryHybridAirConditioner.unit.cc` | caution | 1454 | 0 | C ABI | Pointers and manual memory (61); Division and modulo (24) |
| 2 | `tst/EnergyPlus/unit/UnitarySystem.unit.cc` | caution | 26440 | 0 | C ABI | Pointers and manual memory (750); Division and modulo (54) |
| 2 | `tst/EnergyPlus/unit/VAVDefMinMaxFlow.unit.cc` | caution | 984 | 0 | C ABI | Pointers and manual memory (47); Division and modulo (1) |
| 2 | `tst/EnergyPlus/unit/VariableSpeedCoils.unit.cc` | caution | 7113 | 0 | C ABI | Pointers and manual memory (66); Division and modulo (3) |
| 2 | `tst/EnergyPlus/unit/VentilatedSlab.unit.cc` | caution | 2153 | 0 | C ABI | Pointers and manual memory (12) |
| 2 | `tst/EnergyPlus/unit/WaterCoils.unit.cc` | caution | 1496 | 0 | C ABI | Pointers and manual memory (102); Division and modulo (17) |
| 2 | `tst/EnergyPlus/unit/WaterThermalTanks.unit.cc` | caution | 6498 | 0 | C ABI | Pointers and manual memory (205); Division and modulo (19) |
| 2 | `tst/EnergyPlus/unit/WaterToAirHeatPumpSimple.unit.cc` | caution | 1518 | 0 | C ABI | Pointers and manual memory (135); Division and modulo (28) |
| 2 | `tst/EnergyPlus/unit/WaterUse.unit.cc` | caution | 1804 | 0 | C ABI | Pointers and manual memory (71); Null references (14) |
| 2 | `tst/EnergyPlus/unit/WeatherManager.unit.cc` | caution | 2673 | 0 | C ABI | Pointers and manual memory (113); Division and modulo (12) |
| 2 | `tst/EnergyPlus/unit/WindowAC.unit.cc` | caution | 886 | 0 | C ABI | Pointers and manual memory (28); Division and modulo (2) |
| 2 | `tst/EnergyPlus/unit/WindowEquivalentLayer.unit.cc` | caution | 1794 | 0 | C ABI | Pointers and manual memory (30) |
| 2 | `tst/EnergyPlus/unit/WindowManager.unit.cc` | caution | 8280 | 0 | C ABI | Pointers and manual memory (112); Division and modulo (19) |
| 2 | `tst/EnergyPlus/unit/WindowManagerExteriorThermal.unit.cc` | caution | 682 | 0 | C ABI | Pointers and manual memory (61) |
| 2 | `tst/EnergyPlus/unit/ZoneContaminantPredictorCorrector.unit.cc` | caution | 778 | 0 | C ABI | Pointers and manual memory (39); Division and modulo (4) |
| 2 | `tst/EnergyPlus/unit/ZoneEquipmentManager.unit.cc` | caution | 5715 | 0 | C ABI | Pointers and manual memory (296); Division and modulo (53) |
| 2 | `tst/EnergyPlus/unit/ZoneHVACEvaporativeCooler.unit.cc` | caution | 558 | 0 | C ABI | Pointers and manual memory (47); Integer width and overflow (4) |
| 2 | `tst/EnergyPlus/unit/ZoneTempPredictorCorrector.unit.cc` | caution | 2185 | 0 | C ABI | Pointers and manual memory (184); Integer width and overflow (70) |
| 2 | `tst/EnergyPlus/unit/api/` | caution | 773 | 0 | C ABI | Pointers and manual memory (39); Integer width and overflow (116) |

## system libraries dependencies

| Package | Units | Mojo | Fit | Note |
| --- | ---: | --- | --- | --- |
| `<EnergyPlus/Data/EnergyPlusData.hh>` | 455 | ? | unknown |  |
| `<EnergyPlus/DataEnvironment.hh>` | 277 | ? | unknown |  |
| `<EnergyPlus/UtilityRoutines.hh>` | 248 | ? | unknown |  |
| `<gtest/gtest.h>` | 243 | ? | unknown |  |
| `<EnergyPlus/ScheduleManager.hh>` | 234 | ? | unknown |  |
| `<EnergyPlus/DataHVACGlobals.hh>` | 220 | ? | unknown |  |
| `<EnergyPlus/DataLoopNode.hh>` | 211 | ? | unknown |  |
| `<EnergyPlus/DataHeatBalance.hh>` | 208 | ? | unknown |  |
| `<EnergyPlus/Psychrometrics.hh>` | 200 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/InputProcessor.hh>` | 199 | ? | unknown |  |
| `<EnergyPlus/OutputProcessor.hh>` | 180 | ? | unknown |  |
| `<EnergyPlus/DataSizing.hh>` | 177 | ? | unknown |  |
| `<EnergyPlus/General.hh>` | 171 | ? | unknown |  |
| `<EnergyPlus/DataIPShortCuts.hh>` | 131 | ? | unknown |  |
| `<EnergyPlus/DataZoneEquipment.hh>` | 129 | ? | unknown |  |
| `<ObjexxFCL/Array.functions.hh>` | 128 | ? | unknown |  |
| `<EnergyPlus/Plant/DataPlant.hh>` | 127 | ? | unknown |  |
| `<EnergyPlus/NodeInputManager.hh>` | 126 | ? | unknown |  |
| `<EnergyPlus/PlantUtilities.hh>` | 119 | ? | unknown |  |
| `<EnergyPlus/OutputReportPredefined.hh>` | 115 | ? | unknown |  |
| `<EnergyPlus/FluidProperties.hh>` | 113 | ? | unknown |  |
| `<EnergyPlus/DataSurfaces.hh>` | 106 | ? | unknown |  |
| `<EnergyPlus/BranchNodeConnections.hh>` | 105 | ? | unknown |  |
| `<EnergyPlus/ZoneTempPredictorCorrector.hh>` | 103 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceManager.hh>` | 102 | ? | unknown |  |
| `<EnergyPlus/CurveManager.hh>` | 101 | ? | unknown |  |
| `<ObjexxFCL/Fmath.hh>` | 101 | ? | unknown |  |
| `<ObjexxFCL/Array1D.hh>` | 89 | ? | unknown |  |
| `<EnergyPlus/EMSManager.hh>` | 83 | ? | unknown |  |
| `<EnergyPlus/DataHeatBalFanSys.hh>` | 80 | ? | unknown |  |
| `<EnergyPlus/DataZoneEnergyDemands.hh>` | 80 | ? | unknown |  |
| `<EnergyPlus/IOFiles.hh>` | 78 | ? | unknown |  |
| `<EnergyPlus/GlobalNames.hh>` | 74 | ? | unknown |  |
| `<EnergyPlus/GeneralRoutines.hh>` | 73 | ? | unknown |  |
| `<EnergyPlus/DataGlobals.hh>` | 72 | ? | unknown |  |
| `<EnergyPlus/Construction.hh>` | 69 | ? | unknown |  |
| `<EnergyPlus/DataHeatBalSurface.hh>` | 66 | ? | unknown |  |
| `<EnergyPlus/Fans.hh>` | 65 | ? | unknown |  |
| `<EnergyPlus/SimulationManager.hh>` | 64 | ? | unknown |  |
| `<EnergyPlus/Material.hh>` | 63 | ? | unknown |  |
| `<EnergyPlus/DataAirSystems.hh>` | 54 | ? | unknown |  |
| `<EnergyPlus/OutAirNodeManager.hh>` | 54 | ? | unknown |  |
| `<EnergyPlus/SurfaceGeometry.hh>` | 53 | ? | unknown |  |
| `<EnergyPlus/DataGlobalConstants.hh>` | 52 | ? | unknown |  |
| `<EnergyPlus/Autosizing/Base.hh>` | 51 | ? | unknown |  |
| `<EnergyPlus/DataAirLoop.hh>` | 51 | ? | unknown |  |
| `<EnergyPlus/WeatherManager.hh>` | 51 | ? | unknown |  |
| `<EnergyPlus/DataContaminantBalance.hh>` | 48 | ? | unknown |  |
| `<EnergyPlus/EnergyPlus.hh>` | 48 | ? | unknown |  |
| `<EnergyPlus/DataErrorTracking.hh>` | 41 | ? | unknown |  |
| `<EnergyPlus/WaterCoils.hh>` | 41 | ? | unknown |  |
| `<EnergyPlus/MixedAir.hh>` | 40 | ? | unknown |  |
| `<EnergyPlus/DataDefineEquip.hh>` | 39 | ? | unknown |  |
| `<EnergyPlus/InternalHeatGains.hh>` | 39 | ? | unknown |  |
| `<EnergyPlus/DataBranchAirLoopPlant.hh>` | 38 | ? | unknown |  |
| `<EnergyPlus/FileSystem.hh>` | 37 | ? | unknown |  |
| `<EnergyPlus/HeatingCoils.hh>` | 37 | ? | unknown |  |
| `<EnergyPlus/DataSystemVariables.hh>` | 36 | ? | unknown |  |
| `<ObjexxFCL/string.functions.hh>` | 36 | ? | unknown |  |
| `<AirflowNetwork/Solver.hpp>` | 34 | ? | unknown |  |
| `<EnergyPlus/DXCoils.hh>` | 34 | ? | unknown |  |
| `<EnergyPlus/Data/BaseData.hh>` | 34 | ? | unknown |  |
| `<EnergyPlus/SizingManager.hh>` | 33 | ? | unknown |  |
| `<EnergyPlus/DataStringGlobals.hh>` | 32 | ? | unknown |  |
| `<EnergyPlus/ElectricPowerServiceManager.hh>` | 32 | ? | unknown |  |
| `<EnergyPlus/ZoneEquipmentManager.hh>` | 32 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceSurfaceManager.hh>` | 31 | ? | unknown |  |
| `<EnergyPlus/SimAirServingZones.hh>` | 31 | ? | unknown |  |
| `<EnergyPlus/BranchInputManager.hh>` | 28 | ? | unknown |  |
| `<EnergyPlus/OutputReportTabular.hh>` | 28 | ? | unknown |  |
| `<EnergyPlus/ZoneAirLoopEquipmentManager.hh>` | 28 | ? | unknown |  |
| `<EnergyPlus/DataPrecisionGlobals.hh>` | 27 | ? | unknown |  |
| `<EnergyPlus/DisplayRoutines.hh>` | 26 | ? | unknown |  |
| `<EnergyPlus/DataRoomAirModel.hh>` | 25 | ? | unknown |  |
| `<EnergyPlus/FaultsManager.hh>` | 25 | ? | unknown |  |
| `<EnergyPlus/ReportCoilSelection.hh>` | 25 | ? | unknown |  |
| `<EnergyPlus/DataWater.hh>` | 24 | ? | unknown |  |
| `<EnergyPlus/DataZoneControls.hh>` | 24 | ? | unknown |  |
| `<EnergyPlus/DaylightingManager.hh>` | 24 | ? | unknown |  |
| `<EnergyPlus/Plant/PlantLocation.hh>` | 24 | ? | unknown |  |
| `<EnergyPlus/SolarShading.hh>` | 23 | ? | unknown |  |
| `<EnergyPlus/VariableSpeedCoils.hh>` | 23 | ? | unknown |  |
| `<EnergyPlus/WaterManager.hh>` | 23 | ? | unknown |  |
| `<EnergyPlus/ZonePlenum.hh>` | 23 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingCapacitySizing.hh>` | 22 | ? | unknown |  |
| `<EnergyPlus/ConvectionCoefficients.hh>` | 22 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceInternalHeatGains.hh>` | 22 | ? | unknown |  |
| `<EnergyPlus/UnitarySystem.hh>` | 22 | ? | unknown |  |
| `<EnergyPlus/Plant/PlantManager.hh>` | 21 | ? | unknown |  |
| `<EnergyPlus/SingleDuct.hh>` | 21 | ? | unknown |  |
| `<EnergyPlus/SteamCoils.hh>` | 20 | ? | unknown |  |
| `<EnergyPlus/DataRuntimeLanguage.hh>` | 19 | ? | unknown |  |
| `<EnergyPlus/SetPointManager.hh>` | 19 | ? | unknown |  |
| `<EnergyPlus/DataViewFactorInformation.hh>` | 18 | ? | unknown |  |
| `<EnergyPlus/HVACVariableRefrigerantFlow.hh>` | 18 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingCapacitySizing.hh>` | 17 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDX.hh>` | 17 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceIntRadExchange.hh>` | 17 | ? | unknown |  |
| `<EnergyPlus/WindowManager.hh>` | 17 | ? | unknown |  |
| `<ObjexxFCL/Array2D.hh>` | 17 | ? | unknown |  |
| `<EnergyPlus/ConfiguredFunctions.hh>` | 16 | ? | unknown |  |
| `<EnergyPlus/HVACHXAssistedCoolingCoil.hh>` | 16 | ? | unknown |  |
| `<EnergyPlus/PoweredInductionUnits.hh>` | 16 | ? | unknown |  |
| `<EnergyPlus/WaterThermalTanks.hh>` | 16 | ? | unknown |  |
| `<EnergyPlus/SQLiteProcedures.hh>` | 15 | ? | unknown |  |
| `<ObjexxFCL/member.functions.hh>` | 15 | ? | unknown |  |
| `<EnergyPlus/DataBranchNodeConnections.hh>` | 14 | ? | unknown |  |
| `<EnergyPlus/PluginManager.hh>` | 14 | ? | unknown |  |
| `<EnergyPlus/ResultsFramework.hh>` | 14 | ? | unknown |  |
| `<EnergyPlus/SystemAvailabilityManager.hh>` | 14 | ? | unknown |  |
| `<EnergyPlus/ThermalComfort.hh>` | 14 | ? | unknown |  |
| `<EnergyPlus/Autosizing/All_Simple_Sizing.hh>` | 13 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingAirFlowSizing.hh>` | 13 | ? | unknown |  |
| `<EnergyPlus/DataConvergParams.hh>` | 13 | ? | unknown |  |
| `<EnergyPlus/Formatters.hh>` | 13 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceAirManager.hh>` | 13 | ? | unknown |  |
| `<EnergyPlus/MixerComponent.hh>` | 13 | ? | unknown |  |
| `<EnergyPlus/RefrigeratedCase.hh>` | 13 | ? | unknown |  |
| `<EnergyPlus/TARCOGParams.hh>` | 13 | ? | unknown |  |
| `<nlohmann/json.hpp>` | 13 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingAirFlowSizing.hh>` | 12 | ? | unknown |  |
| `<EnergyPlus/Autosizing/SystemAirFlowSizing.hh>` | 12 | ? | unknown |  |
| `<EnergyPlus/DataReportingFlags.hh>` | 12 | ? | unknown |  |
| `<EnergyPlus/FanCoilUnits.hh>` | 12 | ? | unknown |  |
| `<EnergyPlus/HVACControllers.hh>` | 12 | ? | unknown |  |
| `<EnergyPlus/HeatRecovery.hh>` | 12 | ? | unknown |  |
| `<EnergyPlus/SplitterComponent.hh>` | 12 | ? | unknown |  |
| `<EnergyPlus/DataOutputs.hh>` | 11 | ? | unknown |  |
| `<EnergyPlus/EvaporativeCoolers.hh>` | 11 | ? | unknown |  |
| `<EnergyPlus/HVACStandAloneERV.hh>` | 11 | ? | unknown |  |
| `<EnergyPlus/PurchasedAirManager.hh>` | 11 | ? | unknown |  |
| `<EnergyPlus/Vectors.hh>` | 11 | ? | unknown |  |
| `<EnergyPlus/WindowAC.hh>` | 11 | ? | unknown |  |
| `<EnergyPlus/DataMoistureBalance.hh>` | 10 | ? | unknown |  |
| `<EnergyPlus/DaylightingDevices.hh>` | 10 | ? | unknown |  |
| `<EnergyPlus/PhotovoltaicThermalCollectors.hh>` | 10 | ? | unknown |  |
| `<EnergyPlus/TARCOGGassesParams.hh>` | 10 | ? | unknown |  |
| `<EnergyPlus/UnitVentilator.hh>` | 10 | ? | unknown |  |
| `<AirflowNetwork/Elements.hpp>` | 9 | ? | unknown |  |
| `<EnergyPlus/DataPhotovoltaics.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/DesiccantDehumidifiers.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/HVACDXHeatPumpSystem.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/HybridModel.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/OutdoorAirUnit.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/PlantChillers.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/SystemReports.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/TranspiredCollector.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/UserDefinedComponents.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/WaterToAirHeatPumpSimple.hh>` | 9 | ? | unknown |  |
| `<EnergyPlus/EPVector.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/ExteriorEnergyUse.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/HVACManager.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/HVACSystemRootFindingAlgorithm.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/Humidifiers.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/HybridUnitaryAirConditioners.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/Photovoltaics.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/TARCOGCommon.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/UnitHeater.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/VentilatedSlab.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/WindowComplexManager.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/WindowEquivalentLayer.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/ZoneDehumidifier.hh>` | 8 | ? | unknown |  |
| `<EnergyPlus/BaseboardElectric.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/ChillerElectricEIR.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/ChillerReformulatedEIR.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/CondenserLoopTowers.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/CostEstimateManager.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/DataDaylighting.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/DataSurfaceLists.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/DataWindowEquivalentLayer.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/DualDuct.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/DuctLoss.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/EconomicTariff.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/Geometry/Vector3D.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/HVACSingleDuctInduc.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/HWBaseboardRadiator.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/HeatBalFiniteDiffManager.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/MicroCHPElectricGenerator.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/PhaseChangeModeling/HysteresisModel.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/PlantCondLoopOperation.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/PollutionModule.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/RuntimeLanguageProcessor.hh>` | 7 | ? | unknown |  |
| `<EnergyPlus/WaterUse.hh>` | 7 | ? | unknown |  |
| `<WCEMultiLayerOptics.hpp>` | 7 | ? | unknown |  |
| `<EnergyPlus/AirLoopHVACDOAS.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/BaseboardRadiator.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/Boilers.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/CommandLineInterface.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/ConstructionAssignmentSet.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/DataBSDFWindow.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/DataGenerators.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/DataMoistureBalanceEMPD.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/DisplacementVentMgr.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/ElectricBaseboardRadiator.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/FuelCellElectricGenerator.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/HVACCooledBeam.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/HVACInterfaceManager.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/HVACSizingSimulationManager.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/HighTempRadiantSystem.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/IceThermalStorage.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/LowTempRadiantSystem.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/MicroturbineElectricGenerator.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/MoistureBalanceEMPDManager.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/PlantPipingSystemsManager.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/Pumps.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/SolarCollectors.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/StandardRatings.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/SteamBaseboardRadiator.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/ZoneContaminantPredictorCorrector.hh>` | 6 | ? | unknown |  |
| `<ObjexxFCL/time.hh>` | 6 | ? | unknown |  |
| `<EnergyPlus/BoilerSteam.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/CTElectricGenerator.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/ChilledCeilingPanelSimple.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/ChillerAbsorption.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/ChillerIndirectAbsorption.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDXCurveFitPerformance.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/CoolTower.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/CrossVentMgr.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/DataDaylightingDevices.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/DataShadowingCombinations.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/DataVectorTypes.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/DemandManager.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/EarthTube.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/EcoRoofManager.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/EconomicLifeCycleCost.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/EvaporativeFluidCoolers.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/ExhaustAirSystemManager.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/FluidCoolers.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/Geometry/Plane.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/HVACFourPipeBeam.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/ICEngineElectricGenerator.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/IntegratedHeatPump.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/OutputReports.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/PipeHeatTransfer.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/PlantLoopHeatPumpEIR.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/ReturnAirPathManager.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/RoomAirModelAirflowNetwork.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/RoomAirModelManager.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/RoomAirModelUserTempPattern.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/StringUtilities.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/SwimmingPool.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/TARCOGGasses90.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/ThermalChimney.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/UFADManager.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/WaterToAirHeatPump.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/WindowManagerExteriorData.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/WindowModel.hh>` | 5 | ? | unknown |  |
| `<EnergyPlus/api/datatransfer.h>` | 5 | ? | unknown |  |
| `<fast_float/fast_float.h>` | 5 | ? | unknown |  |
| `<CLI/CLI11.hpp>` | 4 | ? | unknown |  |
| `<EnergyPlus/AirTerminalUnit.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingSHRSizing.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingAirflowUASizing.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/Autosizing/WaterHeatingCapacitySizing.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/ChillerElectricASHRAE205.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/ChillerExhaustAbsorption.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/ChillerGasAbsorption.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/Data/CommonIncludes.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/DataHVACSystems.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/DataSurfaceColors.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/EnergyPlusLogger.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/ExternalInterface.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/Furnaces.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/GeneratorFuelSupply.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/HVACMultiSpeedHeatPump.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/HVACUnitaryBypassVAV.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceHAMTManager.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/HeatPumpWaterToWaterSimple.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/IndoorGreen.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/CsvParser.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/IdfParser.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/InputValidation.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/MundtSimMgr.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/OutputReportData.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/OutputReportTabularAnnual.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/OutsideEnergySources.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/PVWatts.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/PackagedThermalStorageCoil.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/PierceSurface.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/Pipes.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/Plant/Enums.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/PlantCentralGSHP.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/PlantComponentTemperatureSources.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/PlantHeatExchangerFluidToFluid.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/PlantLoadProfile.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/PlantPressureSystem.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/SZVAVModel.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/SolarReflectionManager.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/SurfaceGroundHeatExchanger.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/SurfaceOctree.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/TARCOGArgs.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/TARCOGOutput.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/TarcogShading.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/WindTurbine.hh>` | 4 | ? | unknown |  |
| `<EnergyPlus/WindowManagerExteriorThermal.hh>` | 4 | ? | unknown |  |
| `<embedded/EmbeddedEpJSONSchema.hh>` | 4 | ? | unknown |  |
| `<AirflowNetwork/Properties.hpp>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesAirInletHumRatSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesAirInletTempSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesAirOutletHumRatSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesAirOutletTempSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesWaterInletTempSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterNumofTubesPerRowSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterflowSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterDesAirInletHumRatSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterDesAirInletTempSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterDesCoilLoadUsedForUASizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterDesCoilWaterVolFlowUsedForUASizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterflowSizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/WaterHeatingCoilUASizing.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/ConvectionConstants.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/DElightManagerF.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/DXFEarClipping.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/ExtendedHeatIndex.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Geometry/Vector2D.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/State.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/Vertical.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/BaseGroundTemperatureModel.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/FiniteDifferenceGroundTemperatureModel.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/GroundTemperatureModelManager.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/HVACDuct.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceKivaManager.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/HeatPumpWaterToWaterCOOLING.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/HeatPumpWaterToWaterHEATING.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/HybridEvapCoolingModel.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/MatrixDataManager.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/PCMThermalStorage.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Plant/EquipAndOperations.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/PlantComponent.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/PlantValves.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/PondGroundHeatExchanger.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/PythonHelpers.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/RootFinder.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/TARCOGMain.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/ThermalISO15099Calc.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/Timer.hh>` | 3 | ? | unknown |  |
| `<EnergyPlus/fenv_missing.h>` | 3 | ? | unknown |  |
| `<FMI/main.h>` | 3 | ? | unknown |  |
| `<ObjexxFCL/random.hh>` | 3 | ? | unknown |  |
| `<milo/dtoa.h>` | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/BaseSizerWithFanHeatInputs.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/Autosizing/BaseSizerWithScalableInputs.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDXCurveFitOperatingMode.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDXCurveFitSpeed.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/DataConversions.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/DataDElight.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/DataHVACControllers.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/FilledArray.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/FromChars.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/GeneratorDynamicsManager.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/Base.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/BoreholeArray.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/BoreholeSingle.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/Properties.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/ResponseFactors.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/Slinky.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/NonZoneEquipmentManager.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/Plant/Branch.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/Plant/Component.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/Plant/Subcomponents.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/PythonEngine.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/SizingAnalysisObjects.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/TARCOGDeflection.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/ThermalEN673Calc.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/WindowManagerExteriorOptical.hh>` | 2 | ? | unknown |  |
| `<EnergyPlus/api/EnergyPlusPgm.hh>` | 2 | ? | unknown |  |
| `<ObjexxFCL/Array3D.hh>` | 2 | ? | unknown |  |
| `<ObjexxFCL/Optional.hh>` | 2 | ? | unknown |  |
| `<Python.h>` | 2 | ? | unknown |  |
| `<WCETarcog.hpp>` | 2 | ? | unknown |  |
| `<windows.h>` | 2 | ? | unknown |  |
| `<../third_party/ssc/ssc/sscapi.h>` | 1 | ? | unknown |  |
| `<BCVTB/utilSocket.h>` | 1 | ? | unknown |  |
| `<BCVTB/utilXml.h>` | 1 | ? | unknown |  |
| `<DElightManagerC.h>` | 1 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDXAshrae205Performance.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/DataRootFinder.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/DataTimings.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/KusudaAchenbachGroundTemperatureModel.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/SiteBuildingSurfaceGroundTemperatures.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/SiteDeepGroundTemperatures.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/SiteFCFactorMethodGroundTemperatures.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/SiteShallowGroundTemperatures.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/XingGroundTemperatureModel.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/DataStorage.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/CallingOrder.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/Connection.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/Loop.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/LoopSide.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/ReportBranchData.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/ReportCompData.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/ReportLoopData.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/Platform.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/PsychCacheData.hh>` | 1 | ? | unknown |  |
| `<EnergyPlus/api/TypeDefs.h>` | 1 | ? | unknown |  |
| `<EnergyPlus/api/autosizing.h>` | 1 | ? | unknown |  |
| `<EnergyPlus/api/func.h>` | 1 | ? | unknown |  |
| `<EnergyPlus/api/runtime.h>` | 1 | ? | unknown |  |
| `<EnergyPlus/api/state.h>` | 1 | ? | unknown |  |
| `<ObjexxFCL/Array1.fwd.hh>` | 1 | ? | unknown |  |
| `<ObjexxFCL/Array1.hh>` | 1 | ? | unknown |  |
| `<ObjexxFCL/Array1D.fwd.hh>` | 1 | ? | unknown |  |
| `<ObjexxFCL/Array2.fwd.hh>` | 1 | ? | unknown |  |
| `<ObjexxFCL/Array2D.fwd.hh>` | 1 | ? | unknown |  |
| `<ObjexxFCL/Array3D.fwd.hh>` | 1 | ? | unknown |  |
| `<ObjexxFCL/Omit.hh>` | 1 | ? | unknown |  |
| `<Shlwapi.h>` | 1 | ? | unknown |  |
| `<WCECommon.hpp>` | 1 | ? | unknown |  |
| `<WCESingleLayerOptics.hpp>` | 1 | ? | unknown |  |
| `<Windows.h>` | 1 | ? | unknown |  |
| `<direct.h>` | 1 | ? | unknown |  |
| `<experimental/filesystem>` | 1 | ? | unknown |  |
| `<libgroundplot/GroundPlot.hpp>` | 1 | ? | unknown |  |
| `<libkiva/Errors.hpp>` | 1 | ? | unknown |  |
| `<mach-o/dyld.h>` | 1 | ? | unknown |  |
| `<milo/itoa.h>` | 1 | ? | unknown |  |
| `<omp.h>` | 1 | ? | unknown |  |
| `<valijson/adapters/nlohmann_json_adapter.hpp>` | 1 | ? | unknown |  |
| `<valijson/schema.hpp>` | 1 | ? | unknown |  |
| `<valijson/schema_parser.hpp>` | 1 | ? | unknown |  |
| `<valijson/utils/nlohmann_json_utils.hpp>` | 1 | ? | unknown |  |
| `<valijson/validator.hpp>` | 1 | ? | unknown |  |
| `<sys/wait.h>` | 1 | std.subprocess | partial | `run` captures stdout only: exit status and stdin go through `external_call` (fork, execvp, waitpid), as the front door's original.mojo does. |
| `<unistd.h>` | 2 | std.os, std.ffi | good | `std.os` for files and the environment; the rest of libc through `external_call`. |
| `<sys/stat.h>` | 1 | std.os, std.ffi | good | `std.os` for files and the environment; the rest of libc through `external_call`. |
| `<sys/types.h>` | 1 | std.os, std.ffi | good | `std.os` for files and the environment; the rest of libc through `external_call`. |

## Risk guide

- **String offsets and slicing** (High): JS indexes strings in UTF-16 code units, Rust in UTF-8 bytes. Offsets that cross the boundary must be converted, or non-ASCII text gets wrong ranges silently.
- **Dynamic typing** (Medium): Values whose shape is checked at runtime need an explicit Rust enum or `serde_json::Value`.
- **Exceptions** (Low): Thrown errors become `Result`. Errors crossing the bridge must map back to the same JS error shape.
- **Class inheritance** (Medium): Class hierarchies become traits plus composition; `instanceof` checks become enums.
- **Reflection and prototypes** (Medium): Proxy, Reflect, Symbol and prototype tricks need a redesign, not a translation.
- **Integer width and overflow** (Medium): Python ints never overflow; C, Go and Java ints wrap or are undefined on overflow. Pick i64, i128 or a bignum crate deliberately, and use wrapping_* where the source wraps.
- **Division and modulo** (Medium): Python `//` and `%` floor toward negative infinity; Rust `/` and `%` truncate: use `div_euclid`/`rem_euclid` or explicit floor math. C division by zero is undefined.
- **Hash iteration order** (High): Set and map iteration order comes from the source language's hash function. A port cannot reproduce it: sort before output, or make the order part of the contract.
- **Pointers and manual memory** (High): Pointer arithmetic and manual memory become slices, indices and owned types. Code that exposes pointers across the boundary needs `unsafe`, isolated and explained.
- **Concurrency** (Medium): Threads, goroutines and locks need a design in Rust (channels, Send/Sync), not a line-by-line translation; keep concurrency in the caller where possible.
- **Null references** (Medium): Any reference may be null in the source: decide per parameter whether it is `Option` and what null means, instead of mapping every value to `Option`.

## Whole app

Shape: **cli**.

| Entry point | Kind | Found from |
| --- | --- | --- |
| `idd/embedded/generate_embeddable_epJSON_schema.cpp` | cli | `int main(` at idd/embedded/generate_embeddable_epJSON_schema.cpp:102 |
| `src/ConvertInputFormat/main.cpp` | cli | `int main(` at src/ConvertInputFormat/main.cpp:451 |
| `src/EnergyPlus/main.cc` | cli | `int main(` at src/EnergyPlus/main.cc:54 |
| `tst/EnergyPlus/unit/main.cc` | cli | `int main(` at tst/EnergyPlus/unit/main.cc:62 |

### Every dependency

| Dependency | Declared | Used by | Mojo | Fit | Note |
| --- | --- | --- | --- | --- | --- |
| `<EnergyPlus/Data/EnergyPlusData.hh>` | no | 455 | ? | unknown |  |
| `<EnergyPlus/DataEnvironment.hh>` | no | 277 | ? | unknown |  |
| `<EnergyPlus/UtilityRoutines.hh>` | no | 248 | ? | unknown |  |
| `<gtest/gtest.h>` | no | 243 | ? | unknown |  |
| `<EnergyPlus/ScheduleManager.hh>` | no | 234 | ? | unknown |  |
| `<EnergyPlus/DataHVACGlobals.hh>` | no | 220 | ? | unknown |  |
| `<EnergyPlus/DataLoopNode.hh>` | no | 211 | ? | unknown |  |
| `<EnergyPlus/DataHeatBalance.hh>` | no | 208 | ? | unknown |  |
| `<EnergyPlus/Psychrometrics.hh>` | no | 200 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/InputProcessor.hh>` | no | 199 | ? | unknown |  |
| `<EnergyPlus/OutputProcessor.hh>` | no | 180 | ? | unknown |  |
| `<EnergyPlus/DataSizing.hh>` | no | 177 | ? | unknown |  |
| `<EnergyPlus/General.hh>` | no | 171 | ? | unknown |  |
| `<EnergyPlus/DataIPShortCuts.hh>` | no | 131 | ? | unknown |  |
| `<EnergyPlus/DataZoneEquipment.hh>` | no | 129 | ? | unknown |  |
| `<ObjexxFCL/Array.functions.hh>` | no | 128 | ? | unknown |  |
| `<EnergyPlus/Plant/DataPlant.hh>` | no | 127 | ? | unknown |  |
| `<EnergyPlus/NodeInputManager.hh>` | no | 126 | ? | unknown |  |
| `<EnergyPlus/PlantUtilities.hh>` | no | 119 | ? | unknown |  |
| `<EnergyPlus/OutputReportPredefined.hh>` | no | 115 | ? | unknown |  |
| `<EnergyPlus/FluidProperties.hh>` | no | 113 | ? | unknown |  |
| `<EnergyPlus/DataSurfaces.hh>` | no | 106 | ? | unknown |  |
| `<EnergyPlus/BranchNodeConnections.hh>` | no | 105 | ? | unknown |  |
| `<EnergyPlus/ZoneTempPredictorCorrector.hh>` | no | 103 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceManager.hh>` | no | 102 | ? | unknown |  |
| `<EnergyPlus/CurveManager.hh>` | no | 101 | ? | unknown |  |
| `<ObjexxFCL/Fmath.hh>` | no | 101 | ? | unknown |  |
| `<ObjexxFCL/Array1D.hh>` | no | 89 | ? | unknown |  |
| `<EnergyPlus/EMSManager.hh>` | no | 83 | ? | unknown |  |
| `<EnergyPlus/DataHeatBalFanSys.hh>` | no | 80 | ? | unknown |  |
| `<EnergyPlus/DataZoneEnergyDemands.hh>` | no | 80 | ? | unknown |  |
| `<EnergyPlus/IOFiles.hh>` | no | 78 | ? | unknown |  |
| `<EnergyPlus/GlobalNames.hh>` | no | 74 | ? | unknown |  |
| `<EnergyPlus/GeneralRoutines.hh>` | no | 73 | ? | unknown |  |
| `<EnergyPlus/DataGlobals.hh>` | no | 72 | ? | unknown |  |
| `<EnergyPlus/Construction.hh>` | no | 69 | ? | unknown |  |
| `<EnergyPlus/DataHeatBalSurface.hh>` | no | 66 | ? | unknown |  |
| `<EnergyPlus/Fans.hh>` | no | 65 | ? | unknown |  |
| `<EnergyPlus/SimulationManager.hh>` | no | 64 | ? | unknown |  |
| `<EnergyPlus/Material.hh>` | no | 63 | ? | unknown |  |
| `<EnergyPlus/DataAirSystems.hh>` | no | 54 | ? | unknown |  |
| `<EnergyPlus/OutAirNodeManager.hh>` | no | 54 | ? | unknown |  |
| `<EnergyPlus/SurfaceGeometry.hh>` | no | 53 | ? | unknown |  |
| `<EnergyPlus/DataGlobalConstants.hh>` | no | 52 | ? | unknown |  |
| `<EnergyPlus/Autosizing/Base.hh>` | no | 51 | ? | unknown |  |
| `<EnergyPlus/DataAirLoop.hh>` | no | 51 | ? | unknown |  |
| `<EnergyPlus/WeatherManager.hh>` | no | 51 | ? | unknown |  |
| `<EnergyPlus/DataContaminantBalance.hh>` | no | 48 | ? | unknown |  |
| `<EnergyPlus/EnergyPlus.hh>` | no | 48 | ? | unknown |  |
| `<EnergyPlus/DataErrorTracking.hh>` | no | 41 | ? | unknown |  |
| `<EnergyPlus/WaterCoils.hh>` | no | 41 | ? | unknown |  |
| `<EnergyPlus/MixedAir.hh>` | no | 40 | ? | unknown |  |
| `<EnergyPlus/DataDefineEquip.hh>` | no | 39 | ? | unknown |  |
| `<EnergyPlus/InternalHeatGains.hh>` | no | 39 | ? | unknown |  |
| `<EnergyPlus/DataBranchAirLoopPlant.hh>` | no | 38 | ? | unknown |  |
| `<EnergyPlus/FileSystem.hh>` | no | 37 | ? | unknown |  |
| `<EnergyPlus/HeatingCoils.hh>` | no | 37 | ? | unknown |  |
| `<EnergyPlus/DataSystemVariables.hh>` | no | 36 | ? | unknown |  |
| `<ObjexxFCL/string.functions.hh>` | no | 36 | ? | unknown |  |
| `<AirflowNetwork/Solver.hpp>` | no | 34 | ? | unknown |  |
| `<EnergyPlus/DXCoils.hh>` | no | 34 | ? | unknown |  |
| `<EnergyPlus/Data/BaseData.hh>` | no | 34 | ? | unknown |  |
| `<EnergyPlus/SizingManager.hh>` | no | 33 | ? | unknown |  |
| `<EnergyPlus/DataStringGlobals.hh>` | no | 32 | ? | unknown |  |
| `<EnergyPlus/ElectricPowerServiceManager.hh>` | no | 32 | ? | unknown |  |
| `<EnergyPlus/ZoneEquipmentManager.hh>` | no | 32 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceSurfaceManager.hh>` | no | 31 | ? | unknown |  |
| `<EnergyPlus/SimAirServingZones.hh>` | no | 31 | ? | unknown |  |
| `<EnergyPlus/BranchInputManager.hh>` | no | 28 | ? | unknown |  |
| `<EnergyPlus/OutputReportTabular.hh>` | no | 28 | ? | unknown |  |
| `<EnergyPlus/ZoneAirLoopEquipmentManager.hh>` | no | 28 | ? | unknown |  |
| `<EnergyPlus/DataPrecisionGlobals.hh>` | no | 27 | ? | unknown |  |
| `<EnergyPlus/DisplayRoutines.hh>` | no | 26 | ? | unknown |  |
| `<EnergyPlus/DataRoomAirModel.hh>` | no | 25 | ? | unknown |  |
| `<EnergyPlus/FaultsManager.hh>` | no | 25 | ? | unknown |  |
| `<EnergyPlus/ReportCoilSelection.hh>` | no | 25 | ? | unknown |  |
| `<EnergyPlus/DataWater.hh>` | no | 24 | ? | unknown |  |
| `<EnergyPlus/DataZoneControls.hh>` | no | 24 | ? | unknown |  |
| `<EnergyPlus/DaylightingManager.hh>` | no | 24 | ? | unknown |  |
| `<EnergyPlus/Plant/PlantLocation.hh>` | no | 24 | ? | unknown |  |
| `<EnergyPlus/SolarShading.hh>` | no | 23 | ? | unknown |  |
| `<EnergyPlus/VariableSpeedCoils.hh>` | no | 23 | ? | unknown |  |
| `<EnergyPlus/WaterManager.hh>` | no | 23 | ? | unknown |  |
| `<EnergyPlus/ZonePlenum.hh>` | no | 23 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingCapacitySizing.hh>` | no | 22 | ? | unknown |  |
| `<EnergyPlus/ConvectionCoefficients.hh>` | no | 22 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceInternalHeatGains.hh>` | no | 22 | ? | unknown |  |
| `<EnergyPlus/UnitarySystem.hh>` | no | 22 | ? | unknown |  |
| `<EnergyPlus/Plant/PlantManager.hh>` | no | 21 | ? | unknown |  |
| `<EnergyPlus/SingleDuct.hh>` | no | 21 | ? | unknown |  |
| `<EnergyPlus/SteamCoils.hh>` | no | 20 | ? | unknown |  |
| `<EnergyPlus/DataRuntimeLanguage.hh>` | no | 19 | ? | unknown |  |
| `<EnergyPlus/SetPointManager.hh>` | no | 19 | ? | unknown |  |
| `<EnergyPlus/DataViewFactorInformation.hh>` | no | 18 | ? | unknown |  |
| `<EnergyPlus/HVACVariableRefrigerantFlow.hh>` | no | 18 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingCapacitySizing.hh>` | no | 17 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDX.hh>` | no | 17 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceIntRadExchange.hh>` | no | 17 | ? | unknown |  |
| `<EnergyPlus/WindowManager.hh>` | no | 17 | ? | unknown |  |
| `<ObjexxFCL/Array2D.hh>` | no | 17 | ? | unknown |  |
| `<EnergyPlus/ConfiguredFunctions.hh>` | no | 16 | ? | unknown |  |
| `<EnergyPlus/HVACHXAssistedCoolingCoil.hh>` | no | 16 | ? | unknown |  |
| `<EnergyPlus/PoweredInductionUnits.hh>` | no | 16 | ? | unknown |  |
| `<EnergyPlus/WaterThermalTanks.hh>` | no | 16 | ? | unknown |  |
| `<EnergyPlus/SQLiteProcedures.hh>` | no | 15 | ? | unknown |  |
| `<ObjexxFCL/member.functions.hh>` | no | 15 | ? | unknown |  |
| `<EnergyPlus/DataBranchNodeConnections.hh>` | no | 14 | ? | unknown |  |
| `<EnergyPlus/PluginManager.hh>` | no | 14 | ? | unknown |  |
| `<EnergyPlus/ResultsFramework.hh>` | no | 14 | ? | unknown |  |
| `<EnergyPlus/SystemAvailabilityManager.hh>` | no | 14 | ? | unknown |  |
| `<EnergyPlus/ThermalComfort.hh>` | no | 14 | ? | unknown |  |
| `<EnergyPlus/Autosizing/All_Simple_Sizing.hh>` | no | 13 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingAirFlowSizing.hh>` | no | 13 | ? | unknown |  |
| `<EnergyPlus/DataConvergParams.hh>` | no | 13 | ? | unknown |  |
| `<EnergyPlus/Formatters.hh>` | no | 13 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceAirManager.hh>` | no | 13 | ? | unknown |  |
| `<EnergyPlus/MixerComponent.hh>` | no | 13 | ? | unknown |  |
| `<EnergyPlus/RefrigeratedCase.hh>` | no | 13 | ? | unknown |  |
| `<EnergyPlus/TARCOGParams.hh>` | no | 13 | ? | unknown |  |
| `<nlohmann/json.hpp>` | no | 13 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingAirFlowSizing.hh>` | no | 12 | ? | unknown |  |
| `<EnergyPlus/Autosizing/SystemAirFlowSizing.hh>` | no | 12 | ? | unknown |  |
| `<EnergyPlus/DataReportingFlags.hh>` | no | 12 | ? | unknown |  |
| `<EnergyPlus/FanCoilUnits.hh>` | no | 12 | ? | unknown |  |
| `<EnergyPlus/HVACControllers.hh>` | no | 12 | ? | unknown |  |
| `<EnergyPlus/HeatRecovery.hh>` | no | 12 | ? | unknown |  |
| `<EnergyPlus/SplitterComponent.hh>` | no | 12 | ? | unknown |  |
| `<EnergyPlus/DataOutputs.hh>` | no | 11 | ? | unknown |  |
| `<EnergyPlus/EvaporativeCoolers.hh>` | no | 11 | ? | unknown |  |
| `<EnergyPlus/HVACStandAloneERV.hh>` | no | 11 | ? | unknown |  |
| `<EnergyPlus/PurchasedAirManager.hh>` | no | 11 | ? | unknown |  |
| `<EnergyPlus/Vectors.hh>` | no | 11 | ? | unknown |  |
| `<EnergyPlus/WindowAC.hh>` | no | 11 | ? | unknown |  |
| `<EnergyPlus/DataMoistureBalance.hh>` | no | 10 | ? | unknown |  |
| `<EnergyPlus/DaylightingDevices.hh>` | no | 10 | ? | unknown |  |
| `<EnergyPlus/PhotovoltaicThermalCollectors.hh>` | no | 10 | ? | unknown |  |
| `<EnergyPlus/TARCOGGassesParams.hh>` | no | 10 | ? | unknown |  |
| `<EnergyPlus/UnitVentilator.hh>` | no | 10 | ? | unknown |  |
| `<AirflowNetwork/Elements.hpp>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/DataPhotovoltaics.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/DesiccantDehumidifiers.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/HVACDXHeatPumpSystem.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/HybridModel.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/OutdoorAirUnit.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/PlantChillers.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/SystemReports.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/TranspiredCollector.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/UserDefinedComponents.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/WaterToAirHeatPumpSimple.hh>` | no | 9 | ? | unknown |  |
| `<EnergyPlus/EPVector.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/ExteriorEnergyUse.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/HVACManager.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/HVACSystemRootFindingAlgorithm.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/Humidifiers.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/HybridUnitaryAirConditioners.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/Photovoltaics.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/TARCOGCommon.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/UnitHeater.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/VentilatedSlab.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/WindowComplexManager.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/WindowEquivalentLayer.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/ZoneDehumidifier.hh>` | no | 8 | ? | unknown |  |
| `<EnergyPlus/BaseboardElectric.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/ChillerElectricEIR.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/ChillerReformulatedEIR.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/CondenserLoopTowers.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/CostEstimateManager.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/DataDaylighting.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/DataSurfaceLists.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/DataWindowEquivalentLayer.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/DualDuct.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/DuctLoss.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/EconomicTariff.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/Geometry/Vector3D.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/HVACSingleDuctInduc.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/HWBaseboardRadiator.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/HeatBalFiniteDiffManager.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/MicroCHPElectricGenerator.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/PhaseChangeModeling/HysteresisModel.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/PlantCondLoopOperation.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/PollutionModule.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/RuntimeLanguageProcessor.hh>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/WaterUse.hh>` | no | 7 | ? | unknown |  |
| `<WCEMultiLayerOptics.hpp>` | no | 7 | ? | unknown |  |
| `<EnergyPlus/AirLoopHVACDOAS.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/BaseboardRadiator.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/Boilers.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/CommandLineInterface.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/ConstructionAssignmentSet.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/DataBSDFWindow.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/DataGenerators.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/DataMoistureBalanceEMPD.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/DisplacementVentMgr.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/ElectricBaseboardRadiator.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/FuelCellElectricGenerator.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/HVACCooledBeam.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/HVACInterfaceManager.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/HVACSizingSimulationManager.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/HighTempRadiantSystem.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/IceThermalStorage.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/LowTempRadiantSystem.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/MicroturbineElectricGenerator.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/MoistureBalanceEMPDManager.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/PlantPipingSystemsManager.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/Pumps.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/SolarCollectors.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/StandardRatings.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/SteamBaseboardRadiator.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/ZoneContaminantPredictorCorrector.hh>` | no | 6 | ? | unknown |  |
| `<ObjexxFCL/time.hh>` | no | 6 | ? | unknown |  |
| `<EnergyPlus/BoilerSteam.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/CTElectricGenerator.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/ChilledCeilingPanelSimple.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/ChillerAbsorption.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/ChillerIndirectAbsorption.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDXCurveFitPerformance.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/CoolTower.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/CrossVentMgr.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/DataDaylightingDevices.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/DataShadowingCombinations.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/DataVectorTypes.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/DemandManager.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/EarthTube.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/EcoRoofManager.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/EconomicLifeCycleCost.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/EvaporativeFluidCoolers.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/ExhaustAirSystemManager.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/FluidCoolers.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/Geometry/Plane.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/HVACFourPipeBeam.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/ICEngineElectricGenerator.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/IntegratedHeatPump.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/OutputReports.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/PipeHeatTransfer.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/PlantLoopHeatPumpEIR.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/ReturnAirPathManager.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/RoomAirModelAirflowNetwork.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/RoomAirModelManager.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/RoomAirModelUserTempPattern.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/StringUtilities.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/SwimmingPool.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/TARCOGGasses90.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/ThermalChimney.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/UFADManager.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/WaterToAirHeatPump.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/WindowManagerExteriorData.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/WindowModel.hh>` | no | 5 | ? | unknown |  |
| `<EnergyPlus/api/datatransfer.h>` | no | 5 | ? | unknown |  |
| `<fast_float/fast_float.h>` | no | 5 | ? | unknown |  |
| `<CLI/CLI11.hpp>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/AirTerminalUnit.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingSHRSizing.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingAirflowUASizing.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/Autosizing/WaterHeatingCapacitySizing.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/ChillerElectricASHRAE205.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/ChillerExhaustAbsorption.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/ChillerGasAbsorption.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/Data/CommonIncludes.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/DataHVACSystems.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/DataSurfaceColors.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/EnergyPlusLogger.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/ExternalInterface.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/Furnaces.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/GeneratorFuelSupply.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/HVACMultiSpeedHeatPump.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/HVACUnitaryBypassVAV.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceHAMTManager.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/HeatPumpWaterToWaterSimple.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/IndoorGreen.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/CsvParser.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/IdfParser.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/InputValidation.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/MundtSimMgr.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/OutputReportData.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/OutputReportTabularAnnual.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/OutsideEnergySources.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/PVWatts.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/PackagedThermalStorageCoil.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/PierceSurface.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/Pipes.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/Plant/Enums.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/PlantCentralGSHP.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/PlantComponentTemperatureSources.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/PlantHeatExchangerFluidToFluid.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/PlantLoadProfile.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/PlantPressureSystem.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/SZVAVModel.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/SolarReflectionManager.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/SurfaceGroundHeatExchanger.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/SurfaceOctree.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/TARCOGArgs.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/TARCOGOutput.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/TarcogShading.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/WindTurbine.hh>` | no | 4 | ? | unknown |  |
| `<EnergyPlus/WindowManagerExteriorThermal.hh>` | no | 4 | ? | unknown |  |
| `<embedded/EmbeddedEpJSONSchema.hh>` | no | 4 | ? | unknown |  |
| `<AirflowNetwork/Properties.hpp>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesAirInletHumRatSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesAirInletTempSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesAirOutletHumRatSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesAirOutletTempSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterDesWaterInletTempSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterNumofTubesPerRowSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/CoolingWaterflowSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterDesAirInletHumRatSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterDesAirInletTempSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterDesCoilLoadUsedForUASizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterDesCoilWaterVolFlowUsedForUASizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/HeatingWaterflowSizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/WaterHeatingCoilUASizing.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/ConvectionConstants.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/DElightManagerF.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/DXFEarClipping.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/ExtendedHeatIndex.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Geometry/Vector2D.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/State.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/Vertical.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/BaseGroundTemperatureModel.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/FiniteDifferenceGroundTemperatureModel.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/GroundTemperatureModelManager.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/HVACDuct.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/HeatBalanceKivaManager.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/HeatPumpWaterToWaterCOOLING.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/HeatPumpWaterToWaterHEATING.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/HybridEvapCoolingModel.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/MatrixDataManager.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/PCMThermalStorage.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Plant/EquipAndOperations.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/PlantComponent.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/PlantValves.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/PondGroundHeatExchanger.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/PythonHelpers.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/RootFinder.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/TARCOGMain.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/ThermalISO15099Calc.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Timer.hh>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/fenv_missing.h>` | no | 3 | ? | unknown |  |
| `<FMI/main.h>` | no | 3 | ? | unknown |  |
| `<ObjexxFCL/random.hh>` | no | 3 | ? | unknown |  |
| `<milo/dtoa.h>` | no | 3 | ? | unknown |  |
| `<EnergyPlus/Autosizing/BaseSizerWithFanHeatInputs.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/Autosizing/BaseSizerWithScalableInputs.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDXCurveFitOperatingMode.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDXCurveFitSpeed.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/DataConversions.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/DataDElight.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/DataHVACControllers.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/FilledArray.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/FromChars.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/GeneratorDynamicsManager.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/Base.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/BoreholeArray.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/BoreholeSingle.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/Properties.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/ResponseFactors.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/GroundHeatExchangers/Slinky.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/NonZoneEquipmentManager.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/Plant/Branch.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/Plant/Component.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/Plant/Subcomponents.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/PythonEngine.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/SizingAnalysisObjects.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/TARCOGDeflection.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/ThermalEN673Calc.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/WindowManagerExteriorOptical.hh>` | no | 2 | ? | unknown |  |
| `<EnergyPlus/api/EnergyPlusPgm.hh>` | no | 2 | ? | unknown |  |
| `<ObjexxFCL/Array3D.hh>` | no | 2 | ? | unknown |  |
| `<ObjexxFCL/Optional.hh>` | no | 2 | ? | unknown |  |
| `<Python.h>` | no | 2 | ? | unknown |  |
| `<WCETarcog.hpp>` | no | 2 | ? | unknown |  |
| `<windows.h>` | no | 2 | ? | unknown |  |
| `<../third_party/ssc/ssc/sscapi.h>` | no | 1 | ? | unknown |  |
| `<BCVTB/utilSocket.h>` | no | 1 | ? | unknown |  |
| `<BCVTB/utilXml.h>` | no | 1 | ? | unknown |  |
| `<DElightManagerC.h>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Coils/CoilCoolingDXAshrae205Performance.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/DataRootFinder.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/DataTimings.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/KusudaAchenbachGroundTemperatureModel.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/SiteBuildingSurfaceGroundTemperatures.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/SiteDeepGroundTemperatures.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/SiteFCFactorMethodGroundTemperatures.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/SiteShallowGroundTemperatures.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/GroundTemperatureModeling/XingGroundTemperatureModel.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/InputProcessing/DataStorage.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/CallingOrder.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/Connection.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/Loop.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/LoopSide.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/ReportBranchData.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/ReportCompData.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Plant/ReportLoopData.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/Platform.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/PsychCacheData.hh>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/api/TypeDefs.h>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/api/autosizing.h>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/api/func.h>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/api/runtime.h>` | no | 1 | ? | unknown |  |
| `<EnergyPlus/api/state.h>` | no | 1 | ? | unknown |  |
| `<ObjexxFCL/Array1.fwd.hh>` | no | 1 | ? | unknown |  |
| `<ObjexxFCL/Array1.hh>` | no | 1 | ? | unknown |  |
| `<ObjexxFCL/Array1D.fwd.hh>` | no | 1 | ? | unknown |  |
| `<ObjexxFCL/Array2.fwd.hh>` | no | 1 | ? | unknown |  |
| `<ObjexxFCL/Array2D.fwd.hh>` | no | 1 | ? | unknown |  |
| `<ObjexxFCL/Array3D.fwd.hh>` | no | 1 | ? | unknown |  |
| `<ObjexxFCL/Omit.hh>` | no | 1 | ? | unknown |  |
| `<Shlwapi.h>` | no | 1 | ? | unknown |  |
| `<WCECommon.hpp>` | no | 1 | ? | unknown |  |
| `<WCESingleLayerOptics.hpp>` | no | 1 | ? | unknown |  |
| `<Windows.h>` | no | 1 | ? | unknown |  |
| `<direct.h>` | no | 1 | ? | unknown |  |
| `<experimental/filesystem>` | no | 1 | ? | unknown |  |
| `<libgroundplot/GroundPlot.hpp>` | no | 1 | ? | unknown |  |
| `<libkiva/Errors.hpp>` | no | 1 | ? | unknown |  |
| `<mach-o/dyld.h>` | no | 1 | ? | unknown |  |
| `<milo/itoa.h>` | no | 1 | ? | unknown |  |
| `<omp.h>` | no | 1 | ? | unknown |  |
| `<valijson/adapters/nlohmann_json_adapter.hpp>` | no | 1 | ? | unknown |  |
| `<valijson/schema.hpp>` | no | 1 | ? | unknown |  |
| `<valijson/schema_parser.hpp>` | no | 1 | ? | unknown |  |
| `<valijson/utils/nlohmann_json_utils.hpp>` | no | 1 | ? | unknown |  |
| `<valijson/validator.hpp>` | no | 1 | ? | unknown |  |
| `<sys/wait.h>` | no | 1 | std.subprocess | partial | `run` captures stdout only: exit status and stdin go through `external_call` (fork, execvp, waitpid), as the front door's original.mojo does. |
| `<unistd.h>` | no | 2 | std.os, std.ffi | good | `std.os` for files and the environment; the rest of libc through `external_call`. |
| `<sys/stat.h>` | no | 1 | std.os, std.ffi | good | `std.os` for files and the environment; the rest of libc through `external_call`. |
| `<sys/types.h>` | no | 1 | std.os, std.ffi | good | `std.os` for files and the environment; the rest of libc through `external_call`. |

### Pieces, in port order

- wave 0: `bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Frameworks/Python.framework/Versions/2.7/include/python2.7/` (875 lines)
- wave 0: `bin/EP-Launch-Lite/EP-Launch-Lite.app/Contents/Resources/include/python2.7/` (875 lines)
- wave 0: `idd/embedded/` (184 lines)
- wave 0: `mojo/oracles/psychrometrics/facade/` (231 lines)
- wave 0: `mojo/oracles/psychrometrics/oracle/` (196 lines)
- wave 0: `src/EnergyPlus/AirLoopHVACDOAS.cc` (922 lines)
- wave 0: `src/EnergyPlus/AirTerminalUnit.hh` (111 lines)
- wave 0: `src/EnergyPlus/AirflowNetwork/src/Properties.cpp` (165 lines)
- wave 0: `src/EnergyPlus/AirflowNetwork/src/Solver.cpp` (13570 lines)
- wave 0: `src/EnergyPlus/Autosizing/` (6867 lines)
- wave 0: `src/EnergyPlus/BaseboardElectric.cc` (437 lines)
- wave 0: `src/EnergyPlus/BaseboardRadiator.cc` (959 lines)
- wave 0: `src/EnergyPlus/BoilerSteam.cc` (772 lines)
- wave 0: `src/EnergyPlus/Boilers.cc` (950 lines)
- wave 0: `src/EnergyPlus/BranchInputManager.cc` (2612 lines)
- wave 0: `src/EnergyPlus/BranchNodeConnections.cc` (2376 lines)
- wave 0: `src/EnergyPlus/CTElectricGenerator.cc` (734 lines)
- wave 0: `src/EnergyPlus/ChilledCeilingPanelSimple.cc` (1445 lines)
- wave 0: `src/EnergyPlus/ChillerAbsorption.cc` (1627 lines)
- wave 0: `src/EnergyPlus/ChillerElectricASHRAE205.cc` (1492 lines)
- wave 0: `src/EnergyPlus/ChillerElectricEIR.cc` (2420 lines)
- wave 0: `src/EnergyPlus/ChillerExhaustAbsorption.cc` (1907 lines)
- wave 0: `src/EnergyPlus/ChillerGasAbsorption.cc` (1856 lines)
- wave 0: `src/EnergyPlus/ChillerIndirectAbsorption.cc` (1945 lines)
- wave 0: `src/EnergyPlus/ChillerReformulatedEIR.cc` (2572 lines)
- wave 0: `src/EnergyPlus/Coils/` (3416 lines)
- wave 0: `src/EnergyPlus/CommandLineInterface.cc` (864 lines)
- wave 0: `src/EnergyPlus/CondenserLoopTowers.cc` (5900 lines)
- wave 0: `src/EnergyPlus/ConfiguredFunctions.hh` (55 lines)
- wave 0: `src/EnergyPlus/ConfiguredFunctions.in.cc` (58 lines)
- wave 0: `src/EnergyPlus/Construction.cc` (1791 lines)
- wave 0: `src/EnergyPlus/ConstructionAssignmentSet.cc` (454 lines)
- wave 0: `src/EnergyPlus/ConvectionCoefficients.cc` (5715 lines)
- wave 0: `src/EnergyPlus/ConvectionConstants.hh` (557 lines)
- wave 0: `src/EnergyPlus/CoolTower.cc` (613 lines)
- wave 0: `src/EnergyPlus/CostEstimateManager.cc` (936 lines)
- wave 0: `src/EnergyPlus/CrossVentMgr.cc` (797 lines)
- wave 0: `src/EnergyPlus/CurveManager.cc` (3252 lines)
- wave 0: `src/EnergyPlus/DElightManagerF.cc` (775 lines)
- wave 0: `src/EnergyPlus/DXCoils.cc` (16670 lines)
- wave 0: `src/EnergyPlus/DXFEarClipping.cc` (551 lines)
- wave 0: `src/EnergyPlus/Data/` (1463 lines)
- wave 0: `src/EnergyPlus/DataAirLoop.hh` (239 lines)
- wave 0: `src/EnergyPlus/DataAirSystems.cc` (85 lines)
- wave 0: `src/EnergyPlus/DataBSDFWindow.hh` (348 lines)
- wave 0: `src/EnergyPlus/DataBranchAirLoopPlant.hh` (113 lines)
- wave 0: `src/EnergyPlus/DataBranchNodeConnections.hh` (127 lines)
- wave 0: `src/EnergyPlus/DataComplexFenestration.hh` (59 lines)
- wave 0: `src/EnergyPlus/DataContaminantBalance.hh` (256 lines)
- wave 0: `src/EnergyPlus/DataConvergParams.hh` (173 lines)
- wave 0: `src/EnergyPlus/DataConversions.hh` (68 lines)
- wave 0: `src/EnergyPlus/DataDElight.hh` (64 lines)
- wave 0: `src/EnergyPlus/DataDaylighting.hh` (261 lines)
- wave 0: `src/EnergyPlus/DataDaylightingDevices.hh` (137 lines)
- wave 0: `src/EnergyPlus/DataDefineEquip.hh` (148 lines)
- wave 0: `src/EnergyPlus/DataEnvironment.cc` (230 lines)
- wave 0: `src/EnergyPlus/DataErrorTracking.hh` (131 lines)
- wave 0: `src/EnergyPlus/DataGenerators.hh` (289 lines)
- wave 0: `src/EnergyPlus/DataGlobalConstants.hh` (598 lines)
- wave 0: `src/EnergyPlus/DataGlobals.hh` (184 lines)
- wave 0: `src/EnergyPlus/DataHVACControllers.hh` (120 lines)
- wave 0: `src/EnergyPlus/DataHVACGlobals.cc` (389 lines)
- wave 0: `src/EnergyPlus/DataHVACSystems.hh` (87 lines)
- wave 0: `src/EnergyPlus/DataHeatBalFanSys.hh` (187 lines)
- wave 0: `src/EnergyPlus/DataHeatBalSurface.hh` (223 lines)
- wave 0: `src/EnergyPlus/DataHeatBalance.cc` (952 lines)
- wave 0: `src/EnergyPlus/DataIPShortCuts.hh` (76 lines)
- wave 0: `src/EnergyPlus/DataLoopNode.hh` (530 lines)
- wave 0: `src/EnergyPlus/DataMoistureBalance.hh` (85 lines)
- wave 0: `src/EnergyPlus/DataMoistureBalanceEMPD.hh` (81 lines)
- wave 0: `src/EnergyPlus/DataOutputs.cc` (188 lines)
- wave 0: `src/EnergyPlus/DataPhotovoltaics.hh` (328 lines)
- wave 0: `src/EnergyPlus/DataPrecisionGlobals.hh` (60 lines)
- wave 0: `src/EnergyPlus/DataReportingFlags.hh` (86 lines)
- wave 0: `src/EnergyPlus/DataRoomAirModel.hh` (710 lines)
- wave 0: `src/EnergyPlus/DataRootFinder.hh` (145 lines)
- wave 0: `src/EnergyPlus/DataRuntimeLanguage.cc` (184 lines)
- wave 0: `src/EnergyPlus/DataShadowingCombinations.hh` (87 lines)
- wave 0: `src/EnergyPlus/DataSizing.cc` (1371 lines)
- wave 0: `src/EnergyPlus/DataStringGlobals.hh` (137 lines)
- wave 0: `src/EnergyPlus/DataStringGlobals.in.cc` (66 lines)
- wave 0: `src/EnergyPlus/DataSurfaceColors.cc` (175 lines)
- wave 0: `src/EnergyPlus/DataSurfaceLists.cc` (318 lines)
- wave 0: `src/EnergyPlus/DataSurfaces.cc` (796 lines)
- wave 0: `src/EnergyPlus/DataSystemVariables.cc` (252 lines)
- wave 0: `src/EnergyPlus/DataTimings.hh` (86 lines)
- wave 0: `src/EnergyPlus/DataVectorTypes.hh` (527 lines)
- wave 0: `src/EnergyPlus/DataViewFactorInformation.hh` (114 lines)
- wave 0: `src/EnergyPlus/DataWater.hh` (303 lines)
- wave 0: `src/EnergyPlus/DataWindowEquivalentLayer.hh` (279 lines)
- wave 0: `src/EnergyPlus/DataZoneControls.hh` (296 lines)
- wave 0: `src/EnergyPlus/DataZoneEnergyDemands.cc` (383 lines)
- wave 0: `src/EnergyPlus/DataZoneEquipment.cc` (2258 lines)
- wave 0: `src/EnergyPlus/DaylightingDevices.cc` (1577 lines)
- wave 0: `src/EnergyPlus/DaylightingManager.cc` (8878 lines)
- wave 0: `src/EnergyPlus/DemandManager.cc` (1311 lines)
- wave 0: `src/EnergyPlus/DesiccantDehumidifiers.cc` (2783 lines)
- wave 0: `src/EnergyPlus/DisplacementVentMgr.cc` (958 lines)
- wave 0: `src/EnergyPlus/DisplayRoutines.cc` (169 lines)
- wave 0: `src/EnergyPlus/DualDuct.cc` (1909 lines)
- wave 0: `src/EnergyPlus/DuctLoss.cc` (996 lines)
- wave 0: `src/EnergyPlus/EMSManager.cc` (1996 lines)
- wave 0: `src/EnergyPlus/EPVector.hh` (306 lines)
- wave 0: `src/EnergyPlus/EarthTube.cc` (1066 lines)
- wave 0: `src/EnergyPlus/EcoRoofManager.cc` (1079 lines)
- wave 0: `src/EnergyPlus/EconomicLifeCycleCost.cc` (2385 lines)
- wave 0: `src/EnergyPlus/EconomicTariff.cc` (4491 lines)
- wave 0: `src/EnergyPlus/ElectricBaseboardRadiator.cc` (856 lines)
- wave 0: `src/EnergyPlus/ElectricPowerServiceManager.cc` (4503 lines)
- wave 0: `src/EnergyPlus/EnergyPlus.hh` (141 lines)
- wave 0: `src/EnergyPlus/EnergyPlusLogger.cc` (88 lines)
- wave 0: `src/EnergyPlus/EvaporativeCoolers.cc` (3955 lines)
- wave 0: `src/EnergyPlus/EvaporativeFluidCoolers.cc` (2637 lines)
- wave 0: `src/EnergyPlus/ExhaustAirSystemManager.cc` (671 lines)
- wave 0: `src/EnergyPlus/ExtendedHeatIndex.cc` (524 lines)
- wave 0: `src/EnergyPlus/ExteriorEnergyUse.cc` (422 lines)
- wave 0: `src/EnergyPlus/ExternalInterface.cc` (2053 lines)
- wave 0: `src/EnergyPlus/FanCoilUnits.cc` (4109 lines)
- wave 0: `src/EnergyPlus/Fans.cc` (2800 lines)
- wave 0: `src/EnergyPlus/FaultsManager.cc` (1873 lines)
- wave 0: `src/EnergyPlus/FileSystem.cc` (391 lines)
- wave 0: `src/EnergyPlus/FilledArray.hh` (82 lines)
- wave 0: `src/EnergyPlus/FluidCoolers.cc` (1857 lines)
- wave 0: `src/EnergyPlus/FluidProperties.cc` (6444 lines)
- wave 0: `src/EnergyPlus/Formatters.hh` (200 lines)
- wave 0: `src/EnergyPlus/FromChars.hh` (113 lines)
- wave 0: `src/EnergyPlus/FuelCellElectricGenerator.cc` (3025 lines)
- wave 0: `src/EnergyPlus/Furnaces.cc` (10287 lines)
- wave 0: `src/EnergyPlus/General.cc` (1383 lines)
- wave 0: `src/EnergyPlus/GeneralRoutines.cc` (1578 lines)
- wave 0: `src/EnergyPlus/GeneratorDynamicsManager.cc` (695 lines)
- wave 0: `src/EnergyPlus/GeneratorFuelSupply.cc` (613 lines)
- wave 0: `src/EnergyPlus/Geometry/` (538 lines)
- wave 0: `src/EnergyPlus/GlobalNames.cc` (231 lines)
- wave 0: `src/EnergyPlus/GroundHeatExchangers/` (3138 lines)
- wave 0: `src/EnergyPlus/GroundTemperatureModeling/` (2125 lines)
- wave 0: `src/EnergyPlus/HVACControllers.cc` (2413 lines)
- wave 0: `src/EnergyPlus/HVACCooledBeam.cc` (1100 lines)
- wave 0: `src/EnergyPlus/HVACDXHeatPumpSystem.cc` (1024 lines)
- wave 0: `src/EnergyPlus/HVACDuct.cc` (295 lines)
- wave 0: `src/EnergyPlus/HVACFourPipeBeam.cc` (1320 lines)
- wave 0: `src/EnergyPlus/HVACHXAssistedCoolingCoil.cc` (1572 lines)
- wave 0: `src/EnergyPlus/HVACInterfaceManager.cc` (1159 lines)
- wave 0: `src/EnergyPlus/HVACManager.cc` (2807 lines)
- wave 0: `src/EnergyPlus/HVACMultiSpeedHeatPump.cc` (4157 lines)
- wave 0: `src/EnergyPlus/HVACSingleDuctInduc.cc` (1145 lines)
- wave 0: `src/EnergyPlus/HVACSizingSimulationManager.cc` (319 lines)
- wave 0: `src/EnergyPlus/HVACStandAloneERV.cc` (1532 lines)
- wave 0: `src/EnergyPlus/HVACSystemRootFindingAlgorithm.hh` (80 lines)
- wave 0: `src/EnergyPlus/HVACUnitaryBypassVAV.cc` (3601 lines)
- wave 0: `src/EnergyPlus/HVACVariableRefrigerantFlow.cc` (13831 lines)
- wave 0: `src/EnergyPlus/HWBaseboardRadiator.cc` (1479 lines)
- wave 0: `src/EnergyPlus/HeatBalFiniteDiffManager.cc` (2462 lines)
- wave 0: `src/EnergyPlus/HeatBalanceAirManager.cc` (4434 lines)
- wave 0: `src/EnergyPlus/HeatBalanceHAMTManager.cc` (1490 lines)
- wave 0: `src/EnergyPlus/HeatBalanceIntRadExchange.cc` (2014 lines)
- wave 0: `src/EnergyPlus/HeatBalanceInternalHeatGains.cc` (191 lines)
- wave 0: `src/EnergyPlus/HeatBalanceKivaManager.cc` (1131 lines)
- wave 0: `src/EnergyPlus/HeatBalanceManager.cc` (5730 lines)
- wave 0: `src/EnergyPlus/HeatBalanceSurfaceManager.cc` (9546 lines)
- wave 0: `src/EnergyPlus/HeatPumpWaterToWaterCOOLING.cc` (747 lines)
- wave 0: `src/EnergyPlus/HeatPumpWaterToWaterHEATING.cc` (702 lines)
- wave 0: `src/EnergyPlus/HeatPumpWaterToWaterSimple.cc` (1701 lines)
- wave 0: `src/EnergyPlus/HeatRecovery.cc` (4628 lines)
- wave 0: `src/EnergyPlus/HeatingCoils.cc` (3038 lines)
- wave 0: `src/EnergyPlus/HighTempRadiantSystem.cc` (1106 lines)
- wave 0: `src/EnergyPlus/Humidifiers.cc` (1256 lines)
- wave 0: `src/EnergyPlus/HybridEvapCoolingModel.cc` (1806 lines)
- wave 0: `src/EnergyPlus/HybridModel.cc` (427 lines)
- wave 0: `src/EnergyPlus/HybridUnitaryAirConditioners.cc` (1246 lines)
- wave 0: `src/EnergyPlus/ICEngineElectricGenerator.cc` (753 lines)
- wave 0: `src/EnergyPlus/IceThermalStorage.cc` (1935 lines)
- wave 0: `src/EnergyPlus/IndoorGreen.cc` (521 lines)
- wave 0: `src/EnergyPlus/InputProcessing/` (3621 lines)
- wave 0: `src/EnergyPlus/IntegratedHeatPump.cc` (2096 lines)
- wave 0: `src/EnergyPlus/InternalHeatGains.cc` (10242 lines)
- wave 0: `src/EnergyPlus/LowTempRadiantSystem.cc` (5231 lines)
- wave 0: `src/EnergyPlus/Material.cc` (3165 lines)
- wave 0: `src/EnergyPlus/MatrixDataManager.cc` (229 lines)
- wave 0: `src/EnergyPlus/MicroCHPElectricGenerator.cc` (1281 lines)
- wave 0: `src/EnergyPlus/MicroturbineElectricGenerator.cc` (1766 lines)
- wave 0: `src/EnergyPlus/MixedAir.cc` (5232 lines)
- wave 0: `src/EnergyPlus/MixerComponent.cc` (604 lines)
- wave 0: `src/EnergyPlus/MoistureBalanceEMPDManager.cc` (687 lines)
- wave 0: `src/EnergyPlus/MundtSimMgr.cc` (693 lines)
- wave 0: `src/EnergyPlus/NodeInputManager.cc` (1154 lines)
- wave 0: `src/EnergyPlus/NonZoneEquipmentManager.cc` (115 lines)
- wave 0: `src/EnergyPlus/OutAirNodeManager.cc` (553 lines)
- wave 0: `src/EnergyPlus/OutdoorAirUnit.cc` (2087 lines)
- wave 0: `src/EnergyPlus/OutputProcessor.cc` (4273 lines)
- wave 0: `src/EnergyPlus/OutputReportData.cc` (91 lines)
- wave 0: `src/EnergyPlus/OutputReportPredefined.cc` (1947 lines)
- wave 0: `src/EnergyPlus/OutputReportTabular.cc` (18234 lines)
- wave 0: `src/EnergyPlus/OutputReportTabularAnnual.cc` (1454 lines)
- wave 0: `src/EnergyPlus/OutputReports.cc` (1601 lines)
- wave 0: `src/EnergyPlus/OutsideEnergySources.cc` (538 lines)
- wave 0: `src/EnergyPlus/PCMThermalStorage.cc` (548 lines)
- wave 0: `src/EnergyPlus/PVWatts.cc` (419 lines)
- wave 0: `src/EnergyPlus/PackagedThermalStorageCoil.cc` (3952 lines)
- wave 0: `src/EnergyPlus/PhaseChangeModeling/` (372 lines)
- wave 0: `src/EnergyPlus/PhotovoltaicThermalCollectors.cc` (1791 lines)
- wave 0: `src/EnergyPlus/Photovoltaics.cc` (2010 lines)
- wave 0: `src/EnergyPlus/PierceSurface.hh` (399 lines)
- wave 0: `src/EnergyPlus/PipeHeatTransfer.cc` (1614 lines)
- wave 0: `src/EnergyPlus/Pipes.cc` (235 lines)
- wave 0: `src/EnergyPlus/Plant/` (10286 lines)
- wave 0: `src/EnergyPlus/PlantCentralGSHP.cc` (2966 lines)
- wave 0: `src/EnergyPlus/PlantChillers.cc` (6948 lines)
- wave 0: `src/EnergyPlus/PlantComponent.hh` (88 lines)
- wave 0: `src/EnergyPlus/PlantComponentTemperatureSources.cc` (484 lines)
- wave 0: `src/EnergyPlus/PlantCondLoopOperation.cc` (3922 lines)
- wave 0: `src/EnergyPlus/PlantHeatExchangerFluidToFluid.cc` (1938 lines)
- wave 0: `src/EnergyPlus/PlantLoadProfile.cc` (519 lines)
- wave 0: `src/EnergyPlus/PlantLoopHeatPumpEIR.cc` (4466 lines)
- wave 0: `src/EnergyPlus/PlantPipingSystemsManager.cc` (5293 lines)
- wave 0: `src/EnergyPlus/PlantPressureSystem.cc` (813 lines)
- wave 0: `src/EnergyPlus/PlantUtilities.cc` (1826 lines)
- wave 0: `src/EnergyPlus/PlantValves.cc` (439 lines)
- wave 0: `src/EnergyPlus/Platform.hh` (69 lines)
- wave 0: `src/EnergyPlus/PluginManager.cc` (1264 lines)
- wave 0: `src/EnergyPlus/PollutionModule.cc` (693 lines)
- wave 0: `src/EnergyPlus/PondGroundHeatExchanger.cc` (762 lines)
- wave 0: `src/EnergyPlus/PoweredInductionUnits.cc` (2519 lines)
- wave 0: `src/EnergyPlus/PsychCacheData.hh` (187 lines)
- wave 0: `src/EnergyPlus/Psychrometrics.cc` (1304 lines)
- wave 0: `src/EnergyPlus/Pumps.cc` (2139 lines)
- wave 0: `src/EnergyPlus/PurchasedAirManager.cc` (3161 lines)
- wave 0: `src/EnergyPlus/PythonEngine.cc` (176 lines)
- wave 0: `src/EnergyPlus/PythonHelpers.cc` (273 lines)
- wave 0: `src/EnergyPlus/RefrigeratedCase.cc` (15156 lines)
- wave 0: `src/EnergyPlus/ReportCoilSelection.cc` (1894 lines)
- wave 0: `src/EnergyPlus/ResultsFramework.cc` (1042 lines)
- wave 0: `src/EnergyPlus/ReturnAirPathManager.cc` (235 lines)
- wave 0: `src/EnergyPlus/RoomAirModelAirflowNetwork.cc` (1033 lines)
- wave 0: `src/EnergyPlus/RoomAirModelManager.cc` (2700 lines)
- wave 0: `src/EnergyPlus/RoomAirModelUserTempPattern.cc` (671 lines)
- wave 0: `src/EnergyPlus/RootFinder.cc` (1758 lines)
- wave 0: `src/EnergyPlus/RuntimeLanguageProcessor.cc` (3632 lines)
- wave 0: `src/EnergyPlus/SQLiteProcedures.cc` (2472 lines)
- wave 0: `src/EnergyPlus/SZVAVModel.cc` (999 lines)
- wave 0: `src/EnergyPlus/ScheduleManager.cc` (3893 lines)
- wave 0: `src/EnergyPlus/SetPointManager.cc` (4062 lines)
- wave 0: `src/EnergyPlus/Shape.hh` (60 lines)
- wave 0: `src/EnergyPlus/SimAirServingZones.cc` (7104 lines)
- wave 0: `src/EnergyPlus/SimulationManager.cc` (2689 lines)
- wave 0: `src/EnergyPlus/SingleDuct.cc` (5462 lines)
- wave 0: `src/EnergyPlus/SizingAnalysisObjects.cc` (566 lines)
- wave 0: `src/EnergyPlus/SizingManager.cc` (4974 lines)
- wave 0: `src/EnergyPlus/SolarCollectors.cc` (1866 lines)
- wave 0: `src/EnergyPlus/SolarReflectionManager.cc` (1250 lines)
- wave 0: `src/EnergyPlus/SolarShading.cc` (11635 lines)
- wave 0: `src/EnergyPlus/SplitterComponent.cc` (551 lines)
- wave 0: `src/EnergyPlus/StandardRatings.cc` (6947 lines)
- wave 0: `src/EnergyPlus/SteamBaseboardRadiator.cc` (1468 lines)
- wave 0: `src/EnergyPlus/SteamCoils.cc` (1783 lines)
- wave 0: `src/EnergyPlus/StringUtilities.hh` (158 lines)
- wave 0: `src/EnergyPlus/SurfaceGeometry.cc` (14308 lines)
- wave 0: `src/EnergyPlus/SurfaceGroundHeatExchanger.cc` (1260 lines)
- wave 0: `src/EnergyPlus/SurfaceOctree.cc` (224 lines)
- wave 0: `src/EnergyPlus/SwimmingPool.cc` (1043 lines)
- wave 0: `src/EnergyPlus/SystemAvailabilityManager.cc` (4512 lines)
- wave 0: `src/EnergyPlus/SystemReports.cc` (4742 lines)
- wave 0: `src/EnergyPlus/TARCOGArgs.cc` (658 lines)
- wave 0: `src/EnergyPlus/TARCOGCommon.cc` (361 lines)
- wave 0: `src/EnergyPlus/TARCOGDeflection.cc` (242 lines)
- wave 0: `src/EnergyPlus/TARCOGGasses90.cc` (241 lines)
- wave 0: `src/EnergyPlus/TARCOGGassesParams.hh` (70 lines)
- wave 0: `src/EnergyPlus/TARCOGMain.cc` (1061 lines)
- wave 0: `src/EnergyPlus/TARCOGOutput.cc` (1192 lines)
- wave 0: `src/EnergyPlus/TARCOGParams.cc` (66 lines)
- wave 0: `src/EnergyPlus/TarcogShading.cc` (1111 lines)
- wave 0: `src/EnergyPlus/ThermalChimney.cc` (1003 lines)
- wave 0: `src/EnergyPlus/ThermalComfort.cc` (2867 lines)
- wave 0: `src/EnergyPlus/ThermalEN673Calc.cc` (522 lines)
- wave 0: `src/EnergyPlus/ThermalISO15099Calc.cc` (2832 lines)
- wave 0: `src/EnergyPlus/Timer.cc` (104 lines)
- wave 0: `src/EnergyPlus/TranspiredCollector.cc` (1798 lines)
- wave 0: `src/EnergyPlus/UFADManager.cc` (1454 lines)
- wave 0: `src/EnergyPlus/UnitHeater.cc` (1566 lines)
- wave 0: `src/EnergyPlus/UnitVentilator.cc` (3098 lines)
- wave 0: `src/EnergyPlus/UnitarySystem.cc` (17215 lines)
- wave 0: `src/EnergyPlus/UserDefinedComponents.cc` (2770 lines)
- wave 0: `src/EnergyPlus/UtilityRoutines.cc` (1544 lines)
- wave 0: `src/EnergyPlus/VariableSpeedCoils.cc` (7216 lines)
- wave 0: `src/EnergyPlus/Vectors.cc` (378 lines)
- wave 0: `src/EnergyPlus/VentilatedSlab.cc` (4016 lines)
- wave 0: `src/EnergyPlus/WaterCoils.cc` (5569 lines)
- wave 0: `src/EnergyPlus/WaterManager.cc` (1510 lines)
- wave 0: `src/EnergyPlus/WaterThermalTanks.cc` (11802 lines)
- wave 0: `src/EnergyPlus/WaterToAirHeatPump.cc` (2099 lines)
- wave 0: `src/EnergyPlus/WaterToAirHeatPumpSimple.cc` (3622 lines)
- wave 0: `src/EnergyPlus/WaterUse.cc` (1568 lines)
- wave 0: `src/EnergyPlus/WeatherManager.cc` (8017 lines)
- wave 0: `src/EnergyPlus/WindTurbine.cc` (1025 lines)
- wave 0: `src/EnergyPlus/WindowAC.cc` (1329 lines)
- wave 0: `src/EnergyPlus/WindowComplexManager.cc` (3216 lines)
- wave 0: `src/EnergyPlus/WindowEquivalentLayer.cc` (7114 lines)
- wave 0: `src/EnergyPlus/WindowManager.cc` (7292 lines)
- wave 0: `src/EnergyPlus/WindowManagerExteriorData.cc` (230 lines)
- wave 0: `src/EnergyPlus/WindowManagerExteriorThermal.cc` (856 lines)
- wave 0: `src/EnergyPlus/WindowModel.cc` (127 lines)
- wave 0: `src/EnergyPlus/WindowsGuiLauncher.cc` (88 lines)
- wave 0: `src/EnergyPlus/ZoneAirLoopEquipmentManager.cc` (781 lines)
- wave 0: `src/EnergyPlus/ZoneContaminantPredictorCorrector.cc` (2228 lines)
- wave 0: `src/EnergyPlus/ZoneDehumidifier.cc` (932 lines)
- wave 0: `src/EnergyPlus/ZoneEquipmentManager.cc` (6701 lines)
- wave 0: `src/EnergyPlus/ZonePlenum.cc` (1174 lines)
- wave 0: `src/EnergyPlus/ZoneTempPredictorCorrector.cc` (6400 lines)
- wave 0: `src/EnergyPlus/api/` (2679 lines)
- wave 0: `src/EnergyPlus/fenv_missing.h` (180 lines)
- wave 0: `src/EnergyPlus/main.cc` (59 lines)
- wave 0: `tst/EnergyPlus/unit/FilledArray.unit.cc` (138 lines)
- wave 0: `tst/EnergyPlus/unit/Formatters.unit.cc` (155 lines)
- wave 0: `tst/EnergyPlus/unit/Geometry/` (654 lines)
- wave 0: `tst/EnergyPlus/unit/PhaseChangeModeling/` (528 lines)
- wave 0: `tst/EnergyPlus/unit/TestHelpers/` (364 lines)
- wave 0: `tst/EnergyPlus/unit/main.cc` (81 lines)
- wave 1: `src/ConvertInputFormat/main.cpp` (525 lines)
- wave 1: `src/EnergyPlus/AirflowNetwork/include/AirflowNetwork/` (2260 lines)
- wave 1: `src/EnergyPlus/AirflowNetwork/src/Elements.cpp` (4182 lines)
- wave 1: `src/EnergyPlus/IOFiles.cc` (458 lines)
- wave 1: `src/EnergyPlus/WindowManagerExteriorOptical.cc` (585 lines)
- wave 1: `tst/EnergyPlus/unit/CustomMatchers.unit.cc` (82 lines)
- wave 1: `tst/EnergyPlus/unit/Fixtures/` (978 lines)
- wave 2: `tst/EnergyPlus/unit/AdvancedAFN.unit.cc` (149 lines)
- wave 2: `tst/EnergyPlus/unit/AirLoopHVACDOAS.unit.cc` (10655 lines)
- wave 2: `tst/EnergyPlus/unit/AirTerminalSingleDuct.unit.cc` (1686 lines)
- wave 2: `tst/EnergyPlus/unit/AirTerminalSingleDuctConstantVolumeNoReheat.unit.cc` (1144 lines)
- wave 2: `tst/EnergyPlus/unit/AirTerminalSingleDuctMixer.unit.cc` (7533 lines)
- wave 2: `tst/EnergyPlus/unit/AirTerminalSingleDuctPIUReheat.unit.cc` (1332 lines)
- wave 2: `tst/EnergyPlus/unit/AirflowNetworkComponents.unit.cc` (4301 lines)
- wave 2: `tst/EnergyPlus/unit/AirflowNetworkConditions.unit.cc` (6290 lines)
- wave 2: `tst/EnergyPlus/unit/AirflowNetworkHVAC.unit.cc` (20019 lines)
- wave 2: `tst/EnergyPlus/unit/Autosizing/` (11742 lines)
- wave 2: `tst/EnergyPlus/unit/BaseboardElectric.unit.cc` (92 lines)
- wave 2: `tst/EnergyPlus/unit/BaseboardRadiator.unit.cc` (596 lines)
- wave 2: `tst/EnergyPlus/unit/BoilerHotWater.unit.cc` (327 lines)
- wave 2: `tst/EnergyPlus/unit/BoilerSteam.unit.cc` (222 lines)
- wave 2: `tst/EnergyPlus/unit/BranchInputManager.unit.cc` (576 lines)
- wave 2: `tst/EnergyPlus/unit/BranchNodeConnections.unit.cc` (2117 lines)
- wave 2: `tst/EnergyPlus/unit/CTElectricGenerator.unit.cc` (132 lines)
- wave 2: `tst/EnergyPlus/unit/ChilledCeilingPanelSimple.unit.cc` (153 lines)
- wave 2: `tst/EnergyPlus/unit/ChillerAbsorption.unit.cc` (1830 lines)
- wave 2: `tst/EnergyPlus/unit/ChillerConstantCOP.unit.cc` (249 lines)
- wave 2: `tst/EnergyPlus/unit/ChillerElectric.unit.cc` (345 lines)
- wave 2: `tst/EnergyPlus/unit/ChillerElectricEIR.unit.cc` (895 lines)
- wave 2: `tst/EnergyPlus/unit/ChillerExhaustAbsorption.unit.cc` (1409 lines)
- wave 2: `tst/EnergyPlus/unit/ChillerGasAbsorption.unit.cc` (322 lines)
- wave 2: `tst/EnergyPlus/unit/ChillerIndirectAbsorption.unit.cc` (102 lines)
- wave 2: `tst/EnergyPlus/unit/ChillerReformulatedEIR.unit.cc` (434 lines)
- wave 2: `tst/EnergyPlus/unit/Coils/` (2557 lines)
- wave 2: `tst/EnergyPlus/unit/CommandLineInterface.unit.cc` (402 lines)
- wave 2: `tst/EnergyPlus/unit/CondenserLoopTowers.unit.cc` (4930 lines)
- wave 2: `tst/EnergyPlus/unit/Construction.unit.cc` (116 lines)
- wave 2: `tst/EnergyPlus/unit/ConstructionAssignmentSet.unit.cc` (3225 lines)
- wave 2: `tst/EnergyPlus/unit/ConstructionInternalSource.unit.cc` (124 lines)
- wave 2: `tst/EnergyPlus/unit/ConvectionCoefficients.unit.cc` (3622 lines)
- wave 2: `tst/EnergyPlus/unit/CoolTower.unit.cc` (101 lines)
- wave 2: `tst/EnergyPlus/unit/CrossVentMgr.unit.cc` (159 lines)
- wave 2: `tst/EnergyPlus/unit/CsvParser.unit.cc` (236 lines)
- wave 2: `tst/EnergyPlus/unit/CurveManager.unit.cc` (1832 lines)
- wave 2: `tst/EnergyPlus/unit/DElightManager.unit.cc` (342 lines)
- wave 2: `tst/EnergyPlus/unit/DOASEffectOnZoneSizing.unit.cc` (377 lines)
- wave 2: `tst/EnergyPlus/unit/DXCoils.unit.cc` (7860 lines)
- wave 2: `tst/EnergyPlus/unit/DataEnvironment.unit.cc` (73 lines)
- wave 2: `tst/EnergyPlus/unit/DataHeatBalance.unit.cc` (1219 lines)
- wave 2: `tst/EnergyPlus/unit/DataPlant.unit.cc` (304 lines)
- wave 2: `tst/EnergyPlus/unit/DataRuntimeLanguage.unit.cc` (76 lines)
- wave 2: `tst/EnergyPlus/unit/DataSizing.unit.cc` (498 lines)
- wave 2: `tst/EnergyPlus/unit/DataSurfaceColors.unit.cc` (80 lines)
- wave 2: `tst/EnergyPlus/unit/DataSurfaces.unit.cc` (550 lines)
- wave 2: `tst/EnergyPlus/unit/DataSystemVariables.unit.cc` (63 lines)
- wave 2: `tst/EnergyPlus/unit/DataZoneEquipment.unit.cc` (391 lines)
- wave 2: `tst/EnergyPlus/unit/Datasets.unit.cc` (256 lines)
- wave 2: `tst/EnergyPlus/unit/DaylightingDevices.unit.cc` (217 lines)
- wave 2: `tst/EnergyPlus/unit/DaylightingManager.unit.cc` (3720 lines)
- wave 2: `tst/EnergyPlus/unit/DemandResponse.unit.cc` (163 lines)
- wave 2: `tst/EnergyPlus/unit/DesiccantDehumidifiers.unit.cc` (6126 lines)
- wave 2: `tst/EnergyPlus/unit/DisplacementVentMgr.unit.cc` (266 lines)
- wave 2: `tst/EnergyPlus/unit/DualDuct.unit.cc` (563 lines)
- wave 2: `tst/EnergyPlus/unit/DuctLoss.unit.cc` (1641 lines)
- wave 2: `tst/EnergyPlus/unit/EMSManager.unit.cc` (3007 lines)
- wave 2: `tst/EnergyPlus/unit/EPVector.unit.cc` (150 lines)
- wave 2: `tst/EnergyPlus/unit/EarthTube.unit.cc` (188 lines)
- wave 2: `tst/EnergyPlus/unit/EcoRoofManager.unit.cc` (348 lines)
- wave 2: `tst/EnergyPlus/unit/EconomicLifeCycleCost.unit.cc` (614 lines)
- wave 2: `tst/EnergyPlus/unit/EconomicTariff.unit.cc` (1596 lines)
- wave 2: `tst/EnergyPlus/unit/ElectricBaseboardRadiator.unit.cc` (623 lines)
- wave 2: `tst/EnergyPlus/unit/ElectricPowerServiceManager.unit.cc` (1320 lines)
- wave 2: `tst/EnergyPlus/unit/EquipAndOperations.unit.cc` (566 lines)
- wave 2: `tst/EnergyPlus/unit/EvaporativeCoolers.unit.cc` (785 lines)
- wave 2: `tst/EnergyPlus/unit/EvaporativeFluidCoolers.unit.cc` (563 lines)
- wave 2: `tst/EnergyPlus/unit/ExhaustSystem.unit.cc` (790 lines)
- wave 2: `tst/EnergyPlus/unit/ExtendedHI.unit.cc` (561 lines)
- wave 2: `tst/EnergyPlus/unit/ExteriorEnergyUse.unit.cc` (75 lines)
- wave 2: `tst/EnergyPlus/unit/FanCoilUnits.unit.cc` (4248 lines)
- wave 2: `tst/EnergyPlus/unit/Fans.unit.cc` (432 lines)
- wave 2: `tst/EnergyPlus/unit/FaultsManager.unit.cc` (800 lines)
- wave 2: `tst/EnergyPlus/unit/FileSystem.unit.cc` (262 lines)
- wave 2: `tst/EnergyPlus/unit/FiniteDifferenceGroundTemperatureModel.unit.cc` (265 lines)
- wave 2: `tst/EnergyPlus/unit/FluidCoolers.unit.cc` (507 lines)
- wave 2: `tst/EnergyPlus/unit/FluidProperties.unit.cc` (153 lines)
- wave 2: `tst/EnergyPlus/unit/FuelCellElectricGenerator.unit.cc` (1856 lines)
- wave 2: `tst/EnergyPlus/unit/Furnaces.unit.cc` (1787 lines)
- wave 2: `tst/EnergyPlus/unit/General.unit.cc` (734 lines)
- wave 2: `tst/EnergyPlus/unit/GeneralRoutines.unit.cc` (149 lines)
- wave 2: `tst/EnergyPlus/unit/GroundHeatExchangers/` (4355 lines)
- wave 2: `tst/EnergyPlus/unit/HVACControllers.unit.cc` (1003 lines)
- wave 2: `tst/EnergyPlus/unit/HVACCooledBeam.unit.cc` (102 lines)
- wave 2: `tst/EnergyPlus/unit/HVACDXHeatPumpSystem.unit.cc` (139 lines)
- wave 2: `tst/EnergyPlus/unit/HVACDXSystem.unit.cc` (1128 lines)
- wave 2: `tst/EnergyPlus/unit/HVACFan.unit.cc` (1045 lines)
- wave 2: `tst/EnergyPlus/unit/HVACFourPipeBeam.unit.cc` (4313 lines)
- wave 2: `tst/EnergyPlus/unit/HVACHXAssistedCoolingCoil.unit.cc` (1056 lines)
- wave 2: `tst/EnergyPlus/unit/HVACInterfaceManager.unit.cc` (231 lines)
- wave 2: `tst/EnergyPlus/unit/HVACManager.unit.cc` (752 lines)
- wave 2: `tst/EnergyPlus/unit/HVACMultiSpeedHeatPump.unit.cc` (2009 lines)
- wave 2: `tst/EnergyPlus/unit/HVACSizingSimulationManager.unit.cc` (943 lines)
- wave 2: `tst/EnergyPlus/unit/HVACStandaloneERV.unit.cc` (234 lines)
- wave 2: `tst/EnergyPlus/unit/HVACUnitaryBypassVAV.unit.cc` (1606 lines)
- wave 2: `tst/EnergyPlus/unit/HVACVariableRefrigerantFlow.unit.cc` (26906 lines)
- wave 2: `tst/EnergyPlus/unit/HWBaseboardRadiator.unit.cc` (406 lines)
- wave 2: `tst/EnergyPlus/unit/HeatBalFiniteDiffManager.unit.cc` (1504 lines)
- wave 2: `tst/EnergyPlus/unit/HeatBalanceAirManager.unit.cc` (1046 lines)
- wave 2: `tst/EnergyPlus/unit/HeatBalanceIntRadExchange.unit.cc` (916 lines)
- wave 2: `tst/EnergyPlus/unit/HeatBalanceKivaManager.unit.cc` (927 lines)
- wave 2: `tst/EnergyPlus/unit/HeatBalanceManager.unit.cc` (3737 lines)
- wave 2: `tst/EnergyPlus/unit/HeatBalanceMovableInsulation.unit.cc` (344 lines)
- wave 2: `tst/EnergyPlus/unit/HeatBalanceSurfaceManager.unit.cc` (8936 lines)
- wave 2: `tst/EnergyPlus/unit/HeatPumpWaterToWaterSimple.unit.cc` (1366 lines)
- wave 2: `tst/EnergyPlus/unit/HeatRecovery.unit.cc` (3977 lines)
- wave 2: `tst/EnergyPlus/unit/HeatingCoils.unit.cc` (225 lines)
- wave 2: `tst/EnergyPlus/unit/HighTempRadiantSystem.unit.cc` (143 lines)
- wave 2: `tst/EnergyPlus/unit/Humidifiers.unit.cc` (271 lines)
- wave 2: `tst/EnergyPlus/unit/HybridModel.unit.cc` (635 lines)
- wave 2: `tst/EnergyPlus/unit/ICEngineElectricGenerator.unit.cc` (121 lines)
- wave 2: `tst/EnergyPlus/unit/ICSCollector.unit.cc` (198 lines)
- wave 2: `tst/EnergyPlus/unit/IceThermalStorage.unit.cc` (137 lines)
- wave 2: `tst/EnergyPlus/unit/IdfParser.unit.cc` (395 lines)
- wave 2: `tst/EnergyPlus/unit/IndoorGreen.unit.cc` (198 lines)
- wave 2: `tst/EnergyPlus/unit/InputProcessor.unit.cc` (4369 lines)
- wave 2: `tst/EnergyPlus/unit/IntegratedHeatPump.unit.cc` (1603 lines)
- wave 2: `tst/EnergyPlus/unit/InternalHeatGains.unit.cc` (5961 lines)
- wave 2: `tst/EnergyPlus/unit/KusudaAchenbachGroundTemperatureModel.unit.cc` (109 lines)
- wave 2: `tst/EnergyPlus/unit/LowTempRadiantSystem.unit.cc` (4241 lines)
- wave 2: `tst/EnergyPlus/unit/Material.unit.cc` (563 lines)
- wave 2: `tst/EnergyPlus/unit/MicroCHPElectricGenerator.unit.cc` (300 lines)
- wave 2: `tst/EnergyPlus/unit/MicroturbineElectricGenerator.unit.cc` (122 lines)
- wave 2: `tst/EnergyPlus/unit/MixedAir.unit.cc` (7465 lines)
- wave 2: `tst/EnergyPlus/unit/MixerComponent.unit.cc` (283 lines)
- wave 2: `tst/EnergyPlus/unit/MoistureBalanceEMPD.unit.cc` (497 lines)
- wave 2: `tst/EnergyPlus/unit/NodeInputManager.unit.cc` (117 lines)
- wave 2: `tst/EnergyPlus/unit/OASystemHWPreheatCoil.unit.cc` (1826 lines)
- wave 2: `tst/EnergyPlus/unit/OccupantDiversity.unit.cc` (2077 lines)
- wave 2: `tst/EnergyPlus/unit/OutAirNodeManager.unit.cc` (138 lines)
- wave 2: `tst/EnergyPlus/unit/OutdoorAirUnit.unit.cc` (897 lines)
- wave 2: `tst/EnergyPlus/unit/OutputFiles.unit.cc` (286 lines)
- wave 2: `tst/EnergyPlus/unit/OutputProcessor.unit.cc` (4938 lines)
- wave 2: `tst/EnergyPlus/unit/OutputReportData.unit.cc` (435 lines)
- wave 2: `tst/EnergyPlus/unit/OutputReportTabular.unit.cc` (11161 lines)
- wave 2: `tst/EnergyPlus/unit/OutputReportTabularAnnual.unit.cc` (666 lines)
- wave 2: `tst/EnergyPlus/unit/OutputReports.unit.cc` (159 lines)
- wave 2: `tst/EnergyPlus/unit/OutsideEnergySources.unit.cc` (195 lines)
- wave 2: `tst/EnergyPlus/unit/PCMThermalTank.unit.cc` (131 lines)
- wave 2: `tst/EnergyPlus/unit/PVWatts.unit.cc` (378 lines)
- wave 2: `tst/EnergyPlus/unit/PackagedTerminalHeatPump.unit.cc` (4644 lines)
- wave 2: `tst/EnergyPlus/unit/PhotovoltaicThermalCollectors.unit.cc` (448 lines)
- wave 2: `tst/EnergyPlus/unit/Photovoltaics.unit.cc` (223 lines)
- wave 2: `tst/EnergyPlus/unit/PierceSurface.unit.cc` (575 lines)
- wave 2: `tst/EnergyPlus/unit/Pipes.unit.cc` (121 lines)
- wave 2: `tst/EnergyPlus/unit/Plant/` (215 lines)
- wave 2: `tst/EnergyPlus/unit/PlantCentralGSHP.unit.cc` (700 lines)
- wave 2: `tst/EnergyPlus/unit/PlantChillers.unit.cc` (427 lines)
- wave 2: `tst/EnergyPlus/unit/PlantComponentTemperatureSources.unit.cc` (110 lines)
- wave 2: `tst/EnergyPlus/unit/PlantCondLoopOperation.unit.cc` (1295 lines)
- wave 2: `tst/EnergyPlus/unit/PlantHeatExchangerFluidToFluid.unit.cc` (2298 lines)
- wave 2: `tst/EnergyPlus/unit/PlantLoadProfile.unit.cc` (229 lines)
- wave 2: `tst/EnergyPlus/unit/PlantLoopHeatPumpEIR.unit.cc` (7333 lines)
- wave 2: `tst/EnergyPlus/unit/PlantManager.unit.cc` (648 lines)
- wave 2: `tst/EnergyPlus/unit/PlantPipingSystemsManager.unit.cc` (2068 lines)
- wave 2: `tst/EnergyPlus/unit/PlantUtilities.unit.cc` (418 lines)
- wave 2: `tst/EnergyPlus/unit/PluginManager.unit.cc` (97 lines)
- wave 2: `tst/EnergyPlus/unit/PollutionModule.unit.cc` (572 lines)
- wave 2: `tst/EnergyPlus/unit/PoweredInductionUnits.unit.cc` (2880 lines)
- wave 2: `tst/EnergyPlus/unit/Psychrometrics.unit.cc` (462 lines)
- wave 2: `tst/EnergyPlus/unit/Pumps.unit.cc` (847 lines)
- wave 2: `tst/EnergyPlus/unit/PurchasedAirManager.unit.cc` (1335 lines)
- wave 2: `tst/EnergyPlus/unit/RefrigeratedCase.unit.cc` (2735 lines)
- wave 2: `tst/EnergyPlus/unit/ReportCoilSelection.unit.cc` (1007 lines)
- wave 2: `tst/EnergyPlus/unit/ResultsFramework.unit.cc` (529 lines)
- wave 2: `tst/EnergyPlus/unit/RoomAirModelUserTempPattern.unit.cc` (62 lines)
- wave 2: `tst/EnergyPlus/unit/RoomAirflowNetwork.unit.cc` (757 lines)
- wave 2: `tst/EnergyPlus/unit/RootFinder.unit.cc` (141 lines)
- wave 2: `tst/EnergyPlus/unit/RunPeriod.unit.cc` (401 lines)
- wave 2: `tst/EnergyPlus/unit/RuntimeLanguageProcessor.unit.cc` (124 lines)
- wave 2: `tst/EnergyPlus/unit/SQLite.unit.cc` (1049 lines)
- wave 2: `tst/EnergyPlus/unit/SZVAVModel.unit.cc` (1247 lines)
- wave 2: `tst/EnergyPlus/unit/ScheduleManager.unit.cc` (3093 lines)
- wave 2: `tst/EnergyPlus/unit/SecondaryDXCoils.unit.cc` (241 lines)
- wave 2: `tst/EnergyPlus/unit/SetPointManager.unit.cc` (1685 lines)
- wave 2: `tst/EnergyPlus/unit/SimAirServingZones.unit.cc` (2193 lines)
- wave 2: `tst/EnergyPlus/unit/SimulationManager.unit.cc` (504 lines)
- wave 2: `tst/EnergyPlus/unit/SingleDuct.unit.cc` (3176 lines)
- wave 2: `tst/EnergyPlus/unit/SiteBuildingSurfaceGroundTemperatures.unit.cc` (81 lines)
- wave 2: `tst/EnergyPlus/unit/SiteDeepGroundTemperatures.unit.cc` (81 lines)
- wave 2: `tst/EnergyPlus/unit/SiteFCFactorMethodGroundTemperatures.unit.cc` (81 lines)
- wave 2: `tst/EnergyPlus/unit/SiteGroundDomain.unit.cc` (81 lines)
- wave 2: `tst/EnergyPlus/unit/SiteShallowGroundTemperatures.unit.cc` (81 lines)
- wave 2: `tst/EnergyPlus/unit/SizeWaterHeatingCoil.unit.cc` (1370 lines)
- wave 2: `tst/EnergyPlus/unit/SizingAnalysisObjects.unit.cc` (499 lines)
- wave 2: `tst/EnergyPlus/unit/SizingManager.unit.cc` (3951 lines)
- wave 2: `tst/EnergyPlus/unit/SolarCollectors.unit.cc` (69 lines)
- wave 2: `tst/EnergyPlus/unit/SolarShading.unit.cc` (7352 lines)
- wave 2: `tst/EnergyPlus/unit/Standard621SimplifiedProcedure.unit.cc` (3170 lines)
- wave 2: `tst/EnergyPlus/unit/StandardRatings.unit.cc` (11800 lines)
- wave 2: `tst/EnergyPlus/unit/StringUtilities.unit.cc` (88 lines)
- wave 2: `tst/EnergyPlus/unit/SurfaceGeometry.unit.cc` (15246 lines)
- wave 2: `tst/EnergyPlus/unit/SurfaceGroundHeatExchanger.unit.cc` (71 lines)
- wave 2: `tst/EnergyPlus/unit/SurfaceOctree.unit.cc` (408 lines)
- wave 2: `tst/EnergyPlus/unit/SwimmingPool.unit.cc` (536 lines)
- wave 2: `tst/EnergyPlus/unit/SystemAvailabilityManager.unit.cc` (829 lines)
- wave 2: `tst/EnergyPlus/unit/SystemReports.unit.cc` (334 lines)
- wave 2: `tst/EnergyPlus/unit/ThermalChimney.unit.cc` (1076 lines)
- wave 2: `tst/EnergyPlus/unit/ThermalComfort.unit.cc` (2022 lines)
- wave 2: `tst/EnergyPlus/unit/Timer.unit.cc` (126 lines)
- wave 2: `tst/EnergyPlus/unit/TranspiredCollector.unit.cc` (211 lines)
- wave 2: `tst/EnergyPlus/unit/UFADManager.unit.cc` (149 lines)
- wave 2: `tst/EnergyPlus/unit/UnitHeater.unit.cc` (2219 lines)
- wave 2: `tst/EnergyPlus/unit/UnitVentilator.unit.cc` (292 lines)
- wave 2: `tst/EnergyPlus/unit/UnitaryHybridAirConditioner.unit.cc` (1454 lines)
- wave 2: `tst/EnergyPlus/unit/UnitarySystem.unit.cc` (26440 lines)
- wave 2: `tst/EnergyPlus/unit/UtilityRoutines.unit.cc` (308 lines)
- wave 2: `tst/EnergyPlus/unit/VAVDefMinMaxFlow.unit.cc` (984 lines)
- wave 2: `tst/EnergyPlus/unit/VariableSpeedCoils.unit.cc` (7113 lines)
- wave 2: `tst/EnergyPlus/unit/Vector.unit.cc` (149 lines)
- wave 2: `tst/EnergyPlus/unit/Vectors.unit.cc` (111 lines)
- wave 2: `tst/EnergyPlus/unit/VentilatedSlab.unit.cc` (2153 lines)
- wave 2: `tst/EnergyPlus/unit/WaterCoils.unit.cc` (1496 lines)
- wave 2: `tst/EnergyPlus/unit/WaterManager.unit.cc` (326 lines)
- wave 2: `tst/EnergyPlus/unit/WaterThermalTanks.unit.cc` (6498 lines)
- wave 2: `tst/EnergyPlus/unit/WaterToAirHeatPump.unit.cc` (278 lines)
- wave 2: `tst/EnergyPlus/unit/WaterToAirHeatPumpSimple.unit.cc` (1518 lines)
- wave 2: `tst/EnergyPlus/unit/WaterUse.unit.cc` (1804 lines)
- wave 2: `tst/EnergyPlus/unit/WeatherManager.unit.cc` (2673 lines)
- wave 2: `tst/EnergyPlus/unit/WinCalcEngine.unit.cc` (268 lines)
- wave 2: `tst/EnergyPlus/unit/WindTurbine.unit.cc` (99 lines)
- wave 2: `tst/EnergyPlus/unit/WindowAC.unit.cc` (886 lines)
- wave 2: `tst/EnergyPlus/unit/WindowEquivalentLayer.unit.cc` (1794 lines)
- wave 2: `tst/EnergyPlus/unit/WindowLayerEffectiveMultipliers.unit.cc` (193 lines)
- wave 2: `tst/EnergyPlus/unit/WindowManager.unit.cc` (8280 lines)
- wave 2: `tst/EnergyPlus/unit/WindowManagerExteriorThermal.unit.cc` (682 lines)
- wave 2: `tst/EnergyPlus/unit/XingGroundTemperatureModel.unit.cc` (117 lines)
- wave 2: `tst/EnergyPlus/unit/ZoneContaminantPredictorCorrector.unit.cc` (778 lines)
- wave 2: `tst/EnergyPlus/unit/ZoneDehumidifier.unit.cc` (139 lines)
- wave 2: `tst/EnergyPlus/unit/ZoneEquipmentManager.unit.cc` (5715 lines)
- wave 2: `tst/EnergyPlus/unit/ZoneHVACEvaporativeCooler.unit.cc` (558 lines)
- wave 2: `tst/EnergyPlus/unit/ZonePlenum.unit.cc` (161 lines)
- wave 2: `tst/EnergyPlus/unit/ZoneTempPredictorCorrector.unit.cc` (2185 lines)
- wave 2: `tst/EnergyPlus/unit/api/` (773 lines)

### Decisions for the user

**D1** (shape): The app is a cli, entered through idd/embedded/generate_embeddable_epJSON_schema.cpp, src/ConvertInputFormat/main.cpp, src/EnergyPlus/main.cc, tst/EnergyPlus/unit/main.cc. Port every entry point, in that shape?

> Yes: a clap front door (`app front-door`) takes every command over first

**D2** (dependency <EnergyPlus/Data/EnergyPlusData.hh>): What replaces <EnergyPlus/Data/EnergyPlusData.hh> in Mojo (used by 455 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Data-EnergyPlusData.hh>.md before porting what uses it

**D3** (dependency <EnergyPlus/DataEnvironment.hh>): What replaces <EnergyPlus/DataEnvironment.hh> in Mojo (used by 277 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataEnvironment.hh>.md before porting what uses it

**D4** (dependency <EnergyPlus/UtilityRoutines.hh>): What replaces <EnergyPlus/UtilityRoutines.hh> in Mojo (used by 248 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-UtilityRoutines.hh>.md before porting what uses it

**D5** (dependency <gtest/gtest.h>): What replaces <gtest/gtest.h> in Mojo (used by 243 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<gtest-gtest.h>.md before porting what uses it

**D6** (dependency <EnergyPlus/ScheduleManager.hh>): What replaces <EnergyPlus/ScheduleManager.hh> in Mojo (used by 234 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ScheduleManager.hh>.md before porting what uses it

**D7** (dependency <EnergyPlus/DataHVACGlobals.hh>): What replaces <EnergyPlus/DataHVACGlobals.hh> in Mojo (used by 220 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataHVACGlobals.hh>.md before porting what uses it

**D8** (dependency <EnergyPlus/DataLoopNode.hh>): What replaces <EnergyPlus/DataLoopNode.hh> in Mojo (used by 211 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataLoopNode.hh>.md before porting what uses it

**D9** (dependency <EnergyPlus/DataHeatBalance.hh>): What replaces <EnergyPlus/DataHeatBalance.hh> in Mojo (used by 208 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataHeatBalance.hh>.md before porting what uses it

**D10** (dependency <EnergyPlus/Psychrometrics.hh>): What replaces <EnergyPlus/Psychrometrics.hh> in Mojo (used by 200 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Psychrometrics.hh>.md before porting what uses it

**D11** (dependency <EnergyPlus/InputProcessing/InputProcessor.hh>): What replaces <EnergyPlus/InputProcessing/InputProcessor.hh> in Mojo (used by 199 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-InputProcessing-InputProcessor.hh>.md before porting what uses it

**D12** (dependency <EnergyPlus/OutputProcessor.hh>): What replaces <EnergyPlus/OutputProcessor.hh> in Mojo (used by 180 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutputProcessor.hh>.md before porting what uses it

**D13** (dependency <EnergyPlus/DataSizing.hh>): What replaces <EnergyPlus/DataSizing.hh> in Mojo (used by 177 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataSizing.hh>.md before porting what uses it

**D14** (dependency <EnergyPlus/General.hh>): What replaces <EnergyPlus/General.hh> in Mojo (used by 171 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-General.hh>.md before porting what uses it

**D15** (dependency <EnergyPlus/DataIPShortCuts.hh>): What replaces <EnergyPlus/DataIPShortCuts.hh> in Mojo (used by 131 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataIPShortCuts.hh>.md before porting what uses it

**D16** (dependency <EnergyPlus/DataZoneEquipment.hh>): What replaces <EnergyPlus/DataZoneEquipment.hh> in Mojo (used by 129 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataZoneEquipment.hh>.md before porting what uses it

**D17** (dependency <ObjexxFCL/Array.functions.hh>): What replaces <ObjexxFCL/Array.functions.hh> in Mojo (used by 128 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array.functions.hh>.md before porting what uses it

**D18** (dependency <EnergyPlus/Plant/DataPlant.hh>): What replaces <EnergyPlus/Plant/DataPlant.hh> in Mojo (used by 127 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-DataPlant.hh>.md before porting what uses it

**D19** (dependency <EnergyPlus/NodeInputManager.hh>): What replaces <EnergyPlus/NodeInputManager.hh> in Mojo (used by 126 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-NodeInputManager.hh>.md before porting what uses it

**D20** (dependency <EnergyPlus/PlantUtilities.hh>): What replaces <EnergyPlus/PlantUtilities.hh> in Mojo (used by 119 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantUtilities.hh>.md before porting what uses it

**D21** (dependency <EnergyPlus/OutputReportPredefined.hh>): What replaces <EnergyPlus/OutputReportPredefined.hh> in Mojo (used by 115 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutputReportPredefined.hh>.md before porting what uses it

**D22** (dependency <EnergyPlus/FluidProperties.hh>): What replaces <EnergyPlus/FluidProperties.hh> in Mojo (used by 113 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-FluidProperties.hh>.md before porting what uses it

**D23** (dependency <EnergyPlus/DataSurfaces.hh>): What replaces <EnergyPlus/DataSurfaces.hh> in Mojo (used by 106 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataSurfaces.hh>.md before porting what uses it

**D24** (dependency <EnergyPlus/BranchNodeConnections.hh>): What replaces <EnergyPlus/BranchNodeConnections.hh> in Mojo (used by 105 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-BranchNodeConnections.hh>.md before porting what uses it

**D25** (dependency <EnergyPlus/ZoneTempPredictorCorrector.hh>): What replaces <EnergyPlus/ZoneTempPredictorCorrector.hh> in Mojo (used by 103 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ZoneTempPredictorCorrector.hh>.md before porting what uses it

**D26** (dependency <EnergyPlus/HeatBalanceManager.hh>): What replaces <EnergyPlus/HeatBalanceManager.hh> in Mojo (used by 102 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatBalanceManager.hh>.md before porting what uses it

**D27** (dependency <EnergyPlus/CurveManager.hh>): What replaces <EnergyPlus/CurveManager.hh> in Mojo (used by 101 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-CurveManager.hh>.md before porting what uses it

**D28** (dependency <ObjexxFCL/Fmath.hh>): What replaces <ObjexxFCL/Fmath.hh> in Mojo (used by 101 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Fmath.hh>.md before porting what uses it

**D29** (dependency <ObjexxFCL/Array1D.hh>): What replaces <ObjexxFCL/Array1D.hh> in Mojo (used by 89 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array1D.hh>.md before porting what uses it

**D30** (dependency <EnergyPlus/EMSManager.hh>): What replaces <EnergyPlus/EMSManager.hh> in Mojo (used by 83 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EMSManager.hh>.md before porting what uses it

**D31** (dependency <EnergyPlus/DataHeatBalFanSys.hh>): What replaces <EnergyPlus/DataHeatBalFanSys.hh> in Mojo (used by 80 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataHeatBalFanSys.hh>.md before porting what uses it

**D32** (dependency <EnergyPlus/DataZoneEnergyDemands.hh>): What replaces <EnergyPlus/DataZoneEnergyDemands.hh> in Mojo (used by 80 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataZoneEnergyDemands.hh>.md before porting what uses it

**D33** (dependency <EnergyPlus/IOFiles.hh>): What replaces <EnergyPlus/IOFiles.hh> in Mojo (used by 78 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-IOFiles.hh>.md before porting what uses it

**D34** (dependency <EnergyPlus/GlobalNames.hh>): What replaces <EnergyPlus/GlobalNames.hh> in Mojo (used by 74 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GlobalNames.hh>.md before porting what uses it

**D35** (dependency <EnergyPlus/GeneralRoutines.hh>): What replaces <EnergyPlus/GeneralRoutines.hh> in Mojo (used by 73 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GeneralRoutines.hh>.md before porting what uses it

**D36** (dependency <EnergyPlus/DataGlobals.hh>): What replaces <EnergyPlus/DataGlobals.hh> in Mojo (used by 72 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataGlobals.hh>.md before porting what uses it

**D37** (dependency <EnergyPlus/Construction.hh>): What replaces <EnergyPlus/Construction.hh> in Mojo (used by 69 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Construction.hh>.md before porting what uses it

**D38** (dependency <EnergyPlus/DataHeatBalSurface.hh>): What replaces <EnergyPlus/DataHeatBalSurface.hh> in Mojo (used by 66 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataHeatBalSurface.hh>.md before porting what uses it

**D39** (dependency <EnergyPlus/Fans.hh>): What replaces <EnergyPlus/Fans.hh> in Mojo (used by 65 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Fans.hh>.md before porting what uses it

**D40** (dependency <EnergyPlus/SimulationManager.hh>): What replaces <EnergyPlus/SimulationManager.hh> in Mojo (used by 64 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SimulationManager.hh>.md before porting what uses it

**D41** (dependency <EnergyPlus/Material.hh>): What replaces <EnergyPlus/Material.hh> in Mojo (used by 63 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Material.hh>.md before porting what uses it

**D42** (dependency <EnergyPlus/DataAirSystems.hh>): What replaces <EnergyPlus/DataAirSystems.hh> in Mojo (used by 54 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataAirSystems.hh>.md before porting what uses it

**D43** (dependency <EnergyPlus/OutAirNodeManager.hh>): What replaces <EnergyPlus/OutAirNodeManager.hh> in Mojo (used by 54 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutAirNodeManager.hh>.md before porting what uses it

**D44** (dependency <EnergyPlus/SurfaceGeometry.hh>): What replaces <EnergyPlus/SurfaceGeometry.hh> in Mojo (used by 53 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SurfaceGeometry.hh>.md before porting what uses it

**D45** (dependency <EnergyPlus/DataGlobalConstants.hh>): What replaces <EnergyPlus/DataGlobalConstants.hh> in Mojo (used by 52 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataGlobalConstants.hh>.md before porting what uses it

**D46** (dependency <EnergyPlus/Autosizing/Base.hh>): What replaces <EnergyPlus/Autosizing/Base.hh> in Mojo (used by 51 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-Base.hh>.md before porting what uses it

**D47** (dependency <EnergyPlus/DataAirLoop.hh>): What replaces <EnergyPlus/DataAirLoop.hh> in Mojo (used by 51 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataAirLoop.hh>.md before porting what uses it

**D48** (dependency <EnergyPlus/WeatherManager.hh>): What replaces <EnergyPlus/WeatherManager.hh> in Mojo (used by 51 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WeatherManager.hh>.md before porting what uses it

**D49** (dependency <EnergyPlus/DataContaminantBalance.hh>): What replaces <EnergyPlus/DataContaminantBalance.hh> in Mojo (used by 48 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataContaminantBalance.hh>.md before porting what uses it

**D50** (dependency <EnergyPlus/EnergyPlus.hh>): What replaces <EnergyPlus/EnergyPlus.hh> in Mojo (used by 48 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EnergyPlus.hh>.md before porting what uses it

**D51** (dependency <EnergyPlus/DataErrorTracking.hh>): What replaces <EnergyPlus/DataErrorTracking.hh> in Mojo (used by 41 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataErrorTracking.hh>.md before porting what uses it

**D52** (dependency <EnergyPlus/WaterCoils.hh>): What replaces <EnergyPlus/WaterCoils.hh> in Mojo (used by 41 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WaterCoils.hh>.md before porting what uses it

**D53** (dependency <EnergyPlus/MixedAir.hh>): What replaces <EnergyPlus/MixedAir.hh> in Mojo (used by 40 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-MixedAir.hh>.md before porting what uses it

**D54** (dependency <EnergyPlus/DataDefineEquip.hh>): What replaces <EnergyPlus/DataDefineEquip.hh> in Mojo (used by 39 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataDefineEquip.hh>.md before porting what uses it

**D55** (dependency <EnergyPlus/InternalHeatGains.hh>): What replaces <EnergyPlus/InternalHeatGains.hh> in Mojo (used by 39 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-InternalHeatGains.hh>.md before porting what uses it

**D56** (dependency <EnergyPlus/DataBranchAirLoopPlant.hh>): What replaces <EnergyPlus/DataBranchAirLoopPlant.hh> in Mojo (used by 38 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataBranchAirLoopPlant.hh>.md before porting what uses it

**D57** (dependency <EnergyPlus/FileSystem.hh>): What replaces <EnergyPlus/FileSystem.hh> in Mojo (used by 37 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-FileSystem.hh>.md before porting what uses it

**D58** (dependency <EnergyPlus/HeatingCoils.hh>): What replaces <EnergyPlus/HeatingCoils.hh> in Mojo (used by 37 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatingCoils.hh>.md before porting what uses it

**D59** (dependency <EnergyPlus/DataSystemVariables.hh>): What replaces <EnergyPlus/DataSystemVariables.hh> in Mojo (used by 36 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataSystemVariables.hh>.md before porting what uses it

**D60** (dependency <ObjexxFCL/string.functions.hh>): What replaces <ObjexxFCL/string.functions.hh> in Mojo (used by 36 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-string.functions.hh>.md before porting what uses it

**D61** (dependency <AirflowNetwork/Solver.hpp>): What replaces <AirflowNetwork/Solver.hpp> in Mojo (used by 34 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<AirflowNetwork-Solver.hpp>.md before porting what uses it

**D62** (dependency <EnergyPlus/DXCoils.hh>): What replaces <EnergyPlus/DXCoils.hh> in Mojo (used by 34 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DXCoils.hh>.md before porting what uses it

**D63** (dependency <EnergyPlus/Data/BaseData.hh>): What replaces <EnergyPlus/Data/BaseData.hh> in Mojo (used by 34 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Data-BaseData.hh>.md before porting what uses it

**D64** (dependency <EnergyPlus/SizingManager.hh>): What replaces <EnergyPlus/SizingManager.hh> in Mojo (used by 33 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SizingManager.hh>.md before porting what uses it

**D65** (dependency <EnergyPlus/DataStringGlobals.hh>): What replaces <EnergyPlus/DataStringGlobals.hh> in Mojo (used by 32 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataStringGlobals.hh>.md before porting what uses it

**D66** (dependency <EnergyPlus/ElectricPowerServiceManager.hh>): What replaces <EnergyPlus/ElectricPowerServiceManager.hh> in Mojo (used by 32 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ElectricPowerServiceManager.hh>.md before porting what uses it

**D67** (dependency <EnergyPlus/ZoneEquipmentManager.hh>): What replaces <EnergyPlus/ZoneEquipmentManager.hh> in Mojo (used by 32 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ZoneEquipmentManager.hh>.md before porting what uses it

**D68** (dependency <EnergyPlus/HeatBalanceSurfaceManager.hh>): What replaces <EnergyPlus/HeatBalanceSurfaceManager.hh> in Mojo (used by 31 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatBalanceSurfaceManager.hh>.md before porting what uses it

**D69** (dependency <EnergyPlus/SimAirServingZones.hh>): What replaces <EnergyPlus/SimAirServingZones.hh> in Mojo (used by 31 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SimAirServingZones.hh>.md before porting what uses it

**D70** (dependency <EnergyPlus/BranchInputManager.hh>): What replaces <EnergyPlus/BranchInputManager.hh> in Mojo (used by 28 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-BranchInputManager.hh>.md before porting what uses it

**D71** (dependency <EnergyPlus/OutputReportTabular.hh>): What replaces <EnergyPlus/OutputReportTabular.hh> in Mojo (used by 28 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutputReportTabular.hh>.md before porting what uses it

**D72** (dependency <EnergyPlus/ZoneAirLoopEquipmentManager.hh>): What replaces <EnergyPlus/ZoneAirLoopEquipmentManager.hh> in Mojo (used by 28 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ZoneAirLoopEquipmentManager.hh>.md before porting what uses it

**D73** (dependency <EnergyPlus/DataPrecisionGlobals.hh>): What replaces <EnergyPlus/DataPrecisionGlobals.hh> in Mojo (used by 27 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataPrecisionGlobals.hh>.md before porting what uses it

**D74** (dependency <EnergyPlus/DisplayRoutines.hh>): What replaces <EnergyPlus/DisplayRoutines.hh> in Mojo (used by 26 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DisplayRoutines.hh>.md before porting what uses it

**D75** (dependency <EnergyPlus/DataRoomAirModel.hh>): What replaces <EnergyPlus/DataRoomAirModel.hh> in Mojo (used by 25 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataRoomAirModel.hh>.md before porting what uses it

**D76** (dependency <EnergyPlus/FaultsManager.hh>): What replaces <EnergyPlus/FaultsManager.hh> in Mojo (used by 25 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-FaultsManager.hh>.md before porting what uses it

**D77** (dependency <EnergyPlus/ReportCoilSelection.hh>): What replaces <EnergyPlus/ReportCoilSelection.hh> in Mojo (used by 25 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ReportCoilSelection.hh>.md before porting what uses it

**D78** (dependency <EnergyPlus/DataWater.hh>): What replaces <EnergyPlus/DataWater.hh> in Mojo (used by 24 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataWater.hh>.md before porting what uses it

**D79** (dependency <EnergyPlus/DataZoneControls.hh>): What replaces <EnergyPlus/DataZoneControls.hh> in Mojo (used by 24 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataZoneControls.hh>.md before porting what uses it

**D80** (dependency <EnergyPlus/DaylightingManager.hh>): What replaces <EnergyPlus/DaylightingManager.hh> in Mojo (used by 24 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DaylightingManager.hh>.md before porting what uses it

**D81** (dependency <EnergyPlus/Plant/PlantLocation.hh>): What replaces <EnergyPlus/Plant/PlantLocation.hh> in Mojo (used by 24 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-PlantLocation.hh>.md before porting what uses it

**D82** (dependency <EnergyPlus/SolarShading.hh>): What replaces <EnergyPlus/SolarShading.hh> in Mojo (used by 23 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SolarShading.hh>.md before porting what uses it

**D83** (dependency <EnergyPlus/VariableSpeedCoils.hh>): What replaces <EnergyPlus/VariableSpeedCoils.hh> in Mojo (used by 23 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-VariableSpeedCoils.hh>.md before porting what uses it

**D84** (dependency <EnergyPlus/WaterManager.hh>): What replaces <EnergyPlus/WaterManager.hh> in Mojo (used by 23 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WaterManager.hh>.md before porting what uses it

**D85** (dependency <EnergyPlus/ZonePlenum.hh>): What replaces <EnergyPlus/ZonePlenum.hh> in Mojo (used by 23 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ZonePlenum.hh>.md before porting what uses it

**D86** (dependency <EnergyPlus/Autosizing/HeatingCapacitySizing.hh>): What replaces <EnergyPlus/Autosizing/HeatingCapacitySizing.hh> in Mojo (used by 22 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-HeatingCapacitySizing.hh>.md before porting what uses it

**D87** (dependency <EnergyPlus/ConvectionCoefficients.hh>): What replaces <EnergyPlus/ConvectionCoefficients.hh> in Mojo (used by 22 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ConvectionCoefficients.hh>.md before porting what uses it

**D88** (dependency <EnergyPlus/HeatBalanceInternalHeatGains.hh>): What replaces <EnergyPlus/HeatBalanceInternalHeatGains.hh> in Mojo (used by 22 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatBalanceInternalHeatGains.hh>.md before porting what uses it

**D89** (dependency <EnergyPlus/UnitarySystem.hh>): What replaces <EnergyPlus/UnitarySystem.hh> in Mojo (used by 22 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-UnitarySystem.hh>.md before porting what uses it

**D90** (dependency <EnergyPlus/Plant/PlantManager.hh>): What replaces <EnergyPlus/Plant/PlantManager.hh> in Mojo (used by 21 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-PlantManager.hh>.md before porting what uses it

**D91** (dependency <EnergyPlus/SingleDuct.hh>): What replaces <EnergyPlus/SingleDuct.hh> in Mojo (used by 21 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SingleDuct.hh>.md before porting what uses it

**D92** (dependency <EnergyPlus/SteamCoils.hh>): What replaces <EnergyPlus/SteamCoils.hh> in Mojo (used by 20 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SteamCoils.hh>.md before porting what uses it

**D93** (dependency <EnergyPlus/DataRuntimeLanguage.hh>): What replaces <EnergyPlus/DataRuntimeLanguage.hh> in Mojo (used by 19 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataRuntimeLanguage.hh>.md before porting what uses it

**D94** (dependency <EnergyPlus/SetPointManager.hh>): What replaces <EnergyPlus/SetPointManager.hh> in Mojo (used by 19 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SetPointManager.hh>.md before porting what uses it

**D95** (dependency <EnergyPlus/DataViewFactorInformation.hh>): What replaces <EnergyPlus/DataViewFactorInformation.hh> in Mojo (used by 18 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataViewFactorInformation.hh>.md before porting what uses it

**D96** (dependency <EnergyPlus/HVACVariableRefrigerantFlow.hh>): What replaces <EnergyPlus/HVACVariableRefrigerantFlow.hh> in Mojo (used by 18 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACVariableRefrigerantFlow.hh>.md before porting what uses it

**D97** (dependency <EnergyPlus/Autosizing/CoolingCapacitySizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingCapacitySizing.hh> in Mojo (used by 17 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingCapacitySizing.hh>.md before porting what uses it

**D98** (dependency <EnergyPlus/Coils/CoilCoolingDX.hh>): What replaces <EnergyPlus/Coils/CoilCoolingDX.hh> in Mojo (used by 17 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Coils-CoilCoolingDX.hh>.md before porting what uses it

**D99** (dependency <EnergyPlus/HeatBalanceIntRadExchange.hh>): What replaces <EnergyPlus/HeatBalanceIntRadExchange.hh> in Mojo (used by 17 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatBalanceIntRadExchange.hh>.md before porting what uses it

**D100** (dependency <EnergyPlus/WindowManager.hh>): What replaces <EnergyPlus/WindowManager.hh> in Mojo (used by 17 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindowManager.hh>.md before porting what uses it

**D101** (dependency <ObjexxFCL/Array2D.hh>): What replaces <ObjexxFCL/Array2D.hh> in Mojo (used by 17 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array2D.hh>.md before porting what uses it

**D102** (dependency <EnergyPlus/ConfiguredFunctions.hh>): What replaces <EnergyPlus/ConfiguredFunctions.hh> in Mojo (used by 16 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ConfiguredFunctions.hh>.md before porting what uses it

**D103** (dependency <EnergyPlus/HVACHXAssistedCoolingCoil.hh>): What replaces <EnergyPlus/HVACHXAssistedCoolingCoil.hh> in Mojo (used by 16 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACHXAssistedCoolingCoil.hh>.md before porting what uses it

**D104** (dependency <EnergyPlus/PoweredInductionUnits.hh>): What replaces <EnergyPlus/PoweredInductionUnits.hh> in Mojo (used by 16 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PoweredInductionUnits.hh>.md before porting what uses it

**D105** (dependency <EnergyPlus/WaterThermalTanks.hh>): What replaces <EnergyPlus/WaterThermalTanks.hh> in Mojo (used by 16 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WaterThermalTanks.hh>.md before porting what uses it

**D106** (dependency <EnergyPlus/SQLiteProcedures.hh>): What replaces <EnergyPlus/SQLiteProcedures.hh> in Mojo (used by 15 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SQLiteProcedures.hh>.md before porting what uses it

**D107** (dependency <ObjexxFCL/member.functions.hh>): What replaces <ObjexxFCL/member.functions.hh> in Mojo (used by 15 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-member.functions.hh>.md before porting what uses it

**D108** (dependency <EnergyPlus/DataBranchNodeConnections.hh>): What replaces <EnergyPlus/DataBranchNodeConnections.hh> in Mojo (used by 14 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataBranchNodeConnections.hh>.md before porting what uses it

**D109** (dependency <EnergyPlus/PluginManager.hh>): What replaces <EnergyPlus/PluginManager.hh> in Mojo (used by 14 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PluginManager.hh>.md before porting what uses it

**D110** (dependency <EnergyPlus/ResultsFramework.hh>): What replaces <EnergyPlus/ResultsFramework.hh> in Mojo (used by 14 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ResultsFramework.hh>.md before porting what uses it

**D111** (dependency <EnergyPlus/SystemAvailabilityManager.hh>): What replaces <EnergyPlus/SystemAvailabilityManager.hh> in Mojo (used by 14 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SystemAvailabilityManager.hh>.md before porting what uses it

**D112** (dependency <EnergyPlus/ThermalComfort.hh>): What replaces <EnergyPlus/ThermalComfort.hh> in Mojo (used by 14 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ThermalComfort.hh>.md before porting what uses it

**D113** (dependency <EnergyPlus/Autosizing/All_Simple_Sizing.hh>): What replaces <EnergyPlus/Autosizing/All_Simple_Sizing.hh> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-All_Simple_Sizing.hh>.md before porting what uses it

**D114** (dependency <EnergyPlus/Autosizing/CoolingAirFlowSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingAirFlowSizing.hh> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingAirFlowSizing.hh>.md before porting what uses it

**D115** (dependency <EnergyPlus/DataConvergParams.hh>): What replaces <EnergyPlus/DataConvergParams.hh> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataConvergParams.hh>.md before porting what uses it

**D116** (dependency <EnergyPlus/Formatters.hh>): What replaces <EnergyPlus/Formatters.hh> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Formatters.hh>.md before porting what uses it

**D117** (dependency <EnergyPlus/HeatBalanceAirManager.hh>): What replaces <EnergyPlus/HeatBalanceAirManager.hh> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatBalanceAirManager.hh>.md before porting what uses it

**D118** (dependency <EnergyPlus/MixerComponent.hh>): What replaces <EnergyPlus/MixerComponent.hh> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-MixerComponent.hh>.md before porting what uses it

**D119** (dependency <EnergyPlus/RefrigeratedCase.hh>): What replaces <EnergyPlus/RefrigeratedCase.hh> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-RefrigeratedCase.hh>.md before porting what uses it

**D120** (dependency <EnergyPlus/TARCOGParams.hh>): What replaces <EnergyPlus/TARCOGParams.hh> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TARCOGParams.hh>.md before porting what uses it

**D121** (dependency <nlohmann/json.hpp>): What replaces <nlohmann/json.hpp> in Mojo (used by 13 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<nlohmann-json.hpp>.md before porting what uses it

**D122** (dependency <EnergyPlus/Autosizing/HeatingAirFlowSizing.hh>): What replaces <EnergyPlus/Autosizing/HeatingAirFlowSizing.hh> in Mojo (used by 12 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-HeatingAirFlowSizing.hh>.md before porting what uses it

**D123** (dependency <EnergyPlus/Autosizing/SystemAirFlowSizing.hh>): What replaces <EnergyPlus/Autosizing/SystemAirFlowSizing.hh> in Mojo (used by 12 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-SystemAirFlowSizing.hh>.md before porting what uses it

**D124** (dependency <EnergyPlus/DataReportingFlags.hh>): What replaces <EnergyPlus/DataReportingFlags.hh> in Mojo (used by 12 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataReportingFlags.hh>.md before porting what uses it

**D125** (dependency <EnergyPlus/FanCoilUnits.hh>): What replaces <EnergyPlus/FanCoilUnits.hh> in Mojo (used by 12 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-FanCoilUnits.hh>.md before porting what uses it

**D126** (dependency <EnergyPlus/HVACControllers.hh>): What replaces <EnergyPlus/HVACControllers.hh> in Mojo (used by 12 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACControllers.hh>.md before porting what uses it

**D127** (dependency <EnergyPlus/HeatRecovery.hh>): What replaces <EnergyPlus/HeatRecovery.hh> in Mojo (used by 12 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatRecovery.hh>.md before porting what uses it

**D128** (dependency <EnergyPlus/SplitterComponent.hh>): What replaces <EnergyPlus/SplitterComponent.hh> in Mojo (used by 12 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SplitterComponent.hh>.md before porting what uses it

**D129** (dependency <EnergyPlus/DataOutputs.hh>): What replaces <EnergyPlus/DataOutputs.hh> in Mojo (used by 11 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataOutputs.hh>.md before porting what uses it

**D130** (dependency <EnergyPlus/EvaporativeCoolers.hh>): What replaces <EnergyPlus/EvaporativeCoolers.hh> in Mojo (used by 11 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EvaporativeCoolers.hh>.md before porting what uses it

**D131** (dependency <EnergyPlus/HVACStandAloneERV.hh>): What replaces <EnergyPlus/HVACStandAloneERV.hh> in Mojo (used by 11 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACStandAloneERV.hh>.md before porting what uses it

**D132** (dependency <EnergyPlus/PurchasedAirManager.hh>): What replaces <EnergyPlus/PurchasedAirManager.hh> in Mojo (used by 11 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PurchasedAirManager.hh>.md before porting what uses it

**D133** (dependency <EnergyPlus/Vectors.hh>): What replaces <EnergyPlus/Vectors.hh> in Mojo (used by 11 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Vectors.hh>.md before porting what uses it

**D134** (dependency <EnergyPlus/WindowAC.hh>): What replaces <EnergyPlus/WindowAC.hh> in Mojo (used by 11 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindowAC.hh>.md before porting what uses it

**D135** (dependency <EnergyPlus/DataMoistureBalance.hh>): What replaces <EnergyPlus/DataMoistureBalance.hh> in Mojo (used by 10 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataMoistureBalance.hh>.md before porting what uses it

**D136** (dependency <EnergyPlus/DaylightingDevices.hh>): What replaces <EnergyPlus/DaylightingDevices.hh> in Mojo (used by 10 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DaylightingDevices.hh>.md before porting what uses it

**D137** (dependency <EnergyPlus/PhotovoltaicThermalCollectors.hh>): What replaces <EnergyPlus/PhotovoltaicThermalCollectors.hh> in Mojo (used by 10 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PhotovoltaicThermalCollectors.hh>.md before porting what uses it

**D138** (dependency <EnergyPlus/TARCOGGassesParams.hh>): What replaces <EnergyPlus/TARCOGGassesParams.hh> in Mojo (used by 10 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TARCOGGassesParams.hh>.md before porting what uses it

**D139** (dependency <EnergyPlus/UnitVentilator.hh>): What replaces <EnergyPlus/UnitVentilator.hh> in Mojo (used by 10 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-UnitVentilator.hh>.md before porting what uses it

**D140** (dependency <AirflowNetwork/Elements.hpp>): What replaces <AirflowNetwork/Elements.hpp> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<AirflowNetwork-Elements.hpp>.md before porting what uses it

**D141** (dependency <EnergyPlus/DataPhotovoltaics.hh>): What replaces <EnergyPlus/DataPhotovoltaics.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataPhotovoltaics.hh>.md before porting what uses it

**D142** (dependency <EnergyPlus/DesiccantDehumidifiers.hh>): What replaces <EnergyPlus/DesiccantDehumidifiers.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DesiccantDehumidifiers.hh>.md before porting what uses it

**D143** (dependency <EnergyPlus/HVACDXHeatPumpSystem.hh>): What replaces <EnergyPlus/HVACDXHeatPumpSystem.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACDXHeatPumpSystem.hh>.md before porting what uses it

**D144** (dependency <EnergyPlus/HybridModel.hh>): What replaces <EnergyPlus/HybridModel.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HybridModel.hh>.md before porting what uses it

**D145** (dependency <EnergyPlus/OutdoorAirUnit.hh>): What replaces <EnergyPlus/OutdoorAirUnit.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutdoorAirUnit.hh>.md before porting what uses it

**D146** (dependency <EnergyPlus/PlantChillers.hh>): What replaces <EnergyPlus/PlantChillers.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantChillers.hh>.md before porting what uses it

**D147** (dependency <EnergyPlus/SystemReports.hh>): What replaces <EnergyPlus/SystemReports.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SystemReports.hh>.md before porting what uses it

**D148** (dependency <EnergyPlus/TranspiredCollector.hh>): What replaces <EnergyPlus/TranspiredCollector.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TranspiredCollector.hh>.md before porting what uses it

**D149** (dependency <EnergyPlus/UserDefinedComponents.hh>): What replaces <EnergyPlus/UserDefinedComponents.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-UserDefinedComponents.hh>.md before porting what uses it

**D150** (dependency <EnergyPlus/WaterToAirHeatPumpSimple.hh>): What replaces <EnergyPlus/WaterToAirHeatPumpSimple.hh> in Mojo (used by 9 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WaterToAirHeatPumpSimple.hh>.md before porting what uses it

**D151** (dependency <EnergyPlus/EPVector.hh>): What replaces <EnergyPlus/EPVector.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EPVector.hh>.md before porting what uses it

**D152** (dependency <EnergyPlus/ExteriorEnergyUse.hh>): What replaces <EnergyPlus/ExteriorEnergyUse.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ExteriorEnergyUse.hh>.md before porting what uses it

**D153** (dependency <EnergyPlus/HVACManager.hh>): What replaces <EnergyPlus/HVACManager.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACManager.hh>.md before porting what uses it

**D154** (dependency <EnergyPlus/HVACSystemRootFindingAlgorithm.hh>): What replaces <EnergyPlus/HVACSystemRootFindingAlgorithm.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACSystemRootFindingAlgorithm.hh>.md before porting what uses it

**D155** (dependency <EnergyPlus/Humidifiers.hh>): What replaces <EnergyPlus/Humidifiers.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Humidifiers.hh>.md before porting what uses it

**D156** (dependency <EnergyPlus/HybridUnitaryAirConditioners.hh>): What replaces <EnergyPlus/HybridUnitaryAirConditioners.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HybridUnitaryAirConditioners.hh>.md before porting what uses it

**D157** (dependency <EnergyPlus/Photovoltaics.hh>): What replaces <EnergyPlus/Photovoltaics.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Photovoltaics.hh>.md before porting what uses it

**D158** (dependency <EnergyPlus/TARCOGCommon.hh>): What replaces <EnergyPlus/TARCOGCommon.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TARCOGCommon.hh>.md before porting what uses it

**D159** (dependency <EnergyPlus/UnitHeater.hh>): What replaces <EnergyPlus/UnitHeater.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-UnitHeater.hh>.md before porting what uses it

**D160** (dependency <EnergyPlus/VentilatedSlab.hh>): What replaces <EnergyPlus/VentilatedSlab.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-VentilatedSlab.hh>.md before porting what uses it

**D161** (dependency <EnergyPlus/WindowComplexManager.hh>): What replaces <EnergyPlus/WindowComplexManager.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindowComplexManager.hh>.md before porting what uses it

**D162** (dependency <EnergyPlus/WindowEquivalentLayer.hh>): What replaces <EnergyPlus/WindowEquivalentLayer.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindowEquivalentLayer.hh>.md before porting what uses it

**D163** (dependency <EnergyPlus/ZoneDehumidifier.hh>): What replaces <EnergyPlus/ZoneDehumidifier.hh> in Mojo (used by 8 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ZoneDehumidifier.hh>.md before porting what uses it

**D164** (dependency <EnergyPlus/BaseboardElectric.hh>): What replaces <EnergyPlus/BaseboardElectric.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-BaseboardElectric.hh>.md before porting what uses it

**D165** (dependency <EnergyPlus/ChillerElectricEIR.hh>): What replaces <EnergyPlus/ChillerElectricEIR.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ChillerElectricEIR.hh>.md before porting what uses it

**D166** (dependency <EnergyPlus/ChillerReformulatedEIR.hh>): What replaces <EnergyPlus/ChillerReformulatedEIR.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ChillerReformulatedEIR.hh>.md before porting what uses it

**D167** (dependency <EnergyPlus/CondenserLoopTowers.hh>): What replaces <EnergyPlus/CondenserLoopTowers.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-CondenserLoopTowers.hh>.md before porting what uses it

**D168** (dependency <EnergyPlus/CostEstimateManager.hh>): What replaces <EnergyPlus/CostEstimateManager.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-CostEstimateManager.hh>.md before porting what uses it

**D169** (dependency <EnergyPlus/DataDaylighting.hh>): What replaces <EnergyPlus/DataDaylighting.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataDaylighting.hh>.md before porting what uses it

**D170** (dependency <EnergyPlus/DataSurfaceLists.hh>): What replaces <EnergyPlus/DataSurfaceLists.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataSurfaceLists.hh>.md before porting what uses it

**D171** (dependency <EnergyPlus/DataWindowEquivalentLayer.hh>): What replaces <EnergyPlus/DataWindowEquivalentLayer.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataWindowEquivalentLayer.hh>.md before porting what uses it

**D172** (dependency <EnergyPlus/DualDuct.hh>): What replaces <EnergyPlus/DualDuct.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DualDuct.hh>.md before porting what uses it

**D173** (dependency <EnergyPlus/DuctLoss.hh>): What replaces <EnergyPlus/DuctLoss.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DuctLoss.hh>.md before porting what uses it

**D174** (dependency <EnergyPlus/EconomicTariff.hh>): What replaces <EnergyPlus/EconomicTariff.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EconomicTariff.hh>.md before porting what uses it

**D175** (dependency <EnergyPlus/Geometry/Vector3D.hh>): What replaces <EnergyPlus/Geometry/Vector3D.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Geometry-Vector3D.hh>.md before porting what uses it

**D176** (dependency <EnergyPlus/HVACSingleDuctInduc.hh>): What replaces <EnergyPlus/HVACSingleDuctInduc.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACSingleDuctInduc.hh>.md before porting what uses it

**D177** (dependency <EnergyPlus/HWBaseboardRadiator.hh>): What replaces <EnergyPlus/HWBaseboardRadiator.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HWBaseboardRadiator.hh>.md before porting what uses it

**D178** (dependency <EnergyPlus/HeatBalFiniteDiffManager.hh>): What replaces <EnergyPlus/HeatBalFiniteDiffManager.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatBalFiniteDiffManager.hh>.md before porting what uses it

**D179** (dependency <EnergyPlus/MicroCHPElectricGenerator.hh>): What replaces <EnergyPlus/MicroCHPElectricGenerator.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-MicroCHPElectricGenerator.hh>.md before porting what uses it

**D180** (dependency <EnergyPlus/PhaseChangeModeling/HysteresisModel.hh>): What replaces <EnergyPlus/PhaseChangeModeling/HysteresisModel.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PhaseChangeModeling-HysteresisModel.hh>.md before porting what uses it

**D181** (dependency <EnergyPlus/PlantCondLoopOperation.hh>): What replaces <EnergyPlus/PlantCondLoopOperation.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantCondLoopOperation.hh>.md before porting what uses it

**D182** (dependency <EnergyPlus/PollutionModule.hh>): What replaces <EnergyPlus/PollutionModule.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PollutionModule.hh>.md before porting what uses it

**D183** (dependency <EnergyPlus/RuntimeLanguageProcessor.hh>): What replaces <EnergyPlus/RuntimeLanguageProcessor.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-RuntimeLanguageProcessor.hh>.md before porting what uses it

**D184** (dependency <EnergyPlus/WaterUse.hh>): What replaces <EnergyPlus/WaterUse.hh> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WaterUse.hh>.md before porting what uses it

**D185** (dependency <WCEMultiLayerOptics.hpp>): What replaces <WCEMultiLayerOptics.hpp> in Mojo (used by 7 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<WCEMultiLayerOptics.hpp>.md before porting what uses it

**D186** (dependency <EnergyPlus/AirLoopHVACDOAS.hh>): What replaces <EnergyPlus/AirLoopHVACDOAS.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-AirLoopHVACDOAS.hh>.md before porting what uses it

**D187** (dependency <EnergyPlus/BaseboardRadiator.hh>): What replaces <EnergyPlus/BaseboardRadiator.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-BaseboardRadiator.hh>.md before porting what uses it

**D188** (dependency <EnergyPlus/Boilers.hh>): What replaces <EnergyPlus/Boilers.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Boilers.hh>.md before porting what uses it

**D189** (dependency <EnergyPlus/CommandLineInterface.hh>): What replaces <EnergyPlus/CommandLineInterface.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-CommandLineInterface.hh>.md before porting what uses it

**D190** (dependency <EnergyPlus/ConstructionAssignmentSet.hh>): What replaces <EnergyPlus/ConstructionAssignmentSet.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ConstructionAssignmentSet.hh>.md before porting what uses it

**D191** (dependency <EnergyPlus/DataBSDFWindow.hh>): What replaces <EnergyPlus/DataBSDFWindow.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataBSDFWindow.hh>.md before porting what uses it

**D192** (dependency <EnergyPlus/DataGenerators.hh>): What replaces <EnergyPlus/DataGenerators.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataGenerators.hh>.md before porting what uses it

**D193** (dependency <EnergyPlus/DataMoistureBalanceEMPD.hh>): What replaces <EnergyPlus/DataMoistureBalanceEMPD.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataMoistureBalanceEMPD.hh>.md before porting what uses it

**D194** (dependency <EnergyPlus/DisplacementVentMgr.hh>): What replaces <EnergyPlus/DisplacementVentMgr.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DisplacementVentMgr.hh>.md before porting what uses it

**D195** (dependency <EnergyPlus/ElectricBaseboardRadiator.hh>): What replaces <EnergyPlus/ElectricBaseboardRadiator.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ElectricBaseboardRadiator.hh>.md before porting what uses it

**D196** (dependency <EnergyPlus/FuelCellElectricGenerator.hh>): What replaces <EnergyPlus/FuelCellElectricGenerator.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-FuelCellElectricGenerator.hh>.md before porting what uses it

**D197** (dependency <EnergyPlus/HVACCooledBeam.hh>): What replaces <EnergyPlus/HVACCooledBeam.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACCooledBeam.hh>.md before porting what uses it

**D198** (dependency <EnergyPlus/HVACInterfaceManager.hh>): What replaces <EnergyPlus/HVACInterfaceManager.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACInterfaceManager.hh>.md before porting what uses it

**D199** (dependency <EnergyPlus/HVACSizingSimulationManager.hh>): What replaces <EnergyPlus/HVACSizingSimulationManager.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACSizingSimulationManager.hh>.md before porting what uses it

**D200** (dependency <EnergyPlus/HighTempRadiantSystem.hh>): What replaces <EnergyPlus/HighTempRadiantSystem.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HighTempRadiantSystem.hh>.md before porting what uses it

**D201** (dependency <EnergyPlus/IceThermalStorage.hh>): What replaces <EnergyPlus/IceThermalStorage.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-IceThermalStorage.hh>.md before porting what uses it

**D202** (dependency <EnergyPlus/LowTempRadiantSystem.hh>): What replaces <EnergyPlus/LowTempRadiantSystem.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-LowTempRadiantSystem.hh>.md before porting what uses it

**D203** (dependency <EnergyPlus/MicroturbineElectricGenerator.hh>): What replaces <EnergyPlus/MicroturbineElectricGenerator.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-MicroturbineElectricGenerator.hh>.md before porting what uses it

**D204** (dependency <EnergyPlus/MoistureBalanceEMPDManager.hh>): What replaces <EnergyPlus/MoistureBalanceEMPDManager.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-MoistureBalanceEMPDManager.hh>.md before porting what uses it

**D205** (dependency <EnergyPlus/PlantPipingSystemsManager.hh>): What replaces <EnergyPlus/PlantPipingSystemsManager.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantPipingSystemsManager.hh>.md before porting what uses it

**D206** (dependency <EnergyPlus/Pumps.hh>): What replaces <EnergyPlus/Pumps.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Pumps.hh>.md before porting what uses it

**D207** (dependency <EnergyPlus/SolarCollectors.hh>): What replaces <EnergyPlus/SolarCollectors.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SolarCollectors.hh>.md before porting what uses it

**D208** (dependency <EnergyPlus/StandardRatings.hh>): What replaces <EnergyPlus/StandardRatings.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-StandardRatings.hh>.md before porting what uses it

**D209** (dependency <EnergyPlus/SteamBaseboardRadiator.hh>): What replaces <EnergyPlus/SteamBaseboardRadiator.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SteamBaseboardRadiator.hh>.md before porting what uses it

**D210** (dependency <EnergyPlus/ZoneContaminantPredictorCorrector.hh>): What replaces <EnergyPlus/ZoneContaminantPredictorCorrector.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ZoneContaminantPredictorCorrector.hh>.md before porting what uses it

**D211** (dependency <ObjexxFCL/time.hh>): What replaces <ObjexxFCL/time.hh> in Mojo (used by 6 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-time.hh>.md before porting what uses it

**D212** (dependency <EnergyPlus/BoilerSteam.hh>): What replaces <EnergyPlus/BoilerSteam.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-BoilerSteam.hh>.md before porting what uses it

**D213** (dependency <EnergyPlus/CTElectricGenerator.hh>): What replaces <EnergyPlus/CTElectricGenerator.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-CTElectricGenerator.hh>.md before porting what uses it

**D214** (dependency <EnergyPlus/ChilledCeilingPanelSimple.hh>): What replaces <EnergyPlus/ChilledCeilingPanelSimple.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ChilledCeilingPanelSimple.hh>.md before porting what uses it

**D215** (dependency <EnergyPlus/ChillerAbsorption.hh>): What replaces <EnergyPlus/ChillerAbsorption.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ChillerAbsorption.hh>.md before porting what uses it

**D216** (dependency <EnergyPlus/ChillerIndirectAbsorption.hh>): What replaces <EnergyPlus/ChillerIndirectAbsorption.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ChillerIndirectAbsorption.hh>.md before porting what uses it

**D217** (dependency <EnergyPlus/Coils/CoilCoolingDXCurveFitPerformance.hh>): What replaces <EnergyPlus/Coils/CoilCoolingDXCurveFitPerformance.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Coils-CoilCoolingDXCurveFitPerformance.hh>.md before porting what uses it

**D218** (dependency <EnergyPlus/CoolTower.hh>): What replaces <EnergyPlus/CoolTower.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-CoolTower.hh>.md before porting what uses it

**D219** (dependency <EnergyPlus/CrossVentMgr.hh>): What replaces <EnergyPlus/CrossVentMgr.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-CrossVentMgr.hh>.md before porting what uses it

**D220** (dependency <EnergyPlus/DataDaylightingDevices.hh>): What replaces <EnergyPlus/DataDaylightingDevices.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataDaylightingDevices.hh>.md before porting what uses it

**D221** (dependency <EnergyPlus/DataShadowingCombinations.hh>): What replaces <EnergyPlus/DataShadowingCombinations.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataShadowingCombinations.hh>.md before porting what uses it

**D222** (dependency <EnergyPlus/DataVectorTypes.hh>): What replaces <EnergyPlus/DataVectorTypes.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataVectorTypes.hh>.md before porting what uses it

**D223** (dependency <EnergyPlus/DemandManager.hh>): What replaces <EnergyPlus/DemandManager.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DemandManager.hh>.md before porting what uses it

**D224** (dependency <EnergyPlus/EarthTube.hh>): What replaces <EnergyPlus/EarthTube.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EarthTube.hh>.md before porting what uses it

**D225** (dependency <EnergyPlus/EcoRoofManager.hh>): What replaces <EnergyPlus/EcoRoofManager.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EcoRoofManager.hh>.md before porting what uses it

**D226** (dependency <EnergyPlus/EconomicLifeCycleCost.hh>): What replaces <EnergyPlus/EconomicLifeCycleCost.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EconomicLifeCycleCost.hh>.md before porting what uses it

**D227** (dependency <EnergyPlus/EvaporativeFluidCoolers.hh>): What replaces <EnergyPlus/EvaporativeFluidCoolers.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EvaporativeFluidCoolers.hh>.md before porting what uses it

**D228** (dependency <EnergyPlus/ExhaustAirSystemManager.hh>): What replaces <EnergyPlus/ExhaustAirSystemManager.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ExhaustAirSystemManager.hh>.md before porting what uses it

**D229** (dependency <EnergyPlus/FluidCoolers.hh>): What replaces <EnergyPlus/FluidCoolers.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-FluidCoolers.hh>.md before porting what uses it

**D230** (dependency <EnergyPlus/Geometry/Plane.hh>): What replaces <EnergyPlus/Geometry/Plane.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Geometry-Plane.hh>.md before porting what uses it

**D231** (dependency <EnergyPlus/HVACFourPipeBeam.hh>): What replaces <EnergyPlus/HVACFourPipeBeam.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACFourPipeBeam.hh>.md before porting what uses it

**D232** (dependency <EnergyPlus/ICEngineElectricGenerator.hh>): What replaces <EnergyPlus/ICEngineElectricGenerator.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ICEngineElectricGenerator.hh>.md before porting what uses it

**D233** (dependency <EnergyPlus/IntegratedHeatPump.hh>): What replaces <EnergyPlus/IntegratedHeatPump.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-IntegratedHeatPump.hh>.md before porting what uses it

**D234** (dependency <EnergyPlus/OutputReports.hh>): What replaces <EnergyPlus/OutputReports.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutputReports.hh>.md before porting what uses it

**D235** (dependency <EnergyPlus/PipeHeatTransfer.hh>): What replaces <EnergyPlus/PipeHeatTransfer.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PipeHeatTransfer.hh>.md before porting what uses it

**D236** (dependency <EnergyPlus/PlantLoopHeatPumpEIR.hh>): What replaces <EnergyPlus/PlantLoopHeatPumpEIR.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantLoopHeatPumpEIR.hh>.md before porting what uses it

**D237** (dependency <EnergyPlus/ReturnAirPathManager.hh>): What replaces <EnergyPlus/ReturnAirPathManager.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ReturnAirPathManager.hh>.md before porting what uses it

**D238** (dependency <EnergyPlus/RoomAirModelAirflowNetwork.hh>): What replaces <EnergyPlus/RoomAirModelAirflowNetwork.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-RoomAirModelAirflowNetwork.hh>.md before porting what uses it

**D239** (dependency <EnergyPlus/RoomAirModelManager.hh>): What replaces <EnergyPlus/RoomAirModelManager.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-RoomAirModelManager.hh>.md before porting what uses it

**D240** (dependency <EnergyPlus/RoomAirModelUserTempPattern.hh>): What replaces <EnergyPlus/RoomAirModelUserTempPattern.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-RoomAirModelUserTempPattern.hh>.md before porting what uses it

**D241** (dependency <EnergyPlus/StringUtilities.hh>): What replaces <EnergyPlus/StringUtilities.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-StringUtilities.hh>.md before porting what uses it

**D242** (dependency <EnergyPlus/SwimmingPool.hh>): What replaces <EnergyPlus/SwimmingPool.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SwimmingPool.hh>.md before porting what uses it

**D243** (dependency <EnergyPlus/TARCOGGasses90.hh>): What replaces <EnergyPlus/TARCOGGasses90.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TARCOGGasses90.hh>.md before porting what uses it

**D244** (dependency <EnergyPlus/ThermalChimney.hh>): What replaces <EnergyPlus/ThermalChimney.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ThermalChimney.hh>.md before porting what uses it

**D245** (dependency <EnergyPlus/UFADManager.hh>): What replaces <EnergyPlus/UFADManager.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-UFADManager.hh>.md before porting what uses it

**D246** (dependency <EnergyPlus/WaterToAirHeatPump.hh>): What replaces <EnergyPlus/WaterToAirHeatPump.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WaterToAirHeatPump.hh>.md before porting what uses it

**D247** (dependency <EnergyPlus/WindowManagerExteriorData.hh>): What replaces <EnergyPlus/WindowManagerExteriorData.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindowManagerExteriorData.hh>.md before porting what uses it

**D248** (dependency <EnergyPlus/WindowModel.hh>): What replaces <EnergyPlus/WindowModel.hh> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindowModel.hh>.md before porting what uses it

**D249** (dependency <EnergyPlus/api/datatransfer.h>): What replaces <EnergyPlus/api/datatransfer.h> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-api-datatransfer.h>.md before porting what uses it

**D250** (dependency <fast_float/fast_float.h>): What replaces <fast_float/fast_float.h> in Mojo (used by 5 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<fast_float-fast_float.h>.md before porting what uses it

**D251** (dependency <CLI/CLI11.hpp>): What replaces <CLI/CLI11.hpp> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<CLI-CLI11.hpp>.md before porting what uses it

**D252** (dependency <EnergyPlus/AirTerminalUnit.hh>): What replaces <EnergyPlus/AirTerminalUnit.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-AirTerminalUnit.hh>.md before porting what uses it

**D253** (dependency <EnergyPlus/Autosizing/CoolingSHRSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingSHRSizing.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingSHRSizing.hh>.md before porting what uses it

**D254** (dependency <EnergyPlus/Autosizing/HeatingAirflowUASizing.hh>): What replaces <EnergyPlus/Autosizing/HeatingAirflowUASizing.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-HeatingAirflowUASizing.hh>.md before porting what uses it

**D255** (dependency <EnergyPlus/Autosizing/WaterHeatingCapacitySizing.hh>): What replaces <EnergyPlus/Autosizing/WaterHeatingCapacitySizing.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-WaterHeatingCapacitySizing.hh>.md before porting what uses it

**D256** (dependency <EnergyPlus/ChillerElectricASHRAE205.hh>): What replaces <EnergyPlus/ChillerElectricASHRAE205.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ChillerElectricASHRAE205.hh>.md before porting what uses it

**D257** (dependency <EnergyPlus/ChillerExhaustAbsorption.hh>): What replaces <EnergyPlus/ChillerExhaustAbsorption.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ChillerExhaustAbsorption.hh>.md before porting what uses it

**D258** (dependency <EnergyPlus/ChillerGasAbsorption.hh>): What replaces <EnergyPlus/ChillerGasAbsorption.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ChillerGasAbsorption.hh>.md before porting what uses it

**D259** (dependency <EnergyPlus/Data/CommonIncludes.hh>): What replaces <EnergyPlus/Data/CommonIncludes.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Data-CommonIncludes.hh>.md before porting what uses it

**D260** (dependency <EnergyPlus/DataHVACSystems.hh>): What replaces <EnergyPlus/DataHVACSystems.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataHVACSystems.hh>.md before porting what uses it

**D261** (dependency <EnergyPlus/DataSurfaceColors.hh>): What replaces <EnergyPlus/DataSurfaceColors.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataSurfaceColors.hh>.md before porting what uses it

**D262** (dependency <EnergyPlus/EnergyPlusLogger.hh>): What replaces <EnergyPlus/EnergyPlusLogger.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-EnergyPlusLogger.hh>.md before porting what uses it

**D263** (dependency <EnergyPlus/ExternalInterface.hh>): What replaces <EnergyPlus/ExternalInterface.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ExternalInterface.hh>.md before porting what uses it

**D264** (dependency <EnergyPlus/Furnaces.hh>): What replaces <EnergyPlus/Furnaces.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Furnaces.hh>.md before porting what uses it

**D265** (dependency <EnergyPlus/GeneratorFuelSupply.hh>): What replaces <EnergyPlus/GeneratorFuelSupply.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GeneratorFuelSupply.hh>.md before porting what uses it

**D266** (dependency <EnergyPlus/HVACMultiSpeedHeatPump.hh>): What replaces <EnergyPlus/HVACMultiSpeedHeatPump.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACMultiSpeedHeatPump.hh>.md before porting what uses it

**D267** (dependency <EnergyPlus/HVACUnitaryBypassVAV.hh>): What replaces <EnergyPlus/HVACUnitaryBypassVAV.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACUnitaryBypassVAV.hh>.md before porting what uses it

**D268** (dependency <EnergyPlus/HeatBalanceHAMTManager.hh>): What replaces <EnergyPlus/HeatBalanceHAMTManager.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatBalanceHAMTManager.hh>.md before porting what uses it

**D269** (dependency <EnergyPlus/HeatPumpWaterToWaterSimple.hh>): What replaces <EnergyPlus/HeatPumpWaterToWaterSimple.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatPumpWaterToWaterSimple.hh>.md before porting what uses it

**D270** (dependency <EnergyPlus/IndoorGreen.hh>): What replaces <EnergyPlus/IndoorGreen.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-IndoorGreen.hh>.md before porting what uses it

**D271** (dependency <EnergyPlus/InputProcessing/CsvParser.hh>): What replaces <EnergyPlus/InputProcessing/CsvParser.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-InputProcessing-CsvParser.hh>.md before porting what uses it

**D272** (dependency <EnergyPlus/InputProcessing/IdfParser.hh>): What replaces <EnergyPlus/InputProcessing/IdfParser.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-InputProcessing-IdfParser.hh>.md before porting what uses it

**D273** (dependency <EnergyPlus/InputProcessing/InputValidation.hh>): What replaces <EnergyPlus/InputProcessing/InputValidation.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-InputProcessing-InputValidation.hh>.md before porting what uses it

**D274** (dependency <EnergyPlus/MundtSimMgr.hh>): What replaces <EnergyPlus/MundtSimMgr.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-MundtSimMgr.hh>.md before porting what uses it

**D275** (dependency <EnergyPlus/OutputReportData.hh>): What replaces <EnergyPlus/OutputReportData.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutputReportData.hh>.md before porting what uses it

**D276** (dependency <EnergyPlus/OutputReportTabularAnnual.hh>): What replaces <EnergyPlus/OutputReportTabularAnnual.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutputReportTabularAnnual.hh>.md before porting what uses it

**D277** (dependency <EnergyPlus/OutsideEnergySources.hh>): What replaces <EnergyPlus/OutsideEnergySources.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-OutsideEnergySources.hh>.md before porting what uses it

**D278** (dependency <EnergyPlus/PVWatts.hh>): What replaces <EnergyPlus/PVWatts.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PVWatts.hh>.md before porting what uses it

**D279** (dependency <EnergyPlus/PackagedThermalStorageCoil.hh>): What replaces <EnergyPlus/PackagedThermalStorageCoil.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PackagedThermalStorageCoil.hh>.md before porting what uses it

**D280** (dependency <EnergyPlus/PierceSurface.hh>): What replaces <EnergyPlus/PierceSurface.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PierceSurface.hh>.md before porting what uses it

**D281** (dependency <EnergyPlus/Pipes.hh>): What replaces <EnergyPlus/Pipes.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Pipes.hh>.md before porting what uses it

**D282** (dependency <EnergyPlus/Plant/Enums.hh>): What replaces <EnergyPlus/Plant/Enums.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-Enums.hh>.md before porting what uses it

**D283** (dependency <EnergyPlus/PlantCentralGSHP.hh>): What replaces <EnergyPlus/PlantCentralGSHP.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantCentralGSHP.hh>.md before porting what uses it

**D284** (dependency <EnergyPlus/PlantComponentTemperatureSources.hh>): What replaces <EnergyPlus/PlantComponentTemperatureSources.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantComponentTemperatureSources.hh>.md before porting what uses it

**D285** (dependency <EnergyPlus/PlantHeatExchangerFluidToFluid.hh>): What replaces <EnergyPlus/PlantHeatExchangerFluidToFluid.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantHeatExchangerFluidToFluid.hh>.md before porting what uses it

**D286** (dependency <EnergyPlus/PlantLoadProfile.hh>): What replaces <EnergyPlus/PlantLoadProfile.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantLoadProfile.hh>.md before porting what uses it

**D287** (dependency <EnergyPlus/PlantPressureSystem.hh>): What replaces <EnergyPlus/PlantPressureSystem.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantPressureSystem.hh>.md before porting what uses it

**D288** (dependency <EnergyPlus/SZVAVModel.hh>): What replaces <EnergyPlus/SZVAVModel.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SZVAVModel.hh>.md before porting what uses it

**D289** (dependency <EnergyPlus/SolarReflectionManager.hh>): What replaces <EnergyPlus/SolarReflectionManager.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SolarReflectionManager.hh>.md before porting what uses it

**D290** (dependency <EnergyPlus/SurfaceGroundHeatExchanger.hh>): What replaces <EnergyPlus/SurfaceGroundHeatExchanger.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SurfaceGroundHeatExchanger.hh>.md before porting what uses it

**D291** (dependency <EnergyPlus/SurfaceOctree.hh>): What replaces <EnergyPlus/SurfaceOctree.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SurfaceOctree.hh>.md before porting what uses it

**D292** (dependency <EnergyPlus/TARCOGArgs.hh>): What replaces <EnergyPlus/TARCOGArgs.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TARCOGArgs.hh>.md before porting what uses it

**D293** (dependency <EnergyPlus/TARCOGOutput.hh>): What replaces <EnergyPlus/TARCOGOutput.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TARCOGOutput.hh>.md before porting what uses it

**D294** (dependency <EnergyPlus/TarcogShading.hh>): What replaces <EnergyPlus/TarcogShading.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TarcogShading.hh>.md before porting what uses it

**D295** (dependency <EnergyPlus/WindTurbine.hh>): What replaces <EnergyPlus/WindTurbine.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindTurbine.hh>.md before porting what uses it

**D296** (dependency <EnergyPlus/WindowManagerExteriorThermal.hh>): What replaces <EnergyPlus/WindowManagerExteriorThermal.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindowManagerExteriorThermal.hh>.md before porting what uses it

**D297** (dependency <embedded/EmbeddedEpJSONSchema.hh>): What replaces <embedded/EmbeddedEpJSONSchema.hh> in Mojo (used by 4 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<embedded-EmbeddedEpJSONSchema.hh>.md before porting what uses it

**D298** (dependency <AirflowNetwork/Properties.hpp>): What replaces <AirflowNetwork/Properties.hpp> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<AirflowNetwork-Properties.hpp>.md before porting what uses it

**D299** (dependency <EnergyPlus/Autosizing/CoolingWaterDesAirInletHumRatSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingWaterDesAirInletHumRatSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingWaterDesAirInletHumRatSizing.hh>.md before porting what uses it

**D300** (dependency <EnergyPlus/Autosizing/CoolingWaterDesAirInletTempSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingWaterDesAirInletTempSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingWaterDesAirInletTempSizing.hh>.md before porting what uses it

**D301** (dependency <EnergyPlus/Autosizing/CoolingWaterDesAirOutletHumRatSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingWaterDesAirOutletHumRatSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingWaterDesAirOutletHumRatSizing.hh>.md before porting what uses it

**D302** (dependency <EnergyPlus/Autosizing/CoolingWaterDesAirOutletTempSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingWaterDesAirOutletTempSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingWaterDesAirOutletTempSizing.hh>.md before porting what uses it

**D303** (dependency <EnergyPlus/Autosizing/CoolingWaterDesWaterInletTempSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingWaterDesWaterInletTempSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingWaterDesWaterInletTempSizing.hh>.md before porting what uses it

**D304** (dependency <EnergyPlus/Autosizing/CoolingWaterNumofTubesPerRowSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingWaterNumofTubesPerRowSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingWaterNumofTubesPerRowSizing.hh>.md before porting what uses it

**D305** (dependency <EnergyPlus/Autosizing/CoolingWaterflowSizing.hh>): What replaces <EnergyPlus/Autosizing/CoolingWaterflowSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-CoolingWaterflowSizing.hh>.md before porting what uses it

**D306** (dependency <EnergyPlus/Autosizing/HeatingWaterDesAirInletHumRatSizing.hh>): What replaces <EnergyPlus/Autosizing/HeatingWaterDesAirInletHumRatSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-HeatingWaterDesAirInletHumRatSizing.hh>.md before porting what uses it

**D307** (dependency <EnergyPlus/Autosizing/HeatingWaterDesAirInletTempSizing.hh>): What replaces <EnergyPlus/Autosizing/HeatingWaterDesAirInletTempSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-HeatingWaterDesAirInletTempSizing.hh>.md before porting what uses it

**D308** (dependency <EnergyPlus/Autosizing/HeatingWaterDesCoilLoadUsedForUASizing.hh>): What replaces <EnergyPlus/Autosizing/HeatingWaterDesCoilLoadUsedForUASizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-HeatingWaterDesCoilLoadUsedForUASizing.hh>.md before porting what uses it

**D309** (dependency <EnergyPlus/Autosizing/HeatingWaterDesCoilWaterVolFlowUsedForUASizing.hh>): What replaces <EnergyPlus/Autosizing/HeatingWaterDesCoilWaterVolFlowUsedForUASizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-HeatingWaterDesCoilWaterVolFlowUsedForUASizing.hh>.md before porting what uses it

**D310** (dependency <EnergyPlus/Autosizing/HeatingWaterflowSizing.hh>): What replaces <EnergyPlus/Autosizing/HeatingWaterflowSizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-HeatingWaterflowSizing.hh>.md before porting what uses it

**D311** (dependency <EnergyPlus/Autosizing/WaterHeatingCoilUASizing.hh>): What replaces <EnergyPlus/Autosizing/WaterHeatingCoilUASizing.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-WaterHeatingCoilUASizing.hh>.md before porting what uses it

**D312** (dependency <EnergyPlus/ConvectionConstants.hh>): What replaces <EnergyPlus/ConvectionConstants.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ConvectionConstants.hh>.md before porting what uses it

**D313** (dependency <EnergyPlus/DElightManagerF.hh>): What replaces <EnergyPlus/DElightManagerF.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DElightManagerF.hh>.md before porting what uses it

**D314** (dependency <EnergyPlus/DXFEarClipping.hh>): What replaces <EnergyPlus/DXFEarClipping.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DXFEarClipping.hh>.md before porting what uses it

**D315** (dependency <EnergyPlus/ExtendedHeatIndex.hh>): What replaces <EnergyPlus/ExtendedHeatIndex.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ExtendedHeatIndex.hh>.md before porting what uses it

**D316** (dependency <EnergyPlus/Geometry/Vector2D.hh>): What replaces <EnergyPlus/Geometry/Vector2D.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Geometry-Vector2D.hh>.md before porting what uses it

**D317** (dependency <EnergyPlus/GroundHeatExchangers/State.hh>): What replaces <EnergyPlus/GroundHeatExchangers/State.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundHeatExchangers-State.hh>.md before porting what uses it

**D318** (dependency <EnergyPlus/GroundHeatExchangers/Vertical.hh>): What replaces <EnergyPlus/GroundHeatExchangers/Vertical.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundHeatExchangers-Vertical.hh>.md before porting what uses it

**D319** (dependency <EnergyPlus/GroundTemperatureModeling/BaseGroundTemperatureModel.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/BaseGroundTemperatureModel.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-BaseGroundTemperatureModel.hh>.md before porting what uses it

**D320** (dependency <EnergyPlus/GroundTemperatureModeling/FiniteDifferenceGroundTemperatureModel.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/FiniteDifferenceGroundTemperatureModel.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-FiniteDifferenceGroundTemperatureModel.hh>.md before porting what uses it

**D321** (dependency <EnergyPlus/GroundTemperatureModeling/GroundTemperatureModelManager.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/GroundTemperatureModelManager.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-GroundTemperatureModelManager.hh>.md before porting what uses it

**D322** (dependency <EnergyPlus/HVACDuct.hh>): What replaces <EnergyPlus/HVACDuct.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HVACDuct.hh>.md before porting what uses it

**D323** (dependency <EnergyPlus/HeatBalanceKivaManager.hh>): What replaces <EnergyPlus/HeatBalanceKivaManager.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatBalanceKivaManager.hh>.md before porting what uses it

**D324** (dependency <EnergyPlus/HeatPumpWaterToWaterCOOLING.hh>): What replaces <EnergyPlus/HeatPumpWaterToWaterCOOLING.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatPumpWaterToWaterCOOLING.hh>.md before porting what uses it

**D325** (dependency <EnergyPlus/HeatPumpWaterToWaterHEATING.hh>): What replaces <EnergyPlus/HeatPumpWaterToWaterHEATING.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HeatPumpWaterToWaterHEATING.hh>.md before porting what uses it

**D326** (dependency <EnergyPlus/HybridEvapCoolingModel.hh>): What replaces <EnergyPlus/HybridEvapCoolingModel.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-HybridEvapCoolingModel.hh>.md before porting what uses it

**D327** (dependency <EnergyPlus/MatrixDataManager.hh>): What replaces <EnergyPlus/MatrixDataManager.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-MatrixDataManager.hh>.md before porting what uses it

**D328** (dependency <EnergyPlus/PCMThermalStorage.hh>): What replaces <EnergyPlus/PCMThermalStorage.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PCMThermalStorage.hh>.md before porting what uses it

**D329** (dependency <EnergyPlus/Plant/EquipAndOperations.hh>): What replaces <EnergyPlus/Plant/EquipAndOperations.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-EquipAndOperations.hh>.md before porting what uses it

**D330** (dependency <EnergyPlus/PlantComponent.hh>): What replaces <EnergyPlus/PlantComponent.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantComponent.hh>.md before porting what uses it

**D331** (dependency <EnergyPlus/PlantValves.hh>): What replaces <EnergyPlus/PlantValves.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PlantValves.hh>.md before porting what uses it

**D332** (dependency <EnergyPlus/PondGroundHeatExchanger.hh>): What replaces <EnergyPlus/PondGroundHeatExchanger.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PondGroundHeatExchanger.hh>.md before porting what uses it

**D333** (dependency <EnergyPlus/PythonHelpers.hh>): What replaces <EnergyPlus/PythonHelpers.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PythonHelpers.hh>.md before porting what uses it

**D334** (dependency <EnergyPlus/RootFinder.hh>): What replaces <EnergyPlus/RootFinder.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-RootFinder.hh>.md before porting what uses it

**D335** (dependency <EnergyPlus/TARCOGMain.hh>): What replaces <EnergyPlus/TARCOGMain.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TARCOGMain.hh>.md before porting what uses it

**D336** (dependency <EnergyPlus/ThermalISO15099Calc.hh>): What replaces <EnergyPlus/ThermalISO15099Calc.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ThermalISO15099Calc.hh>.md before porting what uses it

**D337** (dependency <EnergyPlus/Timer.hh>): What replaces <EnergyPlus/Timer.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Timer.hh>.md before porting what uses it

**D338** (dependency <EnergyPlus/fenv_missing.h>): What replaces <EnergyPlus/fenv_missing.h> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-fenv_missing.h>.md before porting what uses it

**D339** (dependency <FMI/main.h>): What replaces <FMI/main.h> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<FMI-main.h>.md before porting what uses it

**D340** (dependency <ObjexxFCL/random.hh>): What replaces <ObjexxFCL/random.hh> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-random.hh>.md before porting what uses it

**D341** (dependency <milo/dtoa.h>): What replaces <milo/dtoa.h> in Mojo (used by 3 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<milo-dtoa.h>.md before porting what uses it

**D342** (dependency <EnergyPlus/Autosizing/BaseSizerWithFanHeatInputs.hh>): What replaces <EnergyPlus/Autosizing/BaseSizerWithFanHeatInputs.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-BaseSizerWithFanHeatInputs.hh>.md before porting what uses it

**D343** (dependency <EnergyPlus/Autosizing/BaseSizerWithScalableInputs.hh>): What replaces <EnergyPlus/Autosizing/BaseSizerWithScalableInputs.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Autosizing-BaseSizerWithScalableInputs.hh>.md before porting what uses it

**D344** (dependency <EnergyPlus/Coils/CoilCoolingDXCurveFitOperatingMode.hh>): What replaces <EnergyPlus/Coils/CoilCoolingDXCurveFitOperatingMode.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Coils-CoilCoolingDXCurveFitOperatingMode.hh>.md before porting what uses it

**D345** (dependency <EnergyPlus/Coils/CoilCoolingDXCurveFitSpeed.hh>): What replaces <EnergyPlus/Coils/CoilCoolingDXCurveFitSpeed.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Coils-CoilCoolingDXCurveFitSpeed.hh>.md before porting what uses it

**D346** (dependency <EnergyPlus/DataConversions.hh>): What replaces <EnergyPlus/DataConversions.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataConversions.hh>.md before porting what uses it

**D347** (dependency <EnergyPlus/DataDElight.hh>): What replaces <EnergyPlus/DataDElight.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataDElight.hh>.md before porting what uses it

**D348** (dependency <EnergyPlus/DataHVACControllers.hh>): What replaces <EnergyPlus/DataHVACControllers.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataHVACControllers.hh>.md before porting what uses it

**D349** (dependency <EnergyPlus/FilledArray.hh>): What replaces <EnergyPlus/FilledArray.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-FilledArray.hh>.md before porting what uses it

**D350** (dependency <EnergyPlus/FromChars.hh>): What replaces <EnergyPlus/FromChars.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-FromChars.hh>.md before porting what uses it

**D351** (dependency <EnergyPlus/GeneratorDynamicsManager.hh>): What replaces <EnergyPlus/GeneratorDynamicsManager.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GeneratorDynamicsManager.hh>.md before porting what uses it

**D352** (dependency <EnergyPlus/GroundHeatExchangers/Base.hh>): What replaces <EnergyPlus/GroundHeatExchangers/Base.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundHeatExchangers-Base.hh>.md before porting what uses it

**D353** (dependency <EnergyPlus/GroundHeatExchangers/BoreholeArray.hh>): What replaces <EnergyPlus/GroundHeatExchangers/BoreholeArray.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundHeatExchangers-BoreholeArray.hh>.md before porting what uses it

**D354** (dependency <EnergyPlus/GroundHeatExchangers/BoreholeSingle.hh>): What replaces <EnergyPlus/GroundHeatExchangers/BoreholeSingle.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundHeatExchangers-BoreholeSingle.hh>.md before porting what uses it

**D355** (dependency <EnergyPlus/GroundHeatExchangers/Properties.hh>): What replaces <EnergyPlus/GroundHeatExchangers/Properties.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundHeatExchangers-Properties.hh>.md before porting what uses it

**D356** (dependency <EnergyPlus/GroundHeatExchangers/ResponseFactors.hh>): What replaces <EnergyPlus/GroundHeatExchangers/ResponseFactors.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundHeatExchangers-ResponseFactors.hh>.md before porting what uses it

**D357** (dependency <EnergyPlus/GroundHeatExchangers/Slinky.hh>): What replaces <EnergyPlus/GroundHeatExchangers/Slinky.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundHeatExchangers-Slinky.hh>.md before porting what uses it

**D358** (dependency <EnergyPlus/NonZoneEquipmentManager.hh>): What replaces <EnergyPlus/NonZoneEquipmentManager.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-NonZoneEquipmentManager.hh>.md before porting what uses it

**D359** (dependency <EnergyPlus/Plant/Branch.hh>): What replaces <EnergyPlus/Plant/Branch.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-Branch.hh>.md before porting what uses it

**D360** (dependency <EnergyPlus/Plant/Component.hh>): What replaces <EnergyPlus/Plant/Component.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-Component.hh>.md before porting what uses it

**D361** (dependency <EnergyPlus/Plant/Subcomponents.hh>): What replaces <EnergyPlus/Plant/Subcomponents.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-Subcomponents.hh>.md before porting what uses it

**D362** (dependency <EnergyPlus/PythonEngine.hh>): What replaces <EnergyPlus/PythonEngine.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PythonEngine.hh>.md before porting what uses it

**D363** (dependency <EnergyPlus/SizingAnalysisObjects.hh>): What replaces <EnergyPlus/SizingAnalysisObjects.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-SizingAnalysisObjects.hh>.md before porting what uses it

**D364** (dependency <EnergyPlus/TARCOGDeflection.hh>): What replaces <EnergyPlus/TARCOGDeflection.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-TARCOGDeflection.hh>.md before porting what uses it

**D365** (dependency <EnergyPlus/ThermalEN673Calc.hh>): What replaces <EnergyPlus/ThermalEN673Calc.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-ThermalEN673Calc.hh>.md before porting what uses it

**D366** (dependency <EnergyPlus/WindowManagerExteriorOptical.hh>): What replaces <EnergyPlus/WindowManagerExteriorOptical.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-WindowManagerExteriorOptical.hh>.md before porting what uses it

**D367** (dependency <EnergyPlus/api/EnergyPlusPgm.hh>): What replaces <EnergyPlus/api/EnergyPlusPgm.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-api-EnergyPlusPgm.hh>.md before porting what uses it

**D368** (dependency <ObjexxFCL/Array3D.hh>): What replaces <ObjexxFCL/Array3D.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array3D.hh>.md before porting what uses it

**D369** (dependency <ObjexxFCL/Optional.hh>): What replaces <ObjexxFCL/Optional.hh> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Optional.hh>.md before porting what uses it

**D370** (dependency <Python.h>): What replaces <Python.h> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<Python.h>.md before porting what uses it

**D371** (dependency <WCETarcog.hpp>): What replaces <WCETarcog.hpp> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<WCETarcog.hpp>.md before porting what uses it

**D372** (dependency <windows.h>): What replaces <windows.h> in Mojo (used by 2 units): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<windows.h>.md before porting what uses it

**D373** (dependency <../third_party/ssc/ssc/sscapi.h>): What replaces <../third_party/ssc/ssc/sscapi.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<..-third_party-ssc-ssc-sscapi.h>.md before porting what uses it

**D374** (dependency <BCVTB/utilSocket.h>): What replaces <BCVTB/utilSocket.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<BCVTB-utilSocket.h>.md before porting what uses it

**D375** (dependency <BCVTB/utilXml.h>): What replaces <BCVTB/utilXml.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<BCVTB-utilXml.h>.md before porting what uses it

**D376** (dependency <DElightManagerC.h>): What replaces <DElightManagerC.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<DElightManagerC.h>.md before porting what uses it

**D377** (dependency <EnergyPlus/Coils/CoilCoolingDXAshrae205Performance.hh>): What replaces <EnergyPlus/Coils/CoilCoolingDXAshrae205Performance.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Coils-CoilCoolingDXAshrae205Performance.hh>.md before porting what uses it

**D378** (dependency <EnergyPlus/DataRootFinder.hh>): What replaces <EnergyPlus/DataRootFinder.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataRootFinder.hh>.md before porting what uses it

**D379** (dependency <EnergyPlus/DataTimings.hh>): What replaces <EnergyPlus/DataTimings.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-DataTimings.hh>.md before porting what uses it

**D380** (dependency <EnergyPlus/GroundTemperatureModeling/KusudaAchenbachGroundTemperatureModel.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/KusudaAchenbachGroundTemperatureModel.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-KusudaAchenbachGroundTemperatureModel.hh>.md before porting what uses it

**D381** (dependency <EnergyPlus/GroundTemperatureModeling/SiteBuildingSurfaceGroundTemperatures.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/SiteBuildingSurfaceGroundTemperatures.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-SiteBuildingSurfaceGroundTemperatures.hh>.md before porting what uses it

**D382** (dependency <EnergyPlus/GroundTemperatureModeling/SiteDeepGroundTemperatures.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/SiteDeepGroundTemperatures.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-SiteDeepGroundTemperatures.hh>.md before porting what uses it

**D383** (dependency <EnergyPlus/GroundTemperatureModeling/SiteFCFactorMethodGroundTemperatures.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/SiteFCFactorMethodGroundTemperatures.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-SiteFCFactorMethodGroundTemperatures.hh>.md before porting what uses it

**D384** (dependency <EnergyPlus/GroundTemperatureModeling/SiteShallowGroundTemperatures.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/SiteShallowGroundTemperatures.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-SiteShallowGroundTemperatures.hh>.md before porting what uses it

**D385** (dependency <EnergyPlus/GroundTemperatureModeling/XingGroundTemperatureModel.hh>): What replaces <EnergyPlus/GroundTemperatureModeling/XingGroundTemperatureModel.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-GroundTemperatureModeling-XingGroundTemperatureModel.hh>.md before porting what uses it

**D386** (dependency <EnergyPlus/InputProcessing/DataStorage.hh>): What replaces <EnergyPlus/InputProcessing/DataStorage.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-InputProcessing-DataStorage.hh>.md before porting what uses it

**D387** (dependency <EnergyPlus/Plant/CallingOrder.hh>): What replaces <EnergyPlus/Plant/CallingOrder.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-CallingOrder.hh>.md before porting what uses it

**D388** (dependency <EnergyPlus/Plant/Connection.hh>): What replaces <EnergyPlus/Plant/Connection.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-Connection.hh>.md before porting what uses it

**D389** (dependency <EnergyPlus/Plant/Loop.hh>): What replaces <EnergyPlus/Plant/Loop.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-Loop.hh>.md before porting what uses it

**D390** (dependency <EnergyPlus/Plant/LoopSide.hh>): What replaces <EnergyPlus/Plant/LoopSide.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-LoopSide.hh>.md before porting what uses it

**D391** (dependency <EnergyPlus/Plant/ReportBranchData.hh>): What replaces <EnergyPlus/Plant/ReportBranchData.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-ReportBranchData.hh>.md before porting what uses it

**D392** (dependency <EnergyPlus/Plant/ReportCompData.hh>): What replaces <EnergyPlus/Plant/ReportCompData.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-ReportCompData.hh>.md before porting what uses it

**D393** (dependency <EnergyPlus/Plant/ReportLoopData.hh>): What replaces <EnergyPlus/Plant/ReportLoopData.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Plant-ReportLoopData.hh>.md before porting what uses it

**D394** (dependency <EnergyPlus/Platform.hh>): What replaces <EnergyPlus/Platform.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-Platform.hh>.md before porting what uses it

**D395** (dependency <EnergyPlus/PsychCacheData.hh>): What replaces <EnergyPlus/PsychCacheData.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-PsychCacheData.hh>.md before porting what uses it

**D396** (dependency <EnergyPlus/api/TypeDefs.h>): What replaces <EnergyPlus/api/TypeDefs.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-api-TypeDefs.h>.md before porting what uses it

**D397** (dependency <EnergyPlus/api/autosizing.h>): What replaces <EnergyPlus/api/autosizing.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-api-autosizing.h>.md before porting what uses it

**D398** (dependency <EnergyPlus/api/func.h>): What replaces <EnergyPlus/api/func.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-api-func.h>.md before porting what uses it

**D399** (dependency <EnergyPlus/api/runtime.h>): What replaces <EnergyPlus/api/runtime.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-api-runtime.h>.md before porting what uses it

**D400** (dependency <EnergyPlus/api/state.h>): What replaces <EnergyPlus/api/state.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<EnergyPlus-api-state.h>.md before porting what uses it

**D401** (dependency <ObjexxFCL/Array1.fwd.hh>): What replaces <ObjexxFCL/Array1.fwd.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array1.fwd.hh>.md before porting what uses it

**D402** (dependency <ObjexxFCL/Array1.hh>): What replaces <ObjexxFCL/Array1.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array1.hh>.md before porting what uses it

**D403** (dependency <ObjexxFCL/Array1D.fwd.hh>): What replaces <ObjexxFCL/Array1D.fwd.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array1D.fwd.hh>.md before porting what uses it

**D404** (dependency <ObjexxFCL/Array2.fwd.hh>): What replaces <ObjexxFCL/Array2.fwd.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array2.fwd.hh>.md before porting what uses it

**D405** (dependency <ObjexxFCL/Array2D.fwd.hh>): What replaces <ObjexxFCL/Array2D.fwd.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array2D.fwd.hh>.md before porting what uses it

**D406** (dependency <ObjexxFCL/Array3D.fwd.hh>): What replaces <ObjexxFCL/Array3D.fwd.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Array3D.fwd.hh>.md before porting what uses it

**D407** (dependency <ObjexxFCL/Omit.hh>): What replaces <ObjexxFCL/Omit.hh> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<ObjexxFCL-Omit.hh>.md before porting what uses it

**D408** (dependency <Shlwapi.h>): What replaces <Shlwapi.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<Shlwapi.h>.md before porting what uses it

**D409** (dependency <WCECommon.hpp>): What replaces <WCECommon.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<WCECommon.hpp>.md before porting what uses it

**D410** (dependency <WCESingleLayerOptics.hpp>): What replaces <WCESingleLayerOptics.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<WCESingleLayerOptics.hpp>.md before porting what uses it

**D411** (dependency <Windows.h>): What replaces <Windows.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<Windows.h>.md before porting what uses it

**D412** (dependency <direct.h>): What replaces <direct.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<direct.h>.md before porting what uses it

**D413** (dependency <experimental/filesystem>): What replaces <experimental/filesystem> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<experimental-filesystem>.md before porting what uses it

**D414** (dependency <libgroundplot/GroundPlot.hpp>): What replaces <libgroundplot/GroundPlot.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<libgroundplot-GroundPlot.hpp>.md before porting what uses it

**D415** (dependency <libkiva/Errors.hpp>): What replaces <libkiva/Errors.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<libkiva-Errors.hpp>.md before porting what uses it

**D416** (dependency <mach-o/dyld.h>): What replaces <mach-o/dyld.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<mach-o-dyld.h>.md before porting what uses it

**D417** (dependency <milo/itoa.h>): What replaces <milo/itoa.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<milo-itoa.h>.md before porting what uses it

**D418** (dependency <omp.h>): What replaces <omp.h> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<omp.h>.md before porting what uses it

**D419** (dependency <valijson/adapters/nlohmann_json_adapter.hpp>): What replaces <valijson/adapters/nlohmann_json_adapter.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<valijson-adapters-nlohmann_json_adapter.hpp>.md before porting what uses it

**D420** (dependency <valijson/schema.hpp>): What replaces <valijson/schema.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<valijson-schema.hpp>.md before porting what uses it

**D421** (dependency <valijson/schema_parser.hpp>): What replaces <valijson/schema_parser.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<valijson-schema_parser.hpp>.md before porting what uses it

**D422** (dependency <valijson/utils/nlohmann_json_utils.hpp>): What replaces <valijson/utils/nlohmann_json_utils.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<valijson-utils-nlohmann_json_utils.hpp>.md before porting what uses it

**D423** (dependency <valijson/validator.hpp>): What replaces <valijson/validator.hpp> in Mojo (used by 1 unit): a stdlib module, a pixi package or a Python module?

> Research it against primary sources into mojo/research/<valijson-validator.hpp>.md before porting what uses it

**D424** (dependency <sys/wait.h>): <sys/wait.h> maps to std.subprocess only in part (used by 1 unit; `run` captures stdout only: exit status and stdin go through `external_call` (fork, execvp, waitpid), as the front door's original.mojo does). Use it?

> Use std.subprocess, and record cases for the behavior it does not cover

