create_floorplan -no_snap_to_grid -site CoreSite -die_size {25.300 46.00 0.46 0.23 0 0.23}
place_inst {decision_s3_reg[5]} 0.460 0.230 r180 -fixed
place_inst {decision_s1_reg[1]} 8.740 0.230 mx -fixed
place_inst {g585__4319} 17.020 0.230 mx -fixed
place_inst {g574__2398} 21.160 0.230 r180 -fixed
place_inst {g569} 0.460 4.370 my -fixed
place_inst {decision_s1_reg[0]} 1.840 4.370 my -fixed
place_inst {g576__2802} 10.120 4.370 my -fixed
place_inst {g570} 14.260 4.370 my -fixed
place_inst {decision_s1_reg[2]} 15.640 4.370 r0 -fixed
place_inst {g568} 23.920 4.370 my -fixed
place_inst {decision_s3_reg[1]} 0.460 8.510 r180 -fixed
place_inst {g575__6783} 8.740 8.510 r180 -fixed
place_inst {g584__5122} 12.880 8.510 mx -fixed
place_inst {g588__5107} 17.020 8.510 r180 -fixed
place_inst {g571__1617} 21.160 8.510 mx -fixed
place_inst {decision_s3_reg[0]} 0.460 12.650 my -fixed
place_inst {g578} 8.740 12.650 my -fixed
place_inst {decision_s0_reg[0]} 10.120 12.650 r0 -fixed
place_inst {g583__1705} 18.400 12.650 r0 -fixed
place_inst {g565} 22.540 12.650 my -fixed
place_inst {g582} 23.920 12.650 r0 -fixed
place_inst {decision_s1_reg[4]} 0.460 16.790 r180 -fixed
place_inst {decision_s0_reg[1]} 8.740 16.790 r180 -fixed
place_inst {decision_s1_reg[3]} 17.020 16.790 r180 -fixed
place_inst {decision_s2_reg[1]} 0.460 20.930 my -fixed
place_inst {decision_s2_reg[5]} 8.740 20.930 my -fixed
place_inst {g586__6260} 17.020 20.930 my -fixed
place_inst {g614__7482} 21.160 20.930 my -fixed
place_inst {g613__7410} 23.460 20.930 my -fixed
place_inst {g579} 0.460 25.070 r180 -fixed
place_inst {g587__5526} 1.840 25.070 r180 -fixed
place_inst {decision_s0_reg[2]} 5.980 25.070 mx -fixed
place_inst {g577} 14.260 25.070 r180 -fixed
place_inst {g580} 15.640 25.070 mx -fixed
place_inst {decision_s0_reg[3]} 17.020 25.070 mx -fixed
place_inst {g581} 0.460 29.210 my -fixed
place_inst {decision_s2_reg[0]} 1.840 29.210 my -fixed
place_inst {decision_s2_reg[3]} 10.120 29.210 r0 -fixed
place_inst {g573__8428} 18.400 29.210 r0 -fixed
place_inst {FE_OFC0_n_33} 22.540 29.210 my -fixed
create_inst -physical -name FILL_7_54 -base_cell FILL1 -location {24.840 29.210} -orient r0 -place_status fixed
place_inst {decision_s3_reg[2]} 0.460 33.350 r180 -fixed
place_inst {decision_s0_reg[4]} 8.740 33.350 r180 -fixed
place_inst {g567} 17.020 33.350 r180 -fixed
place_inst {g572__3680} 18.400 33.350 mx -fixed
place_inst {g566} 22.540 33.350 mx -fixed
place_inst {g615} 23.920 33.350 mx -fixed
place_inst {decision_s2_reg[2]} 0.460 37.490 my -fixed
place_inst {decision_s3_reg[4]} 8.740 37.490 my -fixed
place_inst {decision_s1_reg[5]} 17.020 37.490 r0 -fixed
place_inst {decision_s3_reg[3]} 0.460 41.630 r180 -fixed
place_inst {decision_s2_reg[4]} 8.740 41.630 r180 -fixed
place_inst {decision_s0_reg[5]} 17.020 41.630 mx -fixed
set_db assign_pins_edit_in_batch true
edit_pin -pin {clk} -assign {0.000 14.515} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {load} -assign {0.000 16.291} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {update} -assign {0.000 18.068} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {data_i[11]} -assign {0.000 19.845} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {data_i[10]} -assign {0.000 21.621} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {data_i[9]} -assign {0.000 23.398} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {data_i[8]} -assign {0.000 25.174} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {data_i[7]} -assign {0.000 26.951} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {data_i[6]} -assign {0.000 28.728} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {data_i[5]} -assign {0.000 30.505} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {data_i[4]} -assign {18.462 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {data_i[3]} -assign {17.095 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {data_i[2]} -assign {15.727 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {data_i[1]} -assign {14.360 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {data_i[0]} -assign {12.992 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decisions_i[3]} -assign {11.625 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decisions_i[2]} -assign {10.257 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decisions_i[1]} -assign {8.889 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decisions_i[0]} -assign {7.522 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {pair_bits_o[1]} -assign {25.300 34.058} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {pair_bits_o[0]} -assign {25.300 32.282} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s0[5]} -assign {25.300 30.505} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s0[4]} -assign {25.300 28.728} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s0[3]} -assign {25.300 26.951} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s0[2]} -assign {25.300 25.174} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s0[1]} -assign {25.300 23.398} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s0[0]} -assign {25.300 21.621} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s1[5]} -assign {25.300 19.845} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s1[4]} -assign {25.300 18.068} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s1[3]} -assign {25.300 16.291} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s1[2]} -assign {25.300 14.515} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s1[1]} -assign {25.300 12.739} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {decision_s1[0]} -assign {4.103 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s2[5]} -assign {5.470 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s2[4]} -assign {6.838 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s2[3]} -assign {8.205 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s2[2]} -assign {9.573 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s2[1]} -assign {10.940 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s2[0]} -assign {12.308 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s3[5]} -assign {13.675 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s3[4]} -assign {15.043 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s3[3]} -assign {16.411 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s3[2]} -assign {17.778 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s3[1]} -assign {19.146 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {decision_s3[0]} -assign {20.513 46.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {shift_ck} -assign {0.000 1.835} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {shift_east_ck} -assign {0.000 3.670} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
set_db assign_pins_edit_in_batch false
