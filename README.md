# IR Drop Analysis & Power Grid Optimisation

Static rail analysis and power-delivery-network (PDN) optimisation of a 400 µm × 400 µm design at 1.2 V, carried out with Cadence Innovus/Voltus as part of **Semiconductor Packaging and Testing** at IIT Bhubaneswar, under Dr. Sandeep Kumar Samal.

**Author:** Chandra Sekhar Karri, B.Tech ECE, IIT Bhubaneswar

## Headline result

| Metric | Baseline (4 bumps) | Optimised (14 bumps) | Change |
| --- | ---: | ---: | ---: |
| Worst VDD IR drop | 528.8 mV | **58.9 mV** | **−88.9%** |
| Minimum VDD at load | 0.671 V | **1.141 V** | meets 1.14 V threshold |
| Worst VSS ground bounce | 589.1 mV | **55.2 mV** | **−90.6%** |
| Average VSS bounce | 514 mV | 25.0 mV | −95.1% |
| Power bumps | 4 | 14 | limit was 16 |

Both rails end inside the **5% of 1.2 V = 60 mV** power-integrity target.

## Problem

Optimise the power grid to keep IR drop and ground bounce below 60 mV on a 1.2 V supply, with at most 16 power bumps at 100 µm spacing, bumps only on Metal11, and no changes to Metal1. The baseline grid, fed by only four bumps, dropped over 0.52 V on VDD and bounced 0.59 V on VSS — the loads saw barely half the nominal supply.

## What was changed

- **Bump placement:** 4 → 14 bumps, positioned by hotspot analysis. Current demand was heaviest toward the right side of the floorplan, so bumps and ring width were biased there.
- **Power ring:** right-side ring width increased to 4 µm to feed the hot region.
- **Stripes:** Metal8–Metal11 stripe width doubled to 4 µm, spacing 4 µm; set-to-set distance tightened to 35 µm on Metal10/11 and 40 µm on Metal8/9. Lower layers kept at 2 µm to limit routing blockage.
- **Analysis setup:** added the VSS rail to the flow (`set_pg_nets` threshold 0.06 V, VSS bump file) so ground bounce was analysed alongside VDD drop, using static rail analysis (`analyze_rail`) at 25 °C.

The optimised grid has ~24% more resistor elements (225,505 vs 182,209 on VDD), reflecting the denser upper-metal mesh that carries current to the hotspots with far less drop.

## Repository contents

- `scripts/power_planning.tcl` — ring and stripe construction for the optimised PDN
- `scripts/rail_analysis_flow.tcl` — design initialisation, floorplan, special routing and static rail-analysis setup
- `results/` — baseline and optimised VDD/VSS rail reports (host details removed)
- `images/` — baseline and optimised IR-drop / ground-bounce maps, floorplan and power planning

PDK, library, netlist, DEF and tool database files from the original submission are intentionally not included.

## Visuals

| Baseline IR drop | Optimised IR drop |
| --- | --- |
| ![Baseline IR drop](images/ir-drop-baseline.png) | ![Optimised IR drop](images/ir-drop-optimised.png) |

| Baseline ground bounce | Optimised ground bounce |
| --- | --- |
| ![Baseline ground bounce](images/ground-bounce-baseline.png) | ![Optimised ground bounce](images/ground-bounce-optimised.png) |
