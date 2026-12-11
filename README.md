# Kent 10-Inch (3/8" Port) RO Pre-Filter Bracket — Parametric 3D CAD & Web App (v2.6 Compact & Hardware-Verified)

Parametric, **support-free** 3D-printable replacement wall bracket and interactive browser-based 3D CAD generator for **Kent 10-inch (3/8" port)** RO pre-filter housings whose factory molded top-cap mount has broken.

Engineered and hardware-verified in **Black PETG** on a **Bambu Lab A1 Mini (180 × 180 mm build plate)**.

- **Interactive 3D Web App (GitHub Pages):** `https://tumesh007.github.io/kent-ro-prefilter-bracket/`
- **Parametric CAD Source:** `kent_ro_bracket.scad` + `kent_ro_bracket.json`

![Engineering Blueprint v2.6](docs/dimension_blueprint.png)

---

## What Improved in v2.6 Compact (Based on Real Wall Installation)

- **`12.0 mm` Compact Rear Standoff (`wall_clearance = 12.0 mm`, down from `28.0 mm`):** Cuts cantilever screw torque by **`15.3%`**, saves **`~28–32 g`** of PETG (`~18–20%`), trims print time by `~1–1.5 hours`, and shrinks bed depth from `171.0 mm` to **`155.0 mm`** (`25.0 mm` margin on the `180 × 180 mm` A1 Mini bed).
- **`4.0 mm` Upper Collar Lip (`collar_seat_depth = 4.0 mm`, `plate_height = 62.5 mm`, `ring_height = 22.5 mm`):** Drops the top collar rim by **`3.5 mm`** to give clean vertical clearance beneath `3/8"` push-fit/BSP elbows while keeping the upside-down top face 100% flush on the PEI plate (**0 supports**).

---

## Hardware-Verified v2.6 Geometry

| Feature | Parameter | v2.6 Value | Verification Status |
| :--- | :--- | :---: | :--- |
| **Smooth Upper Bowl OD** | `bowl_body_od` | **`98.0 mm`** (`99.4 mm` bore) | Hardware-verified on Kent 10" bowl |
| **Topmost Collar OD** | `bowl_collar_od` | **`114.6 mm`** (`116.0 mm` pocket) | Hardware-verified (`8.3 mm` `45°` bevel, `89.9%` bearing shelf) |
| **Upper Collar Lip Height** | `collar_seat_depth` | **`4.0 mm`** (`62.5 mm` plate / `22.5 mm` ring) | Adds `+3.5 mm` vertical clearance under `3/8"` elbows |
| **Rear Wall Standoff** | `wall_clearance` | **`12.0 mm`** (`155.0 mm` total depth) | Reduces screw torque `15.3%` and saves `~30 g` PETG |
| **Two-Level T-Notch (Root)** | `notch_wide_width` × `notch_wide_depth` | **`13.4 × 2.0 mm`** | Clears the `12.0 mm` wide × `1.0–1.5 mm` thick root step |
| **Two-Level T-Notch (Rib)** | `notch_narrow_width` × `notch_total_depth` | **`7.0 × 8.5 mm`** | Hardware-verified on `5.6 × 7–8 mm` main rib (`8.19 mm` outer wall) |
| **38 mm Wall Keyholes** | `screw_spacing` / `screw_head_d` / `screw_shaft_d` | **`38.0` / `9.2` / `4.5 mm`** (`0.6 mm` X-play) | Hardware-verified on `8.0 mm` screw heads (`1.45 mm/side` catch) |
| **A1 Mini Bed Footprint** | `X × Y × Z` | **`133.0 × 155.0 × 62.5 mm`** | Fits `180 × 180 mm` plate straight with zero supports upside-down |

---

## Slicing Profiles (Bambu Studio — A1 Mini)

### 1. Fast T-Notch Verification Wafer (`Quick_12Min_T_Notch_Wafer_v2_6`, ~12 min)
- **Process Preset:** `0.28mm Extra Draft @BBL A1M` (optional: unlock Z scale and set `Z = 1.8 mm` for 6–7 rigid layers)
- **Strength:** `2` Wall loops, `2` Top / `2` Bottom shells, `10%` Lightning infill (or `0%`), Supports **OFF**
- **Filament:** Black PETG at `250°C` nozzle / `78–80°C` Textured PEI

### 2. Final Structural Wall Bracket (`Kent_10in_3_8_v2_6_Compact_Keyhole_PETG` or `Slotted_MaxStrength`)
- **Material:** **PETG** (or ABS/ASA — do not use PLA/PLA+ due to creep under `2.5 kg` wet load)
- **Orientation:** **Upside-Down** (`print_upside_down = true`) — top face sits 100% flush on PEI plate with **Supports: OFF**
- **Quality:** `0.20 mm` layer height, `0.45 mm` wall line width, **Arachne** wall generator, **Inner/Outer** wall order, **Aligned** seam (front ring)
- **Strength (Balanced ~4.5–5.5 hr):** **4–6 Wall loops**, **4–5 Top / Bottom shells**, **25–40% Cubic or Gyroid infill**
- **Temperatures & Cooling:** `250–255°C` nozzle, `78–80°C` Textured PEI, `0%` fan layers 1–3, `20–30%` fan normal (`50%` overhangs only)
- **Speed & Adhesion:** `60–90 mm/s` outer wall, `95–150 mm/s` inner wall, `35 mm/s` first layer, **`5 mm` Outer Brim**

---

## Installation & Maintenance Rules

1. **Index `3/8"` Ports Sideways (`±X`):** Rotate the assembled housing in `90°` steps inside the four `45°` T-slots so the inlet and outlet ports point left and right (parallel to the wall), never backward (`-Y`) toward the backplate.
2. **Lift Off Wall Before Using a Spanner Wrench:** Because the four two-level T-notches lock the bowl against rotation, always lift the filter assembly off the wall keyholes before applying a spanner wrench during sediment cartridge changes.
