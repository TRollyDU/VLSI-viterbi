create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {1.800 0.000 3.400 29.640}
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {17.440 0.000 19.040 21.750}
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {42.740 21.290 44.340 21.750}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {2.600 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {18.240 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {43.540 32.550}
create_shape -net VDD -layer met5 -shape stripe -status fixed -rect {1.800 31.750 44.340 33.350}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {32.040 8.150}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {43.540 8.150}
create_shape -net VDD -layer met5 -shape stripe -status fixed -rect {31.240 7.350 44.340 8.950}
create_pg_pin -name VDD -net VDD -geometry {met4 2.300 5.0 2.900 6.0}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {5.000 4.370 6.600 29.640}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {20.640 4.370 22.240 21.750}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {45.940 21.290 47.540 21.750}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {5.800 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {21.440 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {46.740 39.260}
create_shape -net VSS -layer met5 -shape stripe -status fixed -rect {5.000 38.460 47.540 40.060}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {35.240 14.860}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {46.740 14.860}
create_shape -net VSS -layer met5 -shape stripe -status fixed -rect {34.440 14.060 47.540 15.660}
create_pg_pin -name VSS -net VSS -geometry {met4 5.500 5.0 6.100 6.0}
