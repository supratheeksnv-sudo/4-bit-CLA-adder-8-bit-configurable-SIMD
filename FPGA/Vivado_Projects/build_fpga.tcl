# Supratheek-2025102064 : build one FPGA design from scratch (Vivado 2019.2, Boolean board xc7s50csga324-1)
#   cd FPGA/Vivado_Projects
#   vivado -mode batch -source build_fpga.tcl -tclargs cla4      (or simd8)    -- or double-click build_all.bat
# Creates FPGA/Vivado_Projects/<design>_fpga/<design>_fpga.xpr, runs synthesis, implementation and bitstream,
# and copies the .bit + main reports to FPGA/Bitstreams/<design>/. Sources are used in place from Verilog/RTL,
# FPGA/Board_Code and FPGA/Constraints; "Run Simulation" in the GUI runs the behavioural testbench.

set design [lindex $argv 0]
if {$design ne "cla4" && $design ne "simd8"} { error "usage: -tclargs cla4 | simd8" }

set here [file normalize [file dirname [info script]]]
set repo [file normalize "$here/../.."]
set rtl "$repo/Verilog/RTL" ; set tb "$repo/Verilog/Testbenches" ; set brd "$repo/FPGA/Board_Code"

set common [list "$brd/board_ctrl.v" "$brd/hex_display.v" "$brd/hdmi_roll_scope.v" "$brd/hdmi_tx.v" "$brd/tmds_enc.v"]
if {$design eq "cla4"} {
    set top  fpga_cla4_hdmi_top
    set srcs [list "$rtl/cla4_gate.v" "$rtl/dff.v" "$rtl/cla4_system.v" "$brd/fpga_cla4_hdmi_top.v"]
    set sims [list "$rtl/cla4_behav.v" "$tb/tb_cla4_behav.v"]
    set simtop tb_cla4_behav
} else {
    set top  fpga_simd8_hdmi_top
    set srcs [list "$rtl/cla4_gate.v" "$rtl/dff.v" "$rtl/simd8_gate.v" "$rtl/simd8_system.v" "$brd/fpga_simd8_hdmi_top.v"]
    set sims [list "$rtl/cla4_behav.v" "$rtl/simd8_behav.v" "$tb/tb_simd8_behav.v"]
    set simtop tb_simd8_behav
}
set xdc "$repo/FPGA/Constraints/$top.xdc"

create_project -force ${design}_fpga "$here/${design}_fpga" -part xc7s50csga324-1
set_property target_language Verilog [current_project]
add_files -norecurse [concat $srcs $common]
add_files -fileset constrs_1 -norecurse [list $xdc]
set_property top $top [get_filesets sources_1]
add_files -fileset sim_1 -norecurse $sims
set_property top $simtop [get_filesets sim_1]
update_compile_order -fileset sources_1

launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { error "synthesis failed" }
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "implementation failed" }

set impl "$here/${design}_fpga/${design}_fpga.runs/impl_1"
set out  "$repo/FPGA/Bitstreams/$design"
file mkdir $out
file copy -force "$impl/$top.bit" $out
foreach r {timing_summary_routed utilization_placed power_routed drc_routed methodology_drc_routed io_placed} {
    if {[file exists "$impl/${top}_$r.rpt"]} { file copy -force "$impl/${top}_$r.rpt" $out }
}
puts "BUILD DONE: $design -> $out/$top.bit"
