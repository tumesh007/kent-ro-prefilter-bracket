# Kent 10-Inch (3/8" Port) RO Pre-Filter Bracket — Parametric 3D CAD & Web App (v2.3)

Parametric, **support-free** 3D-printable replacement wall bracket and interactive browser-based 3D CAD generator for **Kent 10-inch (3/8" port)** RO pre-filter housings whose factory molded top-cap mount has broken.

Engineered for **PETG** on a **Bambu Lab A1 Mini (180 × 180 mm build plate)**.

- **Interactive 3D Web App (GitHub Pages):** `https://tumesh007.github.io/kent-ro-prefilter-bracket/`
- **Parametric CAD Source:** `kent_ro_bracket.scad` + `kent_ro_bracket.json`

![Engineering Blueprint v2.3](docs/dimension_blueprint.png)

---

## Repository Structure

| File | Purpose |
| :--- | :--- |
| `index.html` | Zero-dependency interactive 3D CAD inspector, slide-through visualizer, and `.scad` / preview `.stl` generator (GitHub Pages root) |
| `kent_ro_bracket.scad` | Production parametric OpenSCAD script (gold-standard CSG export for Bambu Studio) |
| `kent_ro_bracket.json` | Native OpenSCAD Customizer presets (`Keyhole PETG`, `Slotted MaxStrength`, `Quick 10-Min Fit-Test Ring`) |
| `docs/dimension_blueprint.png` | Calibrated v2.3 engineering blueprint, cross-sections, and Bambu Lab A1 Mini bed verification |
| `ANTIGRAVITY_DEPLOY.md` | Ready-to-run Google Antigravity + `gh` CLI deployment prompt |
| `.nojekyll` | Instructs GitHub Pages to serve static assets directly without Jekyll processing |

---

## Calibrated v2.3 Measurements & Verification Status

| Parameter | Value (mm) | Status |
| :--- | :---: | :--- |
| `bowl_collar_od` | `114.6` | Measured (`11.46 cm` topmost rim) |
| `bowl_body_od` | `98.6` | Derived (`114.6 - 2 × 8.0 mm` max rib depth) — **verify with 10-min test ring** |
| `notch_width` | `7.0` | Calibrated (`5.6 mm` measured rib + `1.4 mm` PETG play) |
| `notch_depth` | `8.2` | Calibrated (clears `2.5–8.0 mm` tapered rib; **verify ribs don't protrude past `114.6 mm`**) |
| `screw_spacing` / `keyhole_x_play` | `39.0` / `3.0` | Calibrated (`37.5–40.5 mm` range covers both `38 mm` wall screws and `40 mm` broken mount) |
| `screw_head_d` / `screw_shaft_d` | `10.7` / `4.8` | Default estimate — **measure your wall screws with calipers before printing** |
| **A1 Mini Bed Footprint** | `133.0 × 171.0 × 66.0` | Verified inside `180 × 180 mm` build volume |

---

## Support-Free Printing & Bambu Studio PETG Settings (A1 Mini)

| Setting | Recommended Value | Why It Matters |
| :--- | :--- | :--- |
| **Material** | **PETG** (or ABS/ASA) | **Never use PLA / PLA+** — creeps permanently under constant 2.5 kg wet load in warm kitchens. |
| **Orientation** | **Upside-Down** (`print_upside_down = true`) | Top of ring and backplate sit 100% flush on PEI bed; `45°` internal chamfer + `45°` teardrop keyholes need **zero supports**. |
| **Nozzle / Layer** | `0.4 mm` / `0.20 mm` | Best balance of overhang cleanliness and Z-layer weld strength. |
| **Temperatures** | **245–255°C** nozzle / **75–80°C** Textured PEI | Printing PETG hot maximizes vertical backplate Z-tension strength. |
| **Walls & Shells** | **5–6 Wall Loops**, 5 Top / 5 Bottom | Perimeter walls carry cantilever stress far better than extra infill. |
| **Infill** | **40% Gyroid** | Isotropic strength without nozzle-crossing bumps. |
| **Cooling Fan** | **20–30% max** (50% overhangs only) | Excessive PETG cooling causes brittle Z-axis delamination. |
| **Outer Wall Speed** | **60–80 mm/s** | Cleaner slot tolerances and stronger layer bonding. |
| **Supports / Brim** | **Supports: OFF** / **5 mm Outer Brim** | Prevents corner lift across the 171 mm footprint. |

---

## Recommended Workflow (Do Not Skip Step 1)

1. **Print the 10-Minute Fit-Test Ring First:** Open `kent_ro_bracket.scad` in OpenSCAD, select preset **`Quick_10Min_Fit_Test_Ring_v2_3`**, press `F6` → Export STL, and print (~12 g PETG). Verify the 4 tapered ribs slide smoothly through the open-bottom slots and the `114.6 mm` collar seats cleanly.
2. **Verify Wall Screw Head & Shank:** Measure your existing wall screws and update `screw_head_d` and `screw_shaft_d` (or switch to `Kent_10in_3_8_v2_3_Slotted_MaxStrength` with flat metal washers for maximum Z-axis safety margin).
3. **Export Final STL via OpenSCAD:** Select your final preset, confirm `print_upside_down = true` and `show_a1_mini_bed = false`, press **`F6` (Render)** → **Export as STL**, and slice in Bambu Studio.
4. **Maintenance Rule:** Because the 4 slots lock the lower bowl against rotation, always **lift the assembly off the wall keyholes before applying a spanner wrench** to change the sediment candle.

---

## Changelog — v2.3 Solid/Manifold Rendering Fix

- **OpenSCAD (`kent_ro_bracket.scad`):** Replaced `mirror([0, 0, 1])` (negative determinant) with `rotate([0, 180, 0])` (`+1` determinant); replaced 3 coplanar bore cylinders with a single `rotate_extrude()` stepped cutter; replaced boolean concave fillet (zero-thickness tangent knife-edge) with a direct CCW 2D-extruded polygon embedded `1.0 mm` into backplate and neck; added `convexity = 10` on all extrusions and staggered keyhole cut bounds so `F5` OpenCSG preview and `F6` CGAL render 100% solid.
- **Browser Inspector (`index.html`):** Closed all radial side walls at the 4 female through-notches, upgraded side gussets to 6-sided solid 3D prisms, and fixed preview `.STL` upside-down rotation winding so normals never invert.

---

## Changelog — v2.3 Browser Neck-Tangent Fix

- **Browser Viewer (`index.html`):** Replaced the rectangular neck quad (`Y = 10..72.6 mm`) that intersected the inner bore circle and flickered coplanarly with the ring top/bottom faces with a 24-segment tangent fan bounded strictly by the backplate front face (`Y = 10 mm`) and the outer ring perimeter (`rOut = 66.5 mm`).
- **OpenSCAD (`kent_ro_bracket.scad`):** Already 100% manifold and solid (`Simple: yes`, zero bore intrusion, `+1` determinant rotation).
