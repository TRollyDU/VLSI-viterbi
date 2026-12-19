create_floorplan -no_snap_to_grid -site CoreSite -die_size {18.400 17.020 0.460 0.23 0 0.23}
place_inst {current_state_reg[2]} 0.460 0.230 mx -fixed
place_inst {current_state_reg[3]} 8.740 0.230 mx -fixed
place_inst {g424} 17.020 0.230 mx -fixed
place_inst {current_state_reg[0]} 0.460 4.370 r0 -fixed
place_inst {current_state_reg[1]} 8.740 4.370 r0 -fixed
place_inst {g421} 17.020 4.370 r0 -fixed
place_inst {g414__6783} 0.460 8.510 mx -fixed
place_inst {g418__3680} 4.140 8.510 mx -fixed
place_inst {g413__2398} 7.360 8.510 mx -fixed
place_inst {g417__6260} 10.120 8.510 mx -fixed
place_inst {g423__4319} 12.880 8.510 mx -fixed
place_inst {g429} 15.640 8.510 mx -fixed
place_inst {g430} 17.020 8.510 mx -fixed
place_inst {g412__5107} 0.460 12.650 r0 -fixed
place_inst {g420__8428} 2.760 12.650 r0 -fixed
place_inst {g422__5526} 5.060 12.650 r0 -fixed
place_inst {g419__1617} 7.360 12.650 r0 -fixed
place_inst {g425__2802} 9.660 12.650 r0 -fixed
place_inst {g426__1705} 11.960 12.650 r0 -fixed
place_inst {g428__5122} 14.260 12.650 r0 -fixed
place_inst {g427__8246} 16.560 12.650 r0 -fixed
set_db assign_pins_edit_in_batch true
edit_pin -pin {clk} -assign {0.000 7.143} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {rst_n} -assign {0.000 8.525} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {start} -assign {9.568 0.000} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
edit_pin -pin {ready} -assign {18.400 11.289} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {step_en} -assign {18.400 9.906} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {sample_en} -assign {18.400 8.525} -layer met3 -pin_depth 0.34 -pin_width 0.32 -snap track -fixed_pin true
edit_pin -pin {finish_en} -assign {6.624 17.020} -layer met2 -pin_depth 0.34 -pin_width 0.16 -snap track -fixed_pin true
set_db assign_pins_edit_in_batch false
