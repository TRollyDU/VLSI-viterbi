create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {23.880 0.000 25.480 30.04}
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {38.140 0.000 39.740 21.750}
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {63.440 21.290 65.040 21.750}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {2.600 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {24.680 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {38.940 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {64.240 32.550}
create_shape -net VDD -layer met5 -shape stripe -status fixed -rect {1.800 31.750 65.040 33.350}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {52.740 8.150}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {64.240 8.150}
create_shape -net VDD -layer met5 -shape stripe -status fixed -rect {51.940 7.350 65.040 8.950}
create_pg_pin -name VDD -net VDD -geometry {met4 24.380 5.0 24.980 6.0}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {27.080 4.370 28.680 30.04}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {41.340 4.370 42.940 21.750}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {66.640 21.290 68.240 21.750}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {5.800 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {27.880 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {42.140 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {67.440 39.260}
create_shape -net VSS -layer met5 -shape stripe -status fixed -rect {5.000 38.460 68.240 40.060}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {55.940 14.860}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {67.440 14.860}
create_shape -net VSS -layer met5 -shape stripe -status fixed -rect {55.140 14.060 68.240 15.660}
create_pg_pin -name VSS -net VSS -geometry {met4 27.580 5.0 28.180 6.0}
