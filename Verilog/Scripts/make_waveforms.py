"""Supratheek-2025102064 : Part III-1 waveform figures from the Icarus Verilog VCD files.

usage (from the repository root):   python Verilog/Scripts/make_waveforms.py
reads   Verilog/Waveforms/vcd/*.vcd  and  Verilog/Simulation_Logs/*.log  (lines "VEC <time_ps> <expr> | <label>")
writes  Verilog/Waveforms/*.png   (black background, title on top, test vectors numbered + explained)
"""
import os
import re
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

HERE = os.path.dirname(os.path.abspath(__file__))
SIM = os.path.join(HERE, "..")
VCD, LOG, OUT = (os.path.join(SIM, d) for d in (os.path.join("Waveforms", "vcd"), "Simulation_Logs", "Waveforms"))
NAME = "Supratheek-2025102064"


def parse_vcd(path):
    """returns {signal_name: [(time_ps, value_string), ...]} ; names are tb-relative (dut.c4 ...)"""
    ids, vals, scope, t, unit = {}, {}, [], 0, 1.0
    with open(path) as f:
        text = f.read()
    m = re.search(r"\$timescale\s+(\d+)\s*(s|ms|us|ns|ps|fs)", text)
    if m:
        unit = int(m.group(1)) * {"s": 1e12, "ms": 1e9, "us": 1e6, "ns": 1e3, "ps": 1, "fs": 1e-3}[m.group(2)]
    for line in text.splitlines():
        s = line.split()
        if not s:
            continue
        if s[0] == "$scope":
            scope.append(s[2])
        elif s[0] == "$upscope":
            scope.pop()
        elif s[0] == "$var":
            full = ".".join(scope[1:] + [s[4]])
            ids.setdefault(s[3], []).append((full, int(s[2])))
        elif s[0][0] == "#":
            t = int(s[0][1:]) * unit
        elif s[0][0] in "01xzXZ" and len(s) == 1:
            for nm, _ in ids.get(s[0][1:], []):
                vals.setdefault(nm, []).append((t, s[0][0]))
        elif s[0][0] in "bB" and len(s) == 2:
            for nm, w in ids.get(s[1], []):
                vals.setdefault(nm, []).append((t, s[0][1:].rjust(w, "0")))
    return vals


def read_vecs(logname):
    """VEC lines written by the testbenches -> [(time_ns, expression, label)]"""
    out = []
    path = os.path.join(LOG, logname)
    if not logname or not os.path.isfile(path):
        return out
    for line in open(path):
        m = re.match(r"VEC (\d+) (.*?) \| (.*)", line.strip())
        if m:
            out.append((int(m.group(1)) / 1000.0, m.group(2), m.group(3)))
    return out


def hexval(v, width):
    if any(c in "xXzZ" for c in v):
        return "x"
    return format(int(v, 2), "X").rjust((width + 3) // 4, "0")


def plot(cfg):
    v = parse_vcd(os.path.join(VCD, cfg["vcd"]))
    t0, t1 = cfg["t0"], cfg["t1"]
    vecs = [x for x in read_vecs(cfg.get("log", "")) if t0 <= x[0] < t1]
    sigs = cfg["sigs"]
    n = len(sigs)
    foot = (len(vecs) + 1) // 2
    fig = plt.figure(figsize=(15, 0.62 * n + 1.6 + 0.24 * foot), facecolor="black")
    top = 0.62 * n + 1.0
    ax = fig.add_axes([0.11, (0.24 * foot + 0.55) / (top + 0.6 + 0.24 * foot), 0.87,
                       (0.62 * n + 0.2) / (top + 0.6 + 0.24 * foot)], facecolor="black")
    for i, (name, label, color) in enumerate(sigs):
        y = n - i
        ch = v.get(name, [])
        if not ch:
            print("  (signal not found: %s)" % name)
            continue
        width = len(ch[0][1])
        for k, (ta, val) in enumerate(ch):
            tb = ch[k + 1][0] if k + 1 < len(ch) else t1 * 1000
            a, b = max(ta / 1000.0, t0), min(tb / 1000.0, t1)
            if b <= a:
                continue
            if width == 1:
                lv = {"1": 0.32, "0": -0.32}.get(val, 0.0)
                ax.plot([a, b], [y + lv, y + lv], color=color, lw=1.6)
                if k + 1 < len(ch) and t0 < tb / 1000.0 < t1:
                    ax.plot([tb / 1000.0] * 2, [y - 0.32, y + 0.32], color=color, lw=1.2)
            else:
                ax.plot([a, b], [y + 0.3, y + 0.3], color=color, lw=1.1)
                ax.plot([a, b], [y - 0.3, y - 0.3], color=color, lw=1.1)
                if t0 < ta / 1000.0:
                    ax.plot([ta / 1000.0] * 2, [y - 0.3, y + 0.3], color=color, lw=1.1)
                if b - a > (t1 - t0) / 70:
                    ax.text((a + b) / 2, y, hexval(val, width), color="white", ha="center",
                            va="center", fontsize=8, family="monospace")
        ax.text(t0 - (t1 - t0) * 0.01, y, label, color=color, ha="right", va="center",
                fontsize=9, family="monospace")
    for j, (tv, expr, lab) in enumerate(vecs):
        ax.axvline(tv, color="#555555", lw=0.8, ls="--")
        ax.text(tv + (t1 - t0) * 0.004, n + 0.75, str(j + 1), color="yellow", fontsize=8,
                ha="left", va="center", fontweight="bold")
    ax.set_xlim(t0, t1)
    ax.set_ylim(0.3, n + 1.05)
    ax.set_yticks([])
    for sp in ax.spines.values():
        sp.set_color("#888888")
    ax.tick_params(colors="white", labelsize=8)
    ax.set_xlabel("time (ns)", color="white", fontsize=9)
    ax.grid(axis="x", color="#333333", lw=0.5)
    fig.text(0.5, 0.995, "%s-%s" % (NAME, cfg["title"]), color="white", ha="center", va="top",
             fontsize=12, fontweight="bold")
    if cfg.get("subtitle"):
        fig.text(0.5, 0.965, cfg["subtitle"], color="#BBBBBB", ha="center", va="top", fontsize=9)
    for j, (tv, expr, lab) in enumerate(vecs):
        col, row = j // foot, j % foot
        fig.text(0.02 + 0.49 * col, (0.24 * (foot - row) + 0.05) / (top + 0.6 + 0.24 * foot),
                 "%2d  %-26s %s" % (j + 1, expr, lab), color="#DDDDDD", fontsize=8, family="monospace")
    out = os.path.join(OUT, cfg["out"])
    fig.savefig(out, dpi=110, facecolor="black")
    plt.close(fig)
    print("wrote", os.path.relpath(out, os.path.join(HERE, "..")))


C_IN, C_OP, C_INT, C_OUT, C_CLK, C_CTL = "#40E0FF", "#A8D8FF", "#FFB060", "#70FF70", "#A0AAB8", "#FFE040"

PLOTS = [
    dict(vcd="tb_cla4_behav.vcd", log="tb_cla4_behav.log", out="cla4-behavioural.png",
         title="P3-1-cla4-behavioural", t0=0, t1=120,
         subtitle="behavioural 4-bit CLA: p = a^b, g = a.b, look-ahead carries c[4:0], s = p^c  (12 directed vectors, 10 ns each)",
         sigs=[("A", "A[3:0]", C_OP), ("B", "B[3:0]", C_OP), ("Cin", "Cin", C_IN),
               ("dut.p", "p[3:0]", C_INT), ("dut.g", "g[3:0]", C_INT), ("dut.c", "c[4:0]", C_INT),
               ("S", "S[3:0]", C_OUT), ("Cout", "Cout", C_OUT), ("PG", "PG", C_INT), ("GG", "GG", C_INT)]),
    dict(vcd="tb_simd8_behav.vcd", log="tb_simd8_behav.log", out="simd8-behavioural-mode0.png",
         title="P3-1-simd8-behavioural-mode0", t0=0, t1=70,
         subtitle="SIMD_MODE = 0: one 8-bit adder, carry c4 of CLA0 is passed to CLA1 (cin1 = c4)",
         sigs=[("SIMD_MODE", "SIMD_MODE", C_CTL), ("A", "A[7:0]", C_OP), ("B", "B[7:0]", C_OP),
               ("Cin", "Cin", C_IN), ("C4", "C4 (CLA0)", C_INT), ("dut.cin1", "cin1 (gated)", C_INT),
               ("S", "S[7:0]", C_OUT), ("Cout", "Cout (CLA1)", C_OUT)]),
    dict(vcd="tb_simd8_behav.vcd", log="tb_simd8_behav.log", out="simd8-behavioural-mode1.png",
         title="P3-1-simd8-behavioural-mode1", t0=70, t1=150,
         subtitle="SIMD_MODE = 1: two independent 4-bit adders, cin1 forced to 0 (vectors 1-5); then the same input with the mode switched 0 -> 1 -> 0",
         sigs=[("SIMD_MODE", "SIMD_MODE", C_CTL), ("A", "A[7:0]", C_OP), ("B", "B[7:0]", C_OP),
               ("Cin", "Cin", C_IN), ("C4", "C4 (CLA0)", C_INT), ("dut.cin1", "cin1 (gated)", C_INT),
               ("S", "S[7:0]", C_OUT), ("Cout", "Cout (CLA1)", C_OUT)]),
    dict(vcd="tb_cla4_system.vcd", out="cla4-registered-system.png",
         title="P3-1-cla4-registered-system", t0=0, t1=26,
         subtitle="Fig. 1(i): inputs -> input registers -> CLA (gate level) -> output registers; a vector applied at a falling edge appears at S two rising edges later",
         sigs=[("clk", "clk", C_CLK), ("A", "A in", C_OP), ("B", "B in", C_OP), ("C0", "C0 in", C_IN),
               ("dut.a", "a (reg)", C_INT), ("dut.b", "b (reg)", C_INT), ("dut.c0", "c0 (reg)", C_INT),
               ("dut.s", "s (CLA)", C_INT), ("dut.co", "cout (CLA)", C_INT),
               ("S", "S (reg)", C_OUT), ("COUT", "COUT (reg)", C_OUT)]),
    dict(vcd="tb_simd8_system.vcd", out="simd8-registered-system.png",
         title="P3-1-simd8-registered-system", t0=0, t1=26,
         subtitle="registered SIMD adder (gate level): first 6 vectors SIMD_MODE = 0, then SIMD_MODE = 1; outputs two rising edges later",
         sigs=[("clk", "clk", C_CLK), ("SIMD_MODE", "SIMD_MODE", C_CTL), ("A", "A in", C_OP), ("B", "B in", C_OP),
               ("C0", "C0 in", C_IN), ("dut.u_simd8.c4_gated", "cin1 (gated)", C_INT),
               ("S", "S (reg)", C_OUT), ("C4", "C4 (reg)", C_OUT), ("COUT", "COUT (reg)", C_OUT)]),
    dict(vcd="tb_dff.vcd", out="dff.png", title="P3-1-dff", t0=0, t1=10.5,
         subtitle="positive-edge D flip-flop: Q takes D at every rising edge and ignores D between edges",
         sigs=[("clk", "clk", C_CLK), ("d", "D", C_IN), ("q", "Q", C_OUT)]),
]

if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    for c in PLOTS:
        plot(c)
