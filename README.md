# 4-Bit CLA & 8-Bit SIMD-Reconfigurable Adder (TSMC 180 nm & FPGA)

VLSI Design course project, IIIT Hyderabad, Monsoon 2026 — **SNV Supratheek (2025102064)**.

A registered 4-bit carry look-ahead adder and an 8-bit SIMD-reconfigurable adder, designed transistor by
transistor in TSMC 180 nm (V<sub>DD</sub> = 1.8 V, λ = 0.09 µm, L = 2λ), laid out in MAGIC, simulated before and
after layout in NGSPICE, written in Verilog, and run on the RealDigital Boolean FPGA board.

📄 **Report:** [`2025102064_project.pdf`](2025102064_project.pdf) · **Handout:** [`Course_Project_Handout.pdf`](Course_Project_Handout.pdf)

## Repository Structure

| Folder | Contents |
|---|---|
| `Technology Files/` | TSMC 180 nm transistor models (`TSMC_180nm.txt`) and the MAGIC technology file (`SCN6M_DEEP.09.tech27`) |
| `Netlists/Schematic/` | pre-layout netlists: gate library (every gate, the TSPC flip-flop, the carry-gating cell), 4-bit CLA, complete circuit, SIMD adder, baseline adder |
| `Netlists/Extracted/` | post-layout netlists extracted from MAGIC (every gate, flip-flop, blocks, adder, complete circuit, SIMD and baseline adders) |
| `Simulations/` | NGSPICE decks, each with its output in `logs/`: `Gates`, `Flip_Flop`, `CLA_Adder`, `Full_Circuit`, `SIMD_Adder` |
| `Plots/` | every NGSPICE plot (PNG, and SVG written by the decks), same sub-folders as `Simulations/` |
| `Layouts/` | MAGIC layouts: `Cells`, `Blocks`, `Adder`, `Full_Circuit`, `SIMD_Adder`, plus `Screenshots`, `Stick_Diagrams`, `Floorplans` |
| `Verilog/` | `RTL` (behavioural + gate-level), `Testbenches`, `Simulation_Logs`, `Waveforms` |
| `FPGA/` | `Board_Code`, `Constraints`, `Vivado_Projects`, `Bitstreams`, `Hardware_Photos`, `Vivado_Schematics` |

## Circuit & Architecture Highlights

- **3-level "carry-merged" CLA.** OR-type transmit `t = a + b` inside the carries; `C0` folded into the first
  carry with a mirror majority gate (`c1 = MAJ(a0, b0, c0)`); every higher carry is **one** complex gate
  (OAI21 → `c2`, OAICC → `c3`, OAIC4 → `C4`); the sum is a transmission-gate + tristate selector.
  Every output is only three gate levels from any input — 164 transistors, 348 with the registers.
- **TSPC flip-flops** (11 transistors, single-phase clock) on all inputs and outputs, as in Fig. 1(i) of the handout.
- **Exhaustive worst case:** all 4608 single-input changes simulated; transistor widths chosen by a
  simulation-driven optimiser.
- **SIMD adder:** two copies of the same CLA layout with a carry-gating cell (INV + NAND2 + INV) that re-buffers
  the carry, so the reconfigurable adder is *faster* than the directly wired one.
- Bit-slice floor plan (one row per bit), VDD ring on metal1 and GND ring on metal2. Every layout: DRC = 0, LVS match.

## Post-Layout Results (TSMC 180 nm)

| Quantity | Value |
|---|---|
| Adder worst delay, all 4608 input changes (schematic / post-layout) | 376.5 ps / **500.0 ps** |
| Handout vector A = 1111, B = 0000, C0 toggling | 346.8 ps / 411.0 ps |
| Flip-flop t<sub>cq</sub> / t<sub>setup</sub> / t<sub>hold</sub> | 211.8 / 97.3 / 7.0 ps |
| f<sub>max</sub> = 1 / (t<sub>pd</sub> + t<sub>setup</sub> + t<sub>hold</sub>) | **1.655 GHz** |
| f<sub>max</sub> measured on the complete extracted circuit | 1.213 GHz |
| P<sub>avg</sub> at f<sub>max</sub> / PDP | 5.50 mW / 2751 fJ |
| SIMD adder t<sub>pd</sub>: baseline / SIMD mode 0 / mode 1 | 1075.5 / 1004.4 / 482.6 ps |
| Gating cell: delay penalty / power penalty / EDP change | −6.6 % / +2.23 % / −10.8 % |
| Verilog checks (Icarus Verilog) | 263 484, 0 errors |
| FPGA (Boolean board, xc7s50) | both adders working, timing met |

## Layouts

| Layout | Size (λ) | Area (µm²) | Transistors |
|---|---|---|---|
| Logic gates (`Layouts/Cells`) | 20–88 × 73–126 | 12–90 | 2–14 |
| TSPC flip-flop (`dff_tspc`) | 84 × 130 | 88.5 | 11 |
| P/G / carry / sum block | 234 / 206 / 104 × 652 | 1236 / 1088 / 549 | 80 / 60 / 24 |
| 4-bit CLA with output loads (`cla4`) | 652 × 828 | 4372.8 | 174 |
| Complete circuit with rings (`cla4_full_circuit`) | 1160 × 1088 | 10222.8 | 348 |
| Carry-gating cell (`carry_gate`) | 160 × 130 | 168.5 | 8 |
| SIMD adder (`simd8`) / baseline (`base8`) | 1544 × 826 | 10 330 | 356 / 348 |

## Where Each Handout Question Is Answered

| Question | Files |
|---|---|
| I · Q1–Q2 structure, sizing | report §II-A/B, `Netlists/Schematic/gate_library.sp`, `cla4_schematic.sp` |
| I · Q3 simulate each block | `Simulations/Gates/*_pre_post.sp`, `Simulations/CLA_Adder/cla4_functional_schematic.sp`, `Simulations/Flip_Flop/dff_functional_schematic.sp` |
| I · Q4 setup / hold / clock-to-Q | `Simulations/Flip_Flop/dff_setup_hold_schematic.sp`, `dff_setup_hold_postlayout.sp` |
| I · Q5 layout of each block | `Layouts/Cells`, `Layouts/Blocks`, `Layouts/Stick_Diagrams`, `Netlists/Extracted` |
| I · Q6 full circuit | `Netlists/Schematic/full_circuit_schematic.sp`, `Simulations/Full_Circuit/full_circuit_functional_schematic.sp`, `Simulations/CLA_Adder/worst_case_schematic.sp` |
| I · Q7 floor plan, pitches | `Layouts/Floorplans/full_circuit_floorplan.png`, report §II-G |
| I · Q8 complete layout | `Layouts/Full_Circuit/cla4_full_circuit.mag`, `Simulations/Full_Circuit/full_circuit_functional_postlayout.sp` |
| I · Q9 critical path | `Simulations/CLA_Adder/critical_path_postlayout.sp`, `worst_case_postlayout.sp` |
| I · Q10 f<sub>max</sub> | `Simulations/Full_Circuit/fmax_pass_postlayout.sp`, `fmax_fail_postlayout.sp` |
| I · Q11 power, PDP | `Simulations/Full_Circuit/power_pdp_postlayout.sp` |
| II · Q1–Q2 SIMD adder, carry gate | `Layouts/SIMD_Adder/simd8.mag`, `Layouts/Blocks/carry_gate.mag`, `Simulations/SIMD_Adder/carry_gate_choice_schematic.sp` |
| II · Q3 delay in both modes | `Simulations/SIMD_Adder/simd8_delay_postlayout.sp`, `simd8_functional_postlayout.sp` |
| II · Q4 delay / power / EDP penalty | `Simulations/SIMD_Adder/power_baseline_postlayout.sp`, `power_simd_mode0_postlayout.sp`, `power_simd_mode1_postlayout.sp` |
| III · 1 Verilog + testbenches | `Verilog/RTL`, `Verilog/Testbenches`, `Verilog/Simulation_Logs`, `Verilog/Waveforms` |
| III · 2 FPGA | `FPGA/Vivado_Projects`, `FPGA/Bitstreams`, `FPGA/Hardware_Photos` |

## How to Run

**NGSPICE** — run a deck from its own folder (all paths are relative):
```bash
cd Simulations/CLA_Adder
ngspice critical_path_postlayout.sp        # with plots
ngspice -b critical_path_postlayout.sp     # text only
```

**MAGIC** — open a layout from inside its folder (the `.magicrc` there loads the technology and finds the sub-cells):
```bash
cd Layouts/Full_Circuit
magic cla4_full_circuit
```

**Verilog** (Icarus Verilog):
```bash
cd Verilog
iverilog -g2005 -o cla4.vvp RTL/cla4_behav.v RTL/cla4_gate.v Testbenches/tb_cla4_behav.v
vvp cla4.vvp                               # prints the checks and "ALL TESTS PASSED"
```
The output of every testbench is saved in `Verilog/Simulation_Logs/` and the waveforms in `Verilog/Waveforms/`.

**Vivado 2019.2** — open `FPGA/Vivado_Projects/cla4_fpga/cla4_fpga.xpr` or `simd8_fpga/simd8_fpga.xpr`.
Program the board with a `.bit` from `FPGA/Bitstreams`.

| Board | 4-bit CLA | SIMD 8-bit adder |
|---|---|---|
| A / B | SW3–0 / SW7–4 | SW7–0 / SW15–8 |
| Carry in | BTN0 | BTN0 |
| SIMD_MODE | — | BTN1 (shown on LD11) |
| Result | LD3–0 = S, LD4 = Cout | LD7–0 = S, LD8 = C4, LD9 = Cout |
| Test modes | BTN3: manual → ROM vectors → sweep (LD15 = error, HDMI shows OK / ERR) | same |

## Software Tools
NGSPICE 46 · MAGIC 8.3.105 · Icarus Verilog + GTKWave · Xilinx Vivado 2019.2 · Python 3 ·
RealDigital Boolean board (Spartan-7 xc7s50csga324-1)

## Author
**SNV Supratheek** — 2025102064, IIIT Hyderabad · VLSI Design (Prof. Abhishek Srivastava), Monsoon 2026
