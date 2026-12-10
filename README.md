# Kent 10-Inch (3/8" Port) RO Pre-Filter Bracket — Parametric 3D CAD & Web App (v2.5 Fit-Verified)

Parametric, **support-free** 3D-printable replacement wall bracket and interactive browser-based 3D CAD generator for **Kent 10-inch (3/8" port)** RO pre-filter housings whose factory molded top-cap mount has broken.

Engineered for **Black PETG** on a **Bambu Lab A1 Mini (180 × 180 mm build plate)**.

- **Interactive 3D Web App (GitHub Pages):** `https://tumesh007.github.io/kent-ro-prefilter-bracket/`
- **Parametric CAD Source:** `kent_ro_bracket.scad` + `kent_ro_bracket.json`

![Engineering Blueprint v2.5](docs/dimension_blueprint.png)

---

## Fit-Test Verified v2.5 Geometry

| Feature | Parameter | v2.5 Value | Verification Status |
| :--- | :--- | :---: | :--- |
| **Smooth Upper Bowl OD** | `bowl_body_od` | **`98.0 mm`** (`99.4 mm` bore) | Updated from `92.0 mm` after physical fit test |
| **Topmost Collar OD** | `bowl_collar_od` | **`114.6 mm`** (`116.0 mm` pocket) | Measured (`11.46 cm`), `8.3 mm` `45°` bevel (`89.9%` solid shelf) |
| **Two-Level T-Notch (Root)** | `notch_wide_width` × `notch_wide_depth` | **`13.4 × 2.0 mm`** | Clears the `12.0 mm` wide × `1.0–1.5 mm` thick root step |
| **Two-Level T-Notch (Rib)** | `notch_narrow_width` × `notch_total_depth` | **`7.0 × 8.5 mm`** | Fit-test verified on the `5.6 mm` × `7–8 mm` main rib (`8.19 mm` outer wall) |
| **38 mm Wall Keyholes** | `screw_spacing` / `screw_head_d` / `screw_shaft_d` | **`38.0` / `9.2` / `4.5 mm`** (`0.6 mm` X-play) | **Fit-test verified** on `8.0 mm` wall screw heads (`1.45 mm/side` catch ledge) |
| **A1 Mini Bed Footprint** | `X × Y × Z` | **`133.0 × 171.0 × 66.0 mm`** | Fits straight on `180 × 180 mm` plate with zero supports upside-down |

---

## Slicing Profiles (Bambu Studio — A1 Mini)

### 1. Fast T-Notch Verification Wafer (`Quick_12Min_T_Notch_Wafer_v2_5`, ~12 min)
- **Process Preset:** `0.28mm Extra Draft @BBL A1M` (optional: unlock Z scale and set `Z = 1.8 mm` for 6–7 rigid layers)
- **Strength:** `2` Wall loops, `2` Top / `2` Bottom shells, `10%` Lightning infill (or `0%`), Supports **OFF**
- **Filament:** Black PETG at `250°C` nozzle / `78–80°C` Textured PEI

### 2. Final Structural Wall Bracket (`Kent_10in_3_8_v2_5_Keyhole_PETG` or `Slotted_MaxStrength`)
- **Material:** **PETG** (or ABS/ASA — do not use PLA/PLA+ due to creep under `2.5 kg` wet load)
- **Orientation:** **Upside-Down** (`print_upside_down = true`) — top face sits 100% flush on PEI plate with **Supports: OFF**
- **Quality:** `0.20 mm` layer height, `0.45 mm` wall line width, **Arachne** wall generator, **Inner/Outer** wall order, **Aligned** seam (front/side)
- **Strength:** **6 Wall loops**, **5 Top / 5 Bottom shells**, **40% Gyroid infill**
- **Temperatures & Cooling:** `250–255°C` nozzle, `78–80°C` Textured PEI, `0%` fan layers 1–3, `20–30%` fan normal (`50%` overhangs only)
- **Speed & Adhesion:** `60 mm/s` outer wall, `95 mm/s` inner wall, `35 mm/s` first layer, **`5 mm` Outer Brim**

---

## Maintenance Rule

Because the four two-level T-notches lock the lower bowl against rotation, **lift the filter assembly off the wall keyholes before applying a spanner wrench** during sediment cartridge changes.
