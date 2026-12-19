create_floorplan -no_snap_to_grid -site CoreSite -die_size {11.040 17.020 0.000 0.23 0 0.23}
place_inst {reset_ins/sync_n_reg} 0.000 0.230 mx -fixed
place_inst {g37__2398} 9.200 0.230 mx -fixed
place_inst {reset_ins/meta_n_reg} 0.000 4.370 r0 -fixed
place_inst {g39__5107} 8.280 12.650 r0 -fixed
place_inst {core_done_reg} 0.000 8.510 mx -fixed
place_inst {g40__6260} 8.280 8.510 mx -fixed
place_inst {core_reset_n_o_reg} 0.000 12.650 r0 -fixed
create_inst -physical -name FILL_1_20 -base_cell FILL4 -location {9.200 4.370} -orient r0 -place_status fixed
create_inst -physical -name FILL_3_23 -base_cell FILL1 -location {10.580 12.650} -orient r0 -place_status fixed
set_db assign_pins_edit_in_batch true
edit_pin -pin {clk} -assign {0.000 6.682} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {rst_n} -assign {0.000 8.064} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {enable_i} -assign {0.000 9.446} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {ready_i} -assign {6.900 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {finish_i} -assign {5.060 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {start_o} -assign {11.040 9.906} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {core_reset_n_o} -assign {11.040 8.525} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {done_o} -assign {5.520 17.020} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
set_db assign_pins_edit_in_batch false
