# Kent 10-Inch (3/8" Port) RO Pre-Filter Bracket — Parametric 3D CAD & Web App (v2.4)

Parametric, **support-free** 3D-printable replacement wall bracket and interactive browser-based 3D CAD generator for **Kent 10-inch (3/8" port)** RO pre-filter housings whose factory molded top-cap mount has broken.

Engineered for **PETG** on a **Bambu Lab A1 Mini (180 × 180 mm build plate)**.

- **Interactive 3D Web App (GitHub Pages):** `https://tumesh007.github.io/kent-ro-prefilter-bracket/`
- **Parametric CAD Source:** `kent_ro_bracket.scad` + `kent_ro_bracket.json`

![Engineering Blueprint v2.4](docs/dimension_blueprint.png)

---

## Repository Structure

| File | Purpose |
| :--- | :--- |
| `index.html` | Zero-dependency interactive 3D CAD inspector, slide-through visualizer, and `.scad` / preview `.stl` generator (GitHub Pages root) |
| `kent_ro_bracket.scad` | Production parametric OpenSCAD script (gold-standard CSG export for Bambu Studio) |
| `kent_ro_bracket.json` | Native OpenSCAD Customizer presets (`Keyhole PETG`, `Slotted MaxStrength`, `Quick_12Min_Fit_Gauge_v2_4`) |
| `docs/dimension_blueprint.png` | Calibrated v2.4 engineering blueprint, cross-sections, and Bambu Lab A1 Mini bed verification |
| `ANTIGRAVITY_DEPLOY.md` | Ready-to-run Google Antigravity + `gh` CLI deployment prompt |
| `.nojekyll` | Instructs GitHub Pages to serve static assets directly without Jekyll processing |

---

## Calibrated v2.4 Measurements & Verification Status

| Parameter | Value (mm) | Status |
| :--- | :---: | :--- |
| `bowl_collar_od` | `114.6` | Measured (`11.46 cm` topmost rim) |
| `bowl_body_od` | `92.0` | Calibrated (`93.4 mm` bore with `1.4 mm` clearance) |
| `notch_width` | `7.0` | Calibrated (`5.6 mm` measured rib + `1.4 mm` PETG play) |
| `notch_depth` | `8.5` | Calibrated (`110.4 mm` tip OD clears `7–8 mm` ribs; `11.3 mm` solid wall behind notch) |
| `screw_spacing` / `keyhole_x_play` | `38.0` / `0.6` | Calibrated (`37.7–38.3 mm` spacing, `5.1 mm` upper catch slot = `1.45 mm/side` catch) |
| `screw_head_d` / `screw_shaft_d` | `9.2` / `4.5` | Calibrated for `8.0 mm` wall screw heads (`keyhole_pocket_d = 3.5 mm`, `6.5 mm` front web) |
| **A1 Mini Bed Footprint** | `133.0 × 171.0 × 66.0` | Verified inside `180 × 180 mm` build volume |

---

## Slicing Profiles (Bambu Studio / Bambu Lab A1 Mini)

### 1. Fast Fit Gauge (`~12–16 min` — `wafer_12min` + Nested `38 mm` Screw Strip)
- **Preset / Mode:** `Quick_12Min_Fit_Gauge_v2_4` (`test_mode = "wafer_12min"`, `include_screw_gauge = true`; switch to `"funnel_20min"` for the `15.8 mm` contoured 45° chamfer gauge).
- **Geometry:** `4.0 mm` tall flat wafer ring (`120.4 mm` OD, `93.4 mm` bore, `5.0 mm` outer wall past notch tips) + nested `62.0 × 26.0 × 3.6 mm` two-keyhole plate (`13.1 mm` bore clearance).
- **Bambu Studio Profile:** **`0.28 mm Extra Draft`**, **2 walls**, **2 Top / 2 Bottom shells**, **10% Lightning infill** (optional Z-scale to **`1.8 mm`** for the fastest rigid fit check).

### 2. Final Bracket (Black PETG, Bambu Lab A1 Mini)

| Setting | Recommended Value | Why It Matters |
| :--- | :--- | :--- |
| **Material** | **Black PETG** (or ABS/ASA) | **Never use PLA / PLA+** — creeps permanently under constant 2.5 kg wet load in warm kitchens. |
| **Orientation** | **Upside-Down** (`print_upside_down = true`) | Top of ring and backplate sit 100% flush on PEI bed; `45°` internal chamfer + `45°` teardrop keyholes need **zero supports**. |
| **Layer / Line Width** | **`0.20 mm`** layers / **`0.45 mm`** line width | Strong inter-layer fusion and crisp keyhole/slot tolerances (`0.4 mm` nozzle). |
| **Temperatures** | **`250–255°C`** nozzle / **`78–80°C`** Textured PEI | Printing PETG hot maximizes vertical backplate Z-tension strength and bed adhesion. |
| **Walls & Shells** | **6 Wall Loops** (**Arachne**, **Inner/Outer**), **5 Top / 5 Bottom** shells | Perimeter loops carry cantilever bending stress far better than extra infill. |
| **Infill** | **40% Gyroid** | Isotropic strength without nozzle-crossing bumps. |
| **Outer Wall Speed** | **`60 mm/s`** | Cleaner slot dimensions and stronger Z-layer weld. |
| **Cooling Fan** | **`20–30%`** | Excessive PETG cooling causes brittle Z-axis delamination. |
| **Supports / Brim** | **Supports: OFF** / **`5 mm` Outer Brim** | Zero supports needed; outer brim prevents corner lift across the `171 mm` footprint. |

---

## Recommended Workflow (Do Not Skip Step 1)

1. **Print the 12-Minute Fast Fit Gauge First:** Open `kent_ro_bracket.scad` in OpenSCAD, select preset **`Quick_12Min_Fit_Gauge_v2_4`** (`wafer_12min` + `nested_screw_gauge`), press `F6` → Export STL, and slice with `0.28 mm Extra Draft`, 2 walls, 2/2 shells, 10% Lightning infill (~12–16 min). Verify the 4 ribs slide cleanly through the `7.0 × 8.5 mm` slots and the nested `62 × 26 × 3.6 mm` strip fits your `8.0 mm` wall screw heads with solid catch overlap. *(Optionally switch `test_mode` to `"funnel_20min"` to test the full `15.8 mm` 45° collar funnel.)*
2. **Verify Wall Screw Head & Shank:** Confirm your wall screw measurements against `screw_head_d = 9.2 mm` and `screw_shaft_d = 4.5 mm` (watch the live keyhole pull-through safety badge in the web app, or switch to `Kent_10in_3_8_v2_4_Slotted_MaxStrength` with flat metal washers).
3. **Export Final STL via OpenSCAD:** Select your final preset, confirm `print_upside_down = true` and `show_a1_mini_bed = false`, press **`F6` (Render)** → **Export as STL**, and slice with the Black PETG profile above.
4. **Maintenance Rule:** Because the 4 slots lock the lower bowl against rotation, always **lift the assembly off the wall keyholes before applying a spanner wrench** to change the sediment candle.

---

## Changelog — v2.4 Solid/Manifold Rendering Fix

- **OpenSCAD (`kent_ro_bracket.scad`):** Replaced `mirror([0, 0, 1])` (negative determinant) with `rotate([0, 180, 0])` (`+1` determinant); replaced 3 coplanar bore cylinders with a single `rotate_extrude()` stepped cutter; replaced boolean concave fillet (zero-thickness tangent knife-edge) with a direct CCW 2D-extruded polygon embedded `1.0 mm` into backplate and neck; added `convexity = 10` on all extrusions and staggered keyhole cut bounds so `F5` OpenCSG preview and `F6` CGAL render 100% solid.
- **Browser Inspector (`index.html`):** Closed all radial side walls at the 4 female through-notches, upgraded side gussets to 6-sided solid 3D prisms, and fixed preview `.STL` upside-down rotation winding so normals never invert.

---

## Changelog — v2.4 Browser Neck-Tangent Fix

- **Browser Viewer (`index.html`):** Replaced the rectangular neck quad (`Y = 10..72.6 mm`) that intersected the inner bore circle and flickered coplanarly with the ring top/bottom faces with a 24-segment tangent fan bounded strictly by the backplate front face (`Y = 10 mm`) and the outer ring perimeter (`rOut = 66.5 mm`).
- **OpenSCAD (`kent_ro_bracket.scad`):** Already 100% manifold and solid (`Simple: yes`, zero bore intrusion, `+1` determinant rotation).

---

## Changelog — v2.4 Calibrated Body (`92.0 mm`) & Safe Keyhole Fix (`8.0 mm` Screw Head)

- **Critical Pull-Through Safety Fix:** With an exact `8.0 mm` wall screw head, v2.3's `7.8 mm` wide upper keyhole slot (`4.8 + 3.0 mm` X-play) would have left only `0.1 mm` of catch per side. v2.4 locks `screw_spacing = 38.0 mm`, `screw_head_d = 9.2 mm` (`8.0 + 1.2 mm` entry play), `screw_shaft_d = 4.5 mm`, `keyhole_x_play = 0.6 mm` (`5.1 mm` upper slot → **`1.45 mm` solid PETG catch per side**), and `keyhole_pocket_d = 3.5 mm` (`6.5 mm` solid front web).
- **Exact `92.0 mm` Smooth Bowl Body Calibration:** Lowered `bowl_body_od` from `98.6 mm` to `92.0 mm` (`93.4 mm` bore) and set `notch_depth = 8.5 mm` (`110.4 mm` tip OD to clear `7–8 mm` ribs, leaving **`11.3 mm`** of solid outer PETG wall behind each notch). Keeping `bowl_collar_od = 114.6 mm` creates an `11.3 mm` `45°` self-supporting funnel that cleanly supports **both** a `108 mm` step/collar and a `114.6 mm` upper flange.
