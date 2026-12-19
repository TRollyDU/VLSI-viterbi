namespace eval ::IMEX {}
set r ..
set b viterbi_top
set ::IMEX::dataVar ../pdk
set ::IMEX::libVar $::IMEX::dataVar
foreach {c file} {ss sky130_ss_1.62_125_nldm.lib tt sky130_tt_1.8_25_nldm.lib ff sky130_ff_1.98_0_nldm.lib} {
 create_library_set -name $c -timing [list $::IMEX::libVar/lib/$file ../../blocks/aspx0/${c}_view.lib ../../blocks/aspd1/${c}_view.lib ../../blocks/aspl2/${c}_view.lib ../../blocks/aspn3/${c}_view.lib ../../blocks/aspd5/${c}_view.lib ../../blocks/aspi5/${c}_view.lib]
 create_timing_condition -name ${c}_tc -library_sets [list $c]
}
create_rc_corner -name rc -pre_route_res 1 -post_route_res 1 -pre_route_cap 1 -post_route_cap 1 -post_route_cross_cap 1 -qrc_tech ../pdk/qrc/qrcTechFile_RCgen
foreach c {ss tt ff} {create_delay_corner -name ${c}_dc -timing_condition ${c}_tc -rc_corner rc}
create_constraint_mode -name cons -sdc_files [list top.sdc]
foreach c {ss tt ff} {create_analysis_view -name ${c}_view -constraint_mode cons -delay_corner ${c}_dc}
set_analysis_view -setup {ss_view tt_view} -hold ff_view
