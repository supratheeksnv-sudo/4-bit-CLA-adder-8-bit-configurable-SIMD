#!/bin/bash
# Supratheek-2025102064 : Verilog simulations (Icarus Verilog, WSL / Linux)
#   bash Verilog/Scripts/run_sim.sh            (add --fpga for the ~2 min check of both FPGA top modules)
# Results: Verilog/Simulation_Logs/<test>.log   Verilog/Waveforms/vcd/<test>.vcd
# Figures: python Verilog/Scripts/make_waveforms.py
cd "$(dirname "$0")/.." || exit 1
mkdir -p build Simulation_Logs Waveforms/vcd
cd Waveforms/vcd || exit 1        # the testbenches write their .vcd into the current folder
R=../../RTL ; T=../../Testbenches ; B=../../../FPGA/Board_Code ; L=../../Simulation_Logs

run () {
    name=$1; shift
    if ! iverilog -g2005 -Wall -o "../../build/$name.vvp" "$@" > "$L/$name.compile.log" 2>&1; then
        echo "COMPILE FAILED: $name"; cat "$L/$name.compile.log"; return
    fi
    [ -s "$L/$name.compile.log" ] || rm -f "$L/$name.compile.log"
    vvp -n "../../build/$name.vvp" | grep -v '^VCD info' > "$L/$name.log"
    printf '%-18s %s\n' "$name" "$(grep -E 'PASSED|FAILED' "$L/$name.log" | tail -1)"
}

run tb_cla4_behav   "$R/cla4_behav.v" "$R/cla4_gate.v" "$T/tb_cla4_behav.v"
run tb_simd8_behav  "$R/cla4_behav.v" "$R/simd8_behav.v" "$R/cla4_gate.v" "$R/simd8_gate.v" "$T/tb_simd8_behav.v"
run tb_cla4         "$R/cla4_gate.v" "$R/dff.v" "$R/cla4_system.v" "$T/tb_cla4.v"
run tb_cla4_system  "$R/cla4_gate.v" "$R/dff.v" "$R/cla4_system.v" "$T/tb_cla4_system.v"
run tb_dff          "$R/dff.v" "$T/tb_dff.v"
run tb_simd8_system "$R/cla4_gate.v" "$R/dff.v" "$R/simd8_gate.v" "$R/simd8_system.v" "$T/tb_simd8_system.v"
if [ "${1:-}" = "--fpga" ]; then
    run tb_fpga_tops "$T/xil_stubs.v" "$R/cla4_gate.v" "$R/dff.v" "$R/cla4_system.v" "$R/simd8_gate.v" \
        "$R/simd8_system.v" "$B/board_ctrl.v" "$B/hex_display.v" "$B/hdmi_roll_scope.v" "$B/hdmi_tx.v" \
        "$B/tmds_enc.v" "$B/fpga_cla4_hdmi_top.v" "$B/fpga_simd8_hdmi_top.v" "$T/tb_fpga_tops.v"
fi
