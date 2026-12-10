// ============================================================================
// KENT 10-INCH (3/8" PORT) RO PRE-FILTER COLLAR WALL BRACKET — v2.4 CALIBRATED & SAFE KEYHOLE
// ============================================================================
// v2.4 Manifold & Rendering Fixes (fixes hollow/see-through preview & STL):
//   1. Replaced mirror([0,0,1]) (negative determinant) with rotate([0,180,0])
//      (+1 determinant) so face normals NEVER invert in OpenSCAD F5/F6 or slicers.
//   2. Replaced 3 coplanar subtracted bore cylinders with ONE rotate_extrude()
//      stepped-bore solid — zero internal coplanar rings or Z-fighting.
//   3. Replaced boolean concave fillet (zero-thickness tangent edge) with a
//      direct CCW 2D polygon extrusion embedded 1.0 mm into backplate & neck.
//   4. Added convexity = 10 on all extrusions + staggered Y bounds on keyhole
//      cuts so OpenSCAD F5 OpenCSG preview renders 100% solid.
//   5. Built side gussets as solid 2D-extruded prisms embedded 1.0 mm into walls.
//
// Calibrated Dimensions (Kent 10" 3/8" port):
//   Body OD = 92.0 mm | Collar Funnel = 108-114.6 mm | Slots = 7.0 x 8.5 mm (4x @ 45 deg)
//   Wall Screws = 38.0 mm spacing | 8.0 mm screw heads -> 9.2 mm entry / 5.1 mm safe slot
//   A1 Mini Bed Footprint = 133.0 x 171.0 x 66.0 mm (FITS 180x180 mm straight)
// ============================================================================

/* [1. CALIBRATED KENT HOUSING DIMENSIONS (mm)] */
bowl_collar_od      = 114.6;  // [108:0.2:126]
bowl_body_od        = 92.0;   // [90:0.2:110]
fit_clearance       = 1.4;    // [0.6:0.1:2.5]

/* [2. 4x FULL-HEIGHT FEMALE THROUGH-NOTCHES (Open Bottom)] */
notch_width         = 7.0;    // [5.5:0.1:16.0]
notch_depth         = 8.5;    // [3.0:0.1:12.0]
notch_start_angle   = 45.0;   // [0, 45]

/* [3. WALL SCREWS & 38-40 mm TOLERANT KEYHOLE ("EYELET") SLOTS] */
mount_type          = "keyhole"; // [keyhole, slotted]
screw_spacing       = 38.0;   // [30:0.5:120]
keyhole_x_play      = 0.6;    // [0:0.5:8.0]
screw_shaft_d       = 4.5;    // [3.0:0.1:8.0]
screw_head_d        = 9.2;   // [6.0:0.1:16.0]
keyhole_pocket_d    = 3.5;    // [2.0:0.2:6.0]
keyhole_drop        = 10.0;   // [6.0:0.5:16.0]
slot_travel_x       = 6.0;    // [0:0.5:12.0]

/* [4. 1/4-CYLINDER 90-DEGREE WALL JOINT & STANDOFF] */
joint_style         = "concave"; // [concave, convex]
joint_radius        = 16.0;   // [8.0:1.0:24.0]
wall_clearance      = 28.0;   // [16.0:1.0:42.0]
plate_thick         = 10.0;   // [7.0:0.5:14.0]
plate_height        = 66.0;   // [50.0:1.0:85.0]
gusset_thick        = 6.5;    // [4.0:0.5:10.0]

/* [5. RING STRUCTURAL DIMENSIONS] */
ring_wall_thick     = 8.5;    // [6.5:0.5:12.0]
ring_height         = 26.0;   // [20.0:1.0:36.0]
collar_seat_depth   = 7.5;    // [5.0:0.5:12.0]

/* [6. WORKFLOW, FAST FIT GAUGE, PRINT ORIENTATION & A1 MINI CHECK] */
test_fit_ring_only  = false;
test_mode           = "wafer_12min"; // [wafer_12min, funnel_20min]
include_screw_gauge = true;
print_upside_down   = true;
show_a1_mini_bed    = false;

/* [Hidden] */
$fn = 128;

// ---------------- Derived Geometry ----------------
inner_collar_d = bowl_collar_od + fit_clearance;
inner_body_d   = bowl_body_od + fit_clearance;
outer_ring_d   = inner_collar_d + 2 * ring_wall_thick;
chamfer_h      = max(0.5, (inner_collar_d - inner_body_d) / 2.0);

min_ring_h     = collar_seat_depth + chamfer_h + 4.0;
eff_ring_h     = max(ring_height, min_ring_h);

ring_center_y  = plate_thick + wall_clearance + outer_ring_d / 2.0;
total_depth_y  = plate_thick + wall_clearance + outer_ring_d;
plate_width    = max(outer_ring_d * 0.88, screw_spacing + keyhole_x_play + screw_head_d + 28.0);

min_notch_outer_wall = (outer_ring_d / 2.0) - (inner_body_d / 2.0 + notch_depth);
keyhole_front_web    = plate_thick - keyhole_pocket_d;
keyhole_center_web   = screw_spacing - keyhole_x_play - screw_head_d;
ring_bottom_z        = plate_height - eff_ring_h;
neck_span_x          = plate_width - 2 * gusset_thick;

echo("==================================================================");
echo(str("v2.4 SOLID CHECK | A1 Mini Bed (180x180mm) -> X: ", max(plate_width, outer_ring_d), " mm | Y: ", total_depth_y, " mm | Z: ", plate_height, " mm"));
echo(str("Min Outer Ring Wall at Notch -> ", min_notch_outer_wall, " mm (Recommend >= 6.0 mm)"));
if (mount_type == "keyhole") {
    echo(str("Keyhole Upper Slot Width -> ", screw_shaft_d + keyhole_x_play, " mm (MUST be <= screw head OD - 2.5 mm to prevent pull-through!)"));
    echo(str("Keyhole Range -> ", screw_spacing - keyhole_x_play/2, " to ", screw_spacing + keyhole_x_play/2, " mm | Front Web: ", keyhole_front_web, " mm | Center Web: ", keyhole_center_web, " mm"));
}
echo("==================================================================");

// ---------------- 100% Manifold Helper Modules ----------------

// Horizontal bore along Y with 45-deg teardrop pointing -Z (upright) -> +Z (upside-down)
module teardrop_y(d, h) {
    r = d / 2.0;
    rotate([-90, 0, 0])
        linear_extrude(height = h, convexity = 10)
            union() {
                circle(r = r);
                polygon([
                    [-r * cos(45),  r * sin(45)],
                    [ 0,            r * sqrt(2)],
                    [ r * cos(45),  r * sin(45)]
                ]);
            }
}

// Single-piece revolved stepped bore (ZERO coplanar subtraction artifacts!)
module stepped_bore_cutter(r_bot, r_top, z_bot, z_top, seat_d, cham_h) {
    z_seat = z_top - seat_d;
    z_cham = z_seat - cham_h;
    rotate_extrude(convexity = 10)
        polygon([
            [0,     z_bot - 1.5],
            [r_bot, z_bot - 1.5],
            [r_bot, z_cham],
            [r_top, z_seat],
            [r_top, z_top + 1.5],
            [0,     z_top + 1.5]
        ]);
}

// Direct CCW 2D-extruded 1/4-cylinder joint (ZERO tangent knife-edge, embedded 1.0 mm)
module quarter_cylinder_joint(width_x, r) {
    steps = 32;
    emb   = 1.0;
    arc_pts = (joint_style == "concave")
        ? [ for (i = [0 : steps])
              let(a = 180 - i * (90 / steps))
              [ (plate_thick + r) + r * cos(a), (ring_bottom_z - r) + r * sin(a) ]
          ]
        : [ for (i = [0 : steps])
              let(a = -90 + i * (90 / steps))
              [ plate_thick + r * cos(a), ring_bottom_z + r * sin(a) ]
          ];

    poly_pts = concat(
        [ [plate_thick - emb, ring_bottom_z - r] ],
        arc_pts,
        [ [plate_thick + r,   ring_bottom_z + emb],
          [plate_thick - emb, ring_bottom_z + emb] ]
    );

    // rotate([90, 0, 90]) maps 2D (u, v) -> (+Y, +Z) and extrude height -> +X (det = +1)
    translate([-width_x / 2.0, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = width_x, convexity = 10)
                polygon(points = poly_pts);
}

// Direct CCW 2D-extruded solid side gusset prism (embedded 1.0 mm into backplate & neck)
module side_gusset_prism(gx, thick) {
    emb   = 1.0;
    y_far = ring_center_y - outer_ring_d * 0.05;
    poly_pts = [
        [plate_thick - emb, 2.0],
        [plate_thick + 2.0, 2.0],
        [y_far,             ring_bottom_z],
        [y_far,             ring_bottom_z + emb],
        [plate_thick - emb, ring_bottom_z + emb]
    ];
    translate([gx - thick / 2.0, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = thick, convexity = 10)
                polygon(points = poly_pts);
}

// Staggered-Y keyhole ("eyelet") cutter (zero coplanar subtraction faces!)
module keyhole_cutout(sx) {
    z_entry = 12.0;
    z_lock  = z_entry + keyhole_drop;
    dx_list = (keyhole_x_play > 0.05) ? [-keyhole_x_play / 2.0, keyhole_x_play / 2.0] : [0];

    // 1. Entry through-hole with 45-deg teardrop
    hull() {
        for (dx = dx_list)
            translate([sx + dx, -1.5, z_entry])
                teardrop_y(d = screw_head_d, h = plate_thick + 3.0);
    }

    // 2. Upper shank through-slot
    hull() {
        for (dx = dx_list) {
            translate([sx + dx, -1.0, z_entry])
                rotate([-90, 0, 0])
                    cylinder(d = screw_shaft_d, h = plate_thick + 2.0);
            translate([sx + dx, -1.0, z_lock])
                rotate([-90, 0, 0])
                    cylinder(d = screw_shaft_d, h = plate_thick + 2.0);
        }
    }

    // 3. Rear recessed screw-head pocket (wall-facing side, Y = 0 .. keyhole_pocket_d)
    hull() {
        for (dx = dx_list) {
            translate([sx + dx, -0.5, z_entry])
                teardrop_y(d = screw_head_d, h = keyhole_pocket_d + 0.5);
            translate([sx + dx, -0.5, z_lock])
                rotate([-90, 0, 0])
                    cylinder(d = screw_head_d, h = keyhole_pocket_d + 0.5);
        }
    }
}

// Horizontal slotted washer hole
module slotted_cutout(sx) {
    z_slot = 15.0;
    hull() {
        for (dx = [-slot_travel_x / 2.0, slot_travel_x / 2.0]) {
            translate([sx + dx, -1.0, z_slot])
                teardrop_y(d = screw_shaft_d, h = plate_thick + 2.0);
        }
    }
}

// ---------------- Main Bracket Assembly (Upright, 100% Manifold) ----------------
module full_bracket_upright() {
    difference() {
        union() {
            // 1. Lower backplate (embedded 2 mm into upper monolithic neck slab)
            translate([-plate_width / 2.0, 0, 0])
                cube([plate_width, plate_thick, ring_bottom_z + 2.0]);

            // 2. Single-extrusion monolithic top slab (backplate top + neck + closed ring)
            translate([0, 0, ring_bottom_z])
                linear_extrude(height = eff_ring_h, convexity = 10)
                    hull() {
                        translate([0, ring_center_y])
                            circle(d = outer_ring_d);
                        translate([-plate_width / 2.0, 0])
                            square([plate_width, plate_thick]);
                    }

            // 3. Reinforced 1/4-cylinder 90-degree joint
            quarter_cylinder_joint(width_x = neck_span_x + 2.0, r = joint_radius);

            // 4. Outer left & right solid gusset prisms
            for (side = [-1, 1]) {
                gx = side * (plate_width / 2.0 - gusset_thick / 2.0);
                side_gusset_prism(gx = gx, thick = gusset_thick);
            }
        }

        // 5. Single-piece revolved stepped bore
        translate([0, ring_center_y, 0])
            stepped_bore_cutter(
                r_bot  = inner_body_d / 2.0,
                r_top  = inner_collar_d / 2.0,
                z_bot  = ring_bottom_z,
                z_top  = plate_height,
                seat_d = collar_seat_depth,
                cham_h = chamfer_h
            );

        // 6. FOUR FULL-HEIGHT FEMALE THROUGH-NOTCHES (100% open top-to-bottom)
        for (i = [0 : 3]) {
            ang = notch_start_angle + i * 90.0;
            translate([0, ring_center_y, ring_bottom_z - 2.0])
                rotate([0, 0, ang])
                    translate([inner_body_d / 2.0 - 2.0, -notch_width / 2.0, 0])
                        cube([notch_depth + 2.0, notch_width, eff_ring_h + 4.0]);
        }

        // 7. Wall Mounting Cutouts (38-40 mm Keyhole OR Slotted)
        for (side = [-1, 1]) {
            sx = side * (screw_spacing / 2.0);
            if (mount_type == "keyhole") {
                keyhole_cutout(sx);
            } else {
                slotted_cutout(sx);
            }
        }
    }
}

// ---------------- Fast Fit-Test Gauges & Nested Screw Gauge ----------------

// 12-min flat wafer gauge: 4.0 mm tall, exact 5.0 mm solid outer wall past notch tips
module wafer_12min() {
    r_bot = inner_body_d / 2.0;
    r_out = r_bot + notch_depth + 5.0; // 46.7 + 8.5 + 5.0 = 60.2 mm (120.4 mm OD)
    wafer_h = 4.0;
    difference() {
        cylinder(r = r_out, h = wafer_h);
        translate([0, 0, -1.5])
            cylinder(r = r_bot, h = wafer_h + 3.0);
        for (i = [0 : 3]) {
            ang = notch_start_angle + i * 90.0;
            rotate([0, 0, ang])
                translate([r_bot - 2.0, -notch_width / 2.0, -1.5])
                    cube([notch_depth + 2.0, notch_width, wafer_h + 3.0]);
        }
    }
}

// 20-min contoured slim-wall funnel: 15.8 mm tall (2.5 seat + 11.3 chamfer + 2.0 guide)
module funnel_20min() {
    r_bot     = inner_body_d / 2.0;
    r_top     = inner_collar_d / 2.0;
    r_slot    = r_bot + notch_depth;
    r_out_bot = r_slot + 3.0;
    r_out_top = max(r_top + 5.0, r_out_bot);
    guide_h   = 2.0;
    seat_h    = 2.5;
    funnel_h  = guide_h + chamfer_h + seat_h; // 2.0 + 11.3 + 2.5 = 15.8 mm

    difference() {
        rotate_extrude(convexity = 10)
            polygon([
                [r_bot,     0],
                [r_out_bot, 0],
                [r_out_bot, guide_h],
                [r_out_top, guide_h + chamfer_h],
                [r_out_top, funnel_h],
                [r_top,     funnel_h],
                [r_top,     guide_h + chamfer_h],
                [r_bot,     guide_h]
            ]);
        for (i = [0 : 3]) {
            ang = notch_start_angle + i * 90.0;
            rotate([0, 0, ang])
                translate([r_bot - 2.0, -notch_width / 2.0, -1.5])
                    cube([notch_depth + 2.0, notch_width, funnel_h + 3.0]);
        }
    }
}

// Nested 62.0 x 26.0 x 3.6 mm screw test plate centered inside the 93.4 mm bore (13.1 mm clearance)
module nested_screw_gauge() {
    plate_w = max(62.0, screw_spacing + keyhole_x_play + screw_head_d + 14.2);
    plate_h = 26.0;
    plate_t = 3.6;
    y_entry = -keyhole_drop / 2.0 - 0.5;
    y_lock  = y_entry + keyhole_drop;
    dx_list = (keyhole_x_play > 0.05) ? [-keyhole_x_play / 2.0, keyhole_x_play / 2.0] : [0];

    difference() {
        translate([-plate_w / 2.0, -plate_h / 2.0, 0])
            cube([plate_w, plate_h, plate_t]);

        for (side = [-1, 1]) {
            sx = side * (screw_spacing / 2.0);
            // 9.2 mm entry hole
            hull() {
                for (dx = dx_list)
                    translate([sx + dx, y_entry, -1.0])
                        cylinder(d = screw_head_d, h = plate_t + 2.0);
            }
            // 5.1 mm upper catch slot (4.5 mm shaft + 0.6 mm play) over 10.0 mm drop
            hull() {
                for (dx = dx_list) {
                    translate([sx + dx, y_entry, -1.0])
                        cylinder(d = screw_shaft_d, h = plate_t + 2.0);
                    translate([sx + dx, y_lock, -1.0])
                        cylinder(d = screw_shaft_d, h = plate_t + 2.0);
                }
            }
        }
    }
}

// ---------------- Final Render (+1 Determinant Rotation, ZERO Mirroring!) ----------------
if (test_fit_ring_only) {
    if (test_mode == "funnel_20min") {
        funnel_h = 2.0 + chamfer_h + 2.5;
        if (print_upside_down) {
            translate([0, 0, funnel_h])
                rotate([0, 180, 0])
                    funnel_20min();
        } else {
            funnel_20min();
        }
    } else {
        if (print_upside_down) {
            translate([0, 0, 4.0])
                rotate([0, 180, 0])
                    wafer_12min();
        } else {
            wafer_12min();
        }
    }
    if (include_screw_gauge) {
        nested_screw_gauge();
    }
} else if (print_upside_down) {
    translate([0, 0, plate_height])
        rotate([0, 180, 0])
            full_bracket_upright();
} else {
    full_bracket_upright();
}

if (show_a1_mini_bed) {
    %translate([-90, -4.5, -1])
        cube([180, 180, 1]);
}
