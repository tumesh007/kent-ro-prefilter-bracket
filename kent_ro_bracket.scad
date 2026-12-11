// ============================================================================
// KENT 10-INCH (3/8" PORT) RO PRE-FILTER COLLAR WALL BRACKET — v2.6 COMPACT & HARDWARE-VERIFIED
// ============================================================================
// Physical Fit-Test Verified Dimensions:
//   - Smooth Bowl Body OD: 98.0 mm (99.4 mm inner guide bore)
//   - Topmost Collar OD:   114.6 mm (116.0 mm upper pocket; 8.3 mm 45-deg bevel)
//   - 4x Two-Level Stepped T-Notches (@ 45 deg, 100% open top-to-bottom):
//       * Level 1 (Root step): 13.4 mm wide x 2.0 mm radial depth (clears 12 mm x 1-1.5 mm step)
//       * Level 2 (Main rib):   7.0 mm wide x 8.5 mm total radial depth (clears 5.6 mm main rib)
//   - Wall Keyholes:       38.0 mm spacing (fit-verified), 9.2 mm entry / 5.1 mm catch slot
//   - A1 Mini Bed Size:    133.0 x 155.0 x 62.5 mm (fits 180x180 mm straight, 0 supports)
// ============================================================================

/* [1. FIT-VERIFIED KENT HOUSING DIMENSIONS (mm)] */
// Wide upper collar/lip OD where bowl meets cap (measured 114.6 mm)
bowl_collar_od      = 114.6;  // [108:0.2:126]
// Smooth cylindrical bowl OD just below the 4 ribs (fit-test verified 98.0 mm)
bowl_body_od        = 98.0;   // [90:0.2:110]
// Diametral print clearance added to bores (1.4 mm = 0.7 mm radial play for PETG)
fit_clearance       = 1.4;    // [0.6:0.1:2.5]

/* [2. 4x TWO-LEVEL STEPPED T-NOTCHES (Open Bottom!)] */
// Level 1 wide root slot width (12.0 mm measured root step + 1.4 mm play = 13.4 mm)
notch_wide_width    = 13.4;   // [8.0:0.2:20.0]
// Level 1 wide root radial depth outward from inner_body_d (clears 1-1.5 mm step)
notch_wide_depth    = 2.0;    // [0.5:0.1:5.0]
// Level 2 main rib slot width (5.6 mm measured rib + 1.4 mm play = 7.0 mm — fit-verified!)
notch_narrow_width  = 7.0;    // [5.5:0.1:16.0]
// Level 2 total radial depth outward from inner_body_d (clears 7-8 mm max rib depth)
notch_total_depth   = 8.5;    // [3.0:0.1:12.0]
// 45 deg preserves maximum wall at rear neck & under 3/8" side ports; 0 = cardinal
notch_start_angle   = 45.0;   // [0, 45]

/* [3. WALL SCREWS & 38 mm FIT-VERIFIED KEYHOLE ("EYELET") SLOTS] */
// "keyhole" = drop-on eyelet w/ rear pocket | "slotted" = horizontal washer slots (max Z-strength)
mount_type          = "keyhole"; // [keyhole, slotted]
// Center-to-center wall screw spacing (fit-test verified 38.0 mm)
screw_spacing       = 38.0;   // [30:0.5:120]
// Horizontal tolerance inside each keyhole (0.6 mm keeps upper slot at 5.1 mm safe catch!)
keyhole_x_play      = 0.6;    // [0:0.2:4.0]
// Screw shank slot diameter (4.5 mm + 0.6 mm play = 5.1 mm upper slot)
screw_shaft_d       = 4.5;    // [3.0:0.1:8.0]
// Keyhole entry hole diameter (8.0 mm measured head + 1.2 mm entry play = 9.2 mm)
screw_head_d        = 9.2;    // [6.0:0.1:16.0]
// Depth of rear screw-head pocket inside wall plate (keep <= plate_thick - 6.0)
keyhole_pocket_d    = 3.5;    // [2.0:0.2:6.0]
// Vertical push-down lock travel
keyhole_drop        = 10.0;   // [6.0:0.5:16.0]
// Horizontal adjustment travel if mount_type == "slotted"
slot_travel_x       = 5.0;    // [0:0.5:12.0]

/* [4. 1/4-CYLINDER 90-DEGREE WALL JOINT & STANDOFF] */
joint_style         = "concave"; // [concave, convex]
joint_radius        = 16.0;   // [8.0:1.0:24.0]
wall_clearance      = 12.0;   // [8.0:1.0:42.0]
plate_thick         = 10.0;   // [7.0:0.5:14.0]
plate_height        = 62.5;   // [50.0:1.0:85.0]
gusset_thick        = 6.5;    // [4.0:0.5:10.0]

/* [5. RING STRUCTURAL DIMENSIONS] */
ring_wall_thick     = 8.5;    // [6.5:0.5:12.0]
ring_height         = 22.5;   // [18.0:1.0:36.0]
collar_seat_depth   = 4.0;    // [3.0:0.5:12.0]

/* [6. WORKFLOW, FAST GAUGE, PRINT ORIENTATION & A1 MINI CHECK] */
// "full" = final wall bracket | "wafer_12min" = 4mm slim gauge | "funnel_20min" = 15.8mm funnel
build_mode          = "full"; // [full, wafer_12min, funnel_20min]
// Include nested 38 mm screw keyhole gauge inside empty center when in test modes
include_screw_gauge = true;
// Flip upside-down (+1 det rotation) so top sits flat on PEI plate (0 supports!)
print_upside_down   = true;
// Preview Bambu Lab A1 Mini 180x180mm plate (set FALSE before exporting STL!)
show_a1_mini_bed    = false;

/* [Hidden] */
$fn = 128;

// ---------------- Derived Geometry & Engineering Checks ----------------
inner_collar_d = bowl_collar_od + fit_clearance;
inner_body_d   = bowl_body_od + fit_clearance;
outer_ring_d   = inner_collar_d + 2 * ring_wall_thick;
chamfer_h      = max(0.5, (inner_collar_d - inner_body_d) / 2.0); // 8.3 mm (45-deg self-supporting)

min_ring_h     = collar_seat_depth + chamfer_h + 4.0;
eff_ring_h     = max(ring_height, min_ring_h);

ring_center_y  = plate_thick + wall_clearance + outer_ring_d / 2.0;
total_depth_y  = plate_thick + wall_clearance + outer_ring_d;
plate_width    = max(outer_ring_d * 0.88, screw_spacing + keyhole_x_play + screw_head_d + 28.0);

r_bot          = inner_body_d / 2.0;
r_top          = inner_collar_d / 2.0;
r_out          = outer_ring_d / 2.0;
r_corner_narr  = sqrt(pow(r_bot + notch_total_depth, 2) + pow(notch_narrow_width / 2.0, 2));
min_notch_outer_wall = r_out - r_corner_narr;

keyhole_front_web    = plate_thick - keyhole_pocket_d;
keyhole_center_web   = screw_spacing - keyhole_x_play - screw_head_d;
ring_bottom_z        = plate_height - eff_ring_h;
neck_span_x          = plate_width - 2 * gusset_thick;

echo("==================================================================");
echo(str("v2.6 COMPACT & HARDWARE-VERIFIED | Mode: ", build_mode, " | A1 Mini Bed (180x180mm) -> X: ", max(plate_width, outer_ring_d), " mm | Y: ", total_depth_y, " mm | Z: ", plate_height, " mm"));
echo(str("Bores -> Body: ", inner_body_d, " mm | Collar: ", inner_collar_d, " mm | 45-deg Chamfer: ", chamfer_h, " mm"));
echo(str("2-Level T-Notch -> Step 1: ", notch_wide_width, "x", notch_wide_depth, " mm | Step 2: ", notch_narrow_width, "x", notch_total_depth, " mm | Min Outer Wall: ", min_notch_outer_wall, " mm"));
if (mount_type == "keyhole") {
    echo(str("Keyhole Upper Slot Width -> ", screw_shaft_d + keyhole_x_play, " mm | Front Web: ", keyhole_front_web, " mm | Center Web: ", keyhole_center_web, " mm"));
}
echo("==================================================================");

// ---------------- 100% Manifold Helper Modules ----------------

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

module stepped_bore_cutter(rb, rt, z_bot, z_top, seat_d, cham_h) {
    z_seat = z_top - seat_d;
    z_cham = z_seat - cham_h;
    rotate_extrude(convexity = 10)
        polygon([
            [0,  z_bot - 1.5],
            [rb, z_bot - 1.5],
            [rb, z_cham],
            [rt, z_seat],
            [rt, z_top + 1.5],
            [0,  z_top + 1.5]
        ]);
}

// Single-piece CCW polygon cutter for each Two-Level Stepped T-Notch (full height!)
module two_level_t_notches(z_bot, z_top) {
    h_cut = (z_top - z_bot) + 4.0;
    hw1   = notch_wide_width / 2.0;
    hw2   = notch_narrow_width / 2.0;
    x0    = r_bot - 2.0;
    x1    = r_bot + notch_wide_depth;
    x2    = r_bot + max(notch_total_depth, notch_wide_depth + 0.5);

    // CCW 2D T-slot polygon along +X radial axis
    t_poly = [
        [x0, -hw1],
        [x1, -hw1],
        [x1, -hw2],
        [x2, -hw2],
        [x2,  hw2],
        [x1,  hw2],
        [x1,  hw1],
        [x0,  hw1]
    ];

    for (i = [0 : 3]) {
        ang = notch_start_angle + i * 90.0;
        rotate([0, 0, ang])
            translate([0, 0, z_bot - 2.0])
                linear_extrude(height = h_cut, convexity = 10)
                    polygon(points = t_poly);
    }
}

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

    translate([-width_x / 2.0, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = width_x, convexity = 10)
                polygon(points = poly_pts);
}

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

module keyhole_cutout(sx) {
    z_entry = 12.0;
    z_lock  = z_entry + keyhole_drop;
    dx_list = (keyhole_x_play > 0.05) ? [-keyhole_x_play / 2.0, keyhole_x_play / 2.0] : [0];

    hull() {
        for (dx = dx_list)
            translate([sx + dx, -1.5, z_entry])
                teardrop_y(d = screw_head_d, h = plate_thick + 3.0);
    }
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

module slotted_cutout(sx) {
    z_slot = 15.0;
    hull() {
        for (dx = [-slot_travel_x / 2.0, slot_travel_x / 2.0]) {
            translate([sx + dx, -1.0, z_slot])
                teardrop_y(d = screw_shaft_d, h = plate_thick + 2.0);
        }
    }
}

// ---------------- Main Full Bracket Assembly (Upright) ----------------
module full_bracket_upright() {
    difference() {
        union() {
            translate([-plate_width / 2.0, 0, 0])
                cube([plate_width, plate_thick, ring_bottom_z + 2.0]);

            translate([0, 0, ring_bottom_z])
                linear_extrude(height = eff_ring_h, convexity = 10)
                    hull() {
                        translate([0, ring_center_y])
                            circle(d = outer_ring_d);
                        translate([-plate_width / 2.0, 0])
                            square([plate_width, plate_thick]);
                    }

            quarter_cylinder_joint(width_x = neck_span_x + 2.0, r = joint_radius);

            for (side = [-1, 1]) {
                gx = side * (plate_width / 2.0 - gusset_thick / 2.0);
                side_gusset_prism(gx = gx, thick = gusset_thick);
            }
        }

        translate([0, ring_center_y, 0]) {
            stepped_bore_cutter(r_bot, r_top, ring_bottom_z, plate_height, collar_seat_depth, chamfer_h);
            two_level_t_notches(ring_bottom_z, plate_height);
        }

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

// ---------------- Fast Fit-Test Gauges ----------------
module slim_wafer_12min() {
    h = 4.0;
    r_wafer_out = r_bot + notch_total_depth + 5.0;
    difference() {
        cylinder(r = r_wafer_out, h = h);
        translate([0, 0, -1.0])
            cylinder(r = r_bot, h = h + 2.0);
        two_level_t_notches(0, h);
    }
}

module slim_funnel_20min() {
    h_seat  = 2.5;
    h_guide = 2.0;
    h_tot   = h_seat + chamfer_h + h_guide;
    r_out_b = r_bot + notch_total_depth + 3.5;
    r_out_t = r_top + 5.0;

    translate([0, 0, h_tot])
        rotate([0, 180, 0])
            difference() {
                rotate_extrude(convexity = 10)
                    polygon([
                        [0,       0],
                        [r_out_b, 0],
                        [r_out_b, h_guide],
                        [r_out_t, h_tot - h_seat],
                        [r_out_t, h_tot],
                        [0,       h_tot]
                    ]);
                stepped_bore_cutter(r_bot, r_top, 0, h_tot, h_seat, chamfer_h);
                two_level_t_notches(0, h_tot);
            }
}

module nested_screw_gauge() {
    w = screw_spacing + 24.0;
    d = 26.0;
    h = 3.6;
    dx_list = (keyhole_x_play > 0.05) ? [-keyhole_x_play / 2.0, keyhole_x_play / 2.0] : [0];

    difference() {
        translate([-w / 2.0, -d / 2.0, 0])
            cube([w, d, h]);
        for (side = [-1, 1]) {
            sx = side * (screw_spacing / 2.0);
            hull() for (dx = dx_list)
                translate([sx + dx, -5.0, -1.0])
                    cylinder(d = screw_head_d, h = h + 2.0);
            hull() for (dx = dx_list) {
                translate([sx + dx, -5.0, -1.0])
                    cylinder(d = screw_shaft_d, h = h + 2.0);
                translate([sx + dx, -5.0 + keyhole_drop, -1.0])
                    cylinder(d = screw_shaft_d, h = h + 2.0);
            }
        }
    }
}

// ---------------- Final Render Selection ----------------
if (build_mode == "wafer_12min") {
    slim_wafer_12min();
    if (include_screw_gauge) nested_screw_gauge();
} else if (build_mode == "funnel_20min") {
    slim_funnel_20min();
    if (include_screw_gauge) nested_screw_gauge();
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
