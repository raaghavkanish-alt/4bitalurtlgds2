read_lef sky130hd.tlef
read_lef sky130_fd_sc_hd.lef
read_liberty sky130_fd_sc_hd__tt_025C_1v80.lib
read_verilog alu_synth.v
link_design alu

initialize_floorplan \
  -die_area "0 0 50 50" \
  -core_area "5 5 45 45" \
  -site unithd
make_tracks li1 -x_offset 0.23 -x_pitch 0.46 -y_offset 0.17 -y_pitch 0.34
make_tracks met1 -x_offset 0.17 -x_pitch 0.34 -y_offset 0.17 -y_pitch 0.34
make_tracks met2 -x_offset 0.23 -x_pitch 0.46 -y_offset 0.23 -y_pitch 0.46
make_tracks met3 -x_offset 0.34 -x_pitch 0.68 -y_offset 0.34 -y_pitch 0.68
make_tracks met4 -x_offset 0.46 -x_pitch 0.92 -y_offset 0.46 -y_pitch 0.92
make_tracks met5 -x_offset 1.70 -x_pitch 3.40 -y_offset 1.70 -y_pitch 3.40

place_pins -hor_layers met3 -ver_layers met2
global_placement -density 0.7
detailed_placement
set_wire_rc -layer met2
estimate_parasitics -placement

global_route -guide_file alu.guide
detailed_route -output_drc alu_drc.rpt -output_maze alu_maze.log

write_def alu_routed.def

report_checks -path_delay min_max
report_wns
report_tns
