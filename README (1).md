# 16-bit Pipelined MAC: RTL-to-GDSII in SkyWater 130 nm

A 16-bit multiply-accumulate unit (`acc += a × b`) taken from Verilog to a routed layout with **Yosys**, **OpenSTA** and **OpenROAD** on the **sky130** library. The project studies how pipelining and adder architecture affect timing, area and power.

```
RTL ──► Yosys ──► OpenSTA ──► OpenROAD (floorplan, place, CTS, route) ──► sign-off
```

## Designs
| File | Pipeline |
|---|---|
| `rtl/mac_np.v` | 1 stage: multiply + accumulate |
| `rtl/mac_p.v` | 2 stages: multiply → accumulate |
| `rtl/mac_p3.v` | 3 stages: two 16×8 partial products → combine → accumulate |

## Key results

**Pre-layout (tt corner)**
| Design | Adder | Area (µm²) | Critical path | Max freq |
|---|---|---|---|---|
| 1 stage | ripple | 11,247 | 8.73 ns | 113 MHz |
| 2 stages | Kogge-Stone | 12,083 | 9.41 ns | 105 MHz |
| **3 stages** | **Kogge-Stone** | **13,096** | **6.41 ns** | **153 MHz** |

- **+35% frequency for +16% area.** Pipelining only helped once the stages were balanced and the 40-bit ripple-carry accumulator was replaced with a Kogge-Stone adder.
- Extra registers raised sequential power by 80%, but combinational (glitch) power fell 16%.
- Multi-corner STA: setup is worst at ss, hold is worst at ff (+0.05 ns); all hold checks met.

**Post-layout (mac_p3, OpenROAD)**
| Clock | Setup WNS | Hold slack | Area | Power | Clock skew |
|---|---|---|---|---|---|
| 125 MHz | 0 (+3.09 ns slack) | +0.14 ns | 15,556 µm² | 2.02 mW | ~0.01 ns |

## Layout
| Placement | Routing | Clock tree |
|---|---|---|
| ![](images/final_placement.webp) | ![](images/final_routing.webp) | ![](images/cts_default_clk.webp) |

## Reproduce
```bash
./scripts/flow.sh mac_p3 ks 0          # synthesis + pre-layout STA
docker run --rm -v $PWD:/work openroad/orfs:latest bash -c \
  "source ./env.sh && cd flow && make DESIGN_CONFIG=/work/orfs/config.mk WORK_HOME=/work/run"
```

**Tools:** Yosys, OpenSTA, OpenROAD-flow-scripts, SkyWater sky130 PDK. `kogge-stone.v` is from the Yosys project (ISC license).
