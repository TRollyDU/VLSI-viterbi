create_floorplan -no_snap_to_grid -site CoreSite -die_size {33.580 21.160 0.000 0.23 0 0.23}
place_inst {g731__4733} 0.000 0.230 r180 -fixed
place_inst {g733__9315} 3.680 0.230 mx -fixed
place_inst {g710__5526} 7.360 0.230 mx -fixed
place_inst {g730__7482} 14.720 0.230 mx -fixed
place_inst {g714__3680} 18.400 0.230 r180 -fixed
place_inst {g718__2802} 25.760 0.230 mx -fixed
create_inst -physical -name FILL_0_72 -base_cell FILL1 -location {33.120 0.230} -orient mx -place_status fixed
place_inst {g726__8246} 0.000 4.370 my -fixed
place_inst {g736} 1.840 4.370 r0 -fixed
place_inst {g706__4319} 3.220 4.370 my -fixed
place_inst {g725__6131} 10.580 4.370 r0 -fixed
place_inst {g722__5122} 17.940 4.370 r0 -fixed
place_inst {result_o_reg[4]} 25.300 4.370 r0 -fixed
place_inst {result_o_reg[0]} 0.000 8.510 mx -fixed
place_inst {g729__5115} 8.280 8.510 r180 -fixed
place_inst {g728__1881} 11.040 8.510 r180 -fixed
place_inst {g737} 13.800 8.510 mx -fixed
place_inst {g734__2883} 15.180 8.510 mx -fixed
place_inst {g735__9945} 17.020 8.510 mx -fixed
place_inst {g732__6161} 18.860 8.510 mx -fixed
place_inst {g713__6783} 22.540 8.510 mx -fixed
place_inst {result_o_reg[3]} 25.300 8.510 mx -fixed
place_inst {result_o_reg[1]} 0.000 12.650 r0 -fixed
place_inst {g701__2398} 8.280 12.650 my -fixed
place_inst {g705__6260} 10.120 12.650 r0 -fixed
place_inst {g708} 12.880 12.650 r0 -fixed
place_inst {g709__8428} 14.260 12.650 r0 -fixed
place_inst {g720} 17.020 12.650 r0 -fixed
place_inst {g712} 18.400 12.650 r0 -fixed
place_inst {result_o_reg[2]} 19.780 12.650 r0 -fixed
place_inst {g717__1617} 28.060 12.650 r0 -fixed
place_inst {g716} 30.820 12.650 r0 -fixed
create_inst -physical -name FILL_3_70 -base_cell FILL2 -location {32.200 12.650} -orient r0 -place_status fixed
create_inst -physical -name FILL_3_72 -base_cell FILL1 -location {33.120 12.650} -orient r0 -place_status fixed
place_inst {g727__7098} 0.000 16.790 r180 -fixed
place_inst {result_o_reg[7]} 1.840 16.790 mx -fixed
place_inst {g702__5107} 10.120 16.790 mx -fixed
place_inst {result_o_reg[6]} 12.880 16.790 mx -fixed
place_inst {g704} 21.160 16.790 r180 -fixed
place_inst {result_o_reg[5]} 22.540 16.790 mx -fixed
place_inst {g721__1705} 30.820 16.790 mx -fixed
set_db assign_pins_edit_in_batch true
edit_pin -pin {clk} -assign {0.000 5.445} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {rst_n} -assign {0.000 7.163} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {finish_i} -assign {0.000 8.881} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {winner_i[1]} -assign {0.000 10.599} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {winner_i[0]} -assign {0.000 12.316} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {history_s0_i[5]} -assign {0.000 14.035} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {history_s0_i[4]} -assign {25.679 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s0_i[3]} -assign {24.099 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s0_i[2]} -assign {22.519 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s0_i[1]} -assign {20.938 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s0_i[0]} -assign {19.358 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s1_i[5]} -assign {17.777 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s1_i[4]} -assign {16.197 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s1_i[3]} -assign {14.617 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s1_i[2]} -assign {13.037 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s1_i[1]} -assign {11.457 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s1_i[0]} -assign {9.877 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s2_i[5]} -assign {8.296 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s2_i[4]} -assign {33.580 15.753} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {history_s2_i[3]} -assign {33.580 14.035} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {history_s2_i[2]} -assign {33.580 12.316} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {history_s2_i[1]} -assign {33.580 10.599} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {history_s2_i[0]} -assign {33.580 8.881} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {history_s3_i[5]} -assign {33.580 7.163} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {history_s3_i[4]} -assign {7.111 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s3_i[3]} -assign {8.691 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s3_i[2]} -assign {10.271 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s3_i[1]} -assign {11.852 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {history_s3_i[0]} -assign {13.432 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_o[7]} -assign {15.012 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_o[6]} -assign {16.593 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_o[5]} -assign {18.173 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_o[4]} -assign {19.753 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_o[3]} -assign {21.333 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_o[2]} -assign {22.913 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_o[1]} -assign {24.493 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_o[0]} -assign {26.074 21.160} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {result_west_ck} -assign {0.000 2} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
set_db assign_pins_edit_in_batch false
