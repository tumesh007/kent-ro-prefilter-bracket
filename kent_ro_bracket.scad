// ============================================================================
// KENT 10-INCH (3/8" PORT) RO PRE-FILTER COLLAR WALL BRACKET — v2.1 CALIBRATED
// ============================================================================
// Calibrated to User Measurements:
//   - Wall screws: 38 mm actual wall / 40 mm original broken mount -> 39.0 +/- 1.5 mm
//   - Collar OD:   114.6 mm (measured 11.46 cm at topmost bowl/cap rim)
//   - Body OD:      98.6 mm (derived from 114.6 - 2 * 8.0 mm max rib depth; verify w/ test ring!)
//   - 4x Ribs:       5.6 mm thick, 2.5 to 8.0 mm variable radial depth -> 7.0 x 8.2 mm slots
//   - Printer:     Bambu Lab A1 Mini (180 x 180 mm) -> 133.0 x 171.0 x 66.0 mm (FITS!)
//
// Print Orientation: print_upside_down = true (0 supports needed!)
// Material:          PETG ONLY (Do NOT use PLA / PLA+)
// ============================================================================

/* [1. CALIBRATED KENT HOUSING DIMENSIONS (mm)] */
// Wide upper collar/lip OD where bowl meets cap (measured 114.6 mm)
bowl_collar_od      = 114.6;  // [108:0.2:126]
// Smooth cylindrical bowl OD just below the 4 ribs (derived 98.6 mm; verify via test ring)
bowl_body_od        = 98.6;   // [90:0.2:110]
// Diametral print clearance added to bores (1.4 mm = 0.7 mm radial play for PETG)
fit_clearance       = 1.4;    // [0.6:0.1:2.5]

/* [2. 4x FULL-HEIGHT FEMALE THROUGH-NOTCHES (Open Bottom!)] */
// Circumferential width of each female slot (5.6 mm rib + 1.4 mm play = 7.0 mm)
notch_width         = 7.0;    // [5.5:0.1:16.0]
// Radial depth outward from inner_body_d (clears 2.5-8.0 mm variable rib depth)
notch_depth         = 8.2;    // [3.0:0.1:12.0]
// 45 deg preserves maximum wall at rear neck & under 3/8" side ports; 0 = cardinal
notch_start_angle   = 45.0;   // [0, 45]

/* [3. WALL SCREWS & 38-40 mm TOLERANT KEYHOLE ("EYELET") SLOTS] */
// "keyhole" = drop-on eyelet w/ rear pocket | "slotted" = horizontal washer slots (max Z-strength)
mount_type          = "keyhole"; // [keyhole, slotted]
// Nominal center-to-center screw spacing (midpoint of 38 mm wall & 40 mm old mount)
screw_spacing       = 39.0;   // [30:0.5:120]
// Horizontal tolerance inside each keyhole (3.0 mm = +/-1.5 mm -> covers 37.5 to 40.5 mm!)
keyhole_x_play      = 3.0;    // [0:0.5:8.0]
// Screw shank/thread diameter + ~0.6 mm clearance (VERIFY on your wall screws!)
screw_shaft_d       = 4.8;    // [3.0:0.1:8.0]
// Screw head OD + ~1.0 mm clearance for keyhole entry (VERIFY on your wall screws!)
screw_head_d        = 10.7;   // [6.0:0.1:16.0]
// Depth of rear screw-head pocket inside wall plate (keep <= plate_thick - 6.0)
keyhole_pocket_d    = 3.8;    // [2.0:0.2:6.0]
// Vertical push-down lock travel
keyhole_drop        = 10.0;   // [6.0:0.5:16.0]
// Horizontal adjustment travel if mount_type == "slotted"
slot_travel_x       = 6.0;    // [0:0.5:12.0]

/* [4. 1/4-CYLINDER 90-DEGREE WALL JOINT & STANDOFF] */
// "concave" = tangent fillet (best stress flow) | "convex" = quarter-round vault
joint_style         = "concave"; // [concave, convex]
// Radius of the 1/4-cylinder joint under the neck (mm)
joint_radius        = 16.0;   // [8.0:1.0:24.0]
// Clear gap from front of backplate to rear outer edge of ring
wall_clearance      = 28.0;   // [16.0:1.0:42.0]
// Backplate thickness (10.0 mm leaves 6.2 mm solid front web on keyhole mount)
plate_thick         = 10.0;   // [7.0:0.5:14.0]
// Total vertical height of backplate & gussets
plate_height        = 66.0;   // [50.0:1.0:85.0]
// Thickness of left & right outer edge gussets
gusset_thick        = 6.5;    // [4.0:0.5:10.0]

/* [5. RING STRUCTURAL DIMENSIONS] */
// Radial wall thickness around upper collar seat
ring_wall_thick     = 8.5;    // [6.5:0.5:12.0]
// Total vertical height of closed ring collar
ring_height         = 26.0;   // [20.0:1.0:36.0]
// Depth of upper counterbore supporting bowl collar lip
collar_seat_depth   = 7.5;    // [5.0:0.5:12.0]

/* [6. WORKFLOW, PRINT ORIENTATION & A1 MINI CHECK] */
// Print ONLY a 16 mm tall fit-test ring (~12 g PETG, ~10 min) first to verify bowl & ribs!
test_fit_ring_only  = false;
// Flip upside-down so ring top & backplate top sit 100% flush on bed (ZERO supports)
print_upside_down   = true;
// Preview Bambu Lab A1 Mini 180x180mm plate (set FALSE before exporting STL!)
show_a1_mini_bed    = false;

/* [Hidden] */
$fn = 128;

// ---------------- Derived Geometry & Engineering Checks ----------------
inner_collar_d = bowl_collar_od + fit_clearance;
inner_body_d   = bowl_body_od + fit_clearance;
outer_ring_d   = inner_collar_d + 2 * ring_wall_thick;
chamfer_h      = max(0.5, (inner_collar_d - inner_body_d) / 2.0); // True 45-deg self-supporting bevel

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
echo(str("A1 Mini Bed Check (180x180mm) -> X: ", max(plate_width, outer_ring_d), " mm | Y: ", total_depth_y, " mm | Z: ", plate_height, " mm"));
echo(str("Wall-to-Collar-Rim Clearance  -> ", plate_thick + wall_clearance + ring_wall_thick, " mm"));
echo(str("Internal 45-deg Chamfer Height -> ", chamfer_h, " mm (Straight guide bore below: ", eff_ring_h - collar_seat_depth - chamfer_h, " mm)"));
echo(str("Min Outer Ring Wall at Notch  -> ", min_notch_outer_wall, " mm (Recommend >= 6.0 mm)"));
if (mount_type == "keyhole") {
    echo(str("Keyhole Range Covered         -> ", screw_spacing - keyhole_x_play/2, " mm to ", screw_spacing + keyhole_x_play/2, " mm"));
    echo(str("Keyhole Front / Center Webs   -> Front: ", keyhole_front_web, " mm | Center: ", keyhole_center_web, " mm"));
}
if (min_notch_outer_wall < 6.0) {
    echo("WARNING: Outer ring wall behind notch is < 6.0 mm! Increase ring_wall_thick.");
}
if (total_depth_y > 179.0) {
    echo("WARNING: Depth Y exceeds 180 mm A1 Mini square axis! Rotate 45 deg on bed or reduce wall_clearance.");
}
echo("==================================================================");

// ---------------- Support-Free Helper Modules ----------------

// Horizontal bore along Y with 45-deg teardrop pointing -Z (upright) -> +Z_print (upside-down)
module teardrop_y(d, h) {
    r = d / 2.0;
    rotate([-90, 0, 0])
        linear_extrude(height = h)
            union() {
                circle(r = r);
                polygon([
                    [-r * cos(45),  r * sin(45)],
                    [ 0,            r * sqrt(2)],
                    [ r * cos(45),  r * sin(45)]
                ]);
            }
}

// 1/4-cylinder 90-degree joint reinforcement under neck
module quarter_cylinder_joint(width_x, r) {
    if (joint_style == "concave") {
        translate([-width_x / 2.0, plate_thick - 0.1, ring_bottom_z - r])
            difference() {
                cube([width_x, r + 0.1, r + 0.1]);
                translate([-0.5, r + 0.1, 0])
                    rotate([0, 90, 0])
                        cylinder(r = r, h = width_x + 1.0);
            }
    } else {
        intersection() {
            translate([-width_x / 2.0, plate_thick, ring_bottom_z])
                rotate([0, 90, 0])
                    cylinder(r = r, h = width_x);
            translate([-width_x / 2.0 - 0.5, plate_thick - 0.1, ring_bottom_z - r - 0.5])
                cube([width_x + 1.0, r + 0.6, r + 0.6]);
        }
    }
}

// 38-40 mm horizontally tolerant keyhole ("eyelet") with rear pocket & 45-deg teardrop roof
module keyhole_cutout(sx) {
    z_entry = 12.0;
    z_lock  = z_entry + keyhole_drop;
    dx_list = (keyhole_x_play > 0.05) ? [-keyhole_x_play / 2.0, keyhole_x_play / 2.0] : [0];

    // 1. Entry through-hole with 45-deg teardrop
    hull() {
        for (dx = dx_list)
            translate([sx + dx, -0.5, z_entry])
                teardrop_y(d = screw_head_d, h = plate_thick + 1.0);
    }

    // 2. Upper shank through-slot
    hull() {
        for (dx = dx_list) {
            translate([sx + dx, -0.5, z_entry])
                rotate([-90, 0, 0])
                    cylinder(d = screw_shaft_d, h = plate_thick + 1.0);
            translate([sx + dx, -0.5, z_lock])
                rotate([-90, 0, 0])
                    cylinder(d = screw_shaft_d, h = plate_thick + 1.0);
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

// Horizontal slotted washer hole (maximum Z-axis strength)
module slotted_cutout(sx) {
    z_slot = 15.0;
    hull() {
        for (dx = [-slot_travel_x / 2.0, slot_travel_x / 2.0]) {
            translate([sx + dx, -0.5, z_slot])
                teardrop_y(d = screw_shaft_d, h = plate_thick + 1.0);
        }
    }
}

// ---------------- Main Bracket Assembly (Upright) ----------------
module full_bracket_upright() {
    difference() {
        union() {
            // 1. Wall-mounting backplate (top flush at Z = plate_height)
            translate([-plate_width / 2.0, 0, 0])
                cube([plate_width, plate_thick, plate_height]);

            // 2. Monolithic neck bridge + 360-deg closed ring (top flush at Z = plate_height)
            hull() {
                translate([0, ring_center_y, ring_bottom_z])
                    cylinder(d = outer_ring_d, h = eff_ring_h);
                translate([-plate_width / 2.0, 0, ring_bottom_z])
                    cube([plate_width, plate_thick, eff_ring_h]);
            }

            // 3. Reinforced 1/4-cylinder 90-degree wall-to-neck joint
            quarter_cylinder_joint(width_x = neck_span_x + 2.0, r = joint_radius);

            // 4. Outer left & right 45-deg side gussets (clear of 38-40 mm screw columns)
            for (side = [-1, 1]) {
                gx = side * (plate_width / 2.0 - gusset_thick / 2.0);
                hull() {
                    translate([gx - gusset_thick / 2.0, plate_thick - 0.2, ring_bottom_z])
                        cube([gusset_thick, ring_center_y - plate_thick + outer_ring_d * 0.08, 2.0]);
                    translate([gx - gusset_thick / 2.0, plate_thick - 0.2, 2.0])
                        cube([gusset_thick, 2.0, 2.0]);
                }
            }
        }

        // 5. Stepped Inner Bore with True 45-deg Self-Supporting Chamfer
        translate([0, ring_center_y, ring_bottom_z - 0.5]) {
            cylinder(d = inner_body_d, h = eff_ring_h + 1.0);

            translate([0, 0, eff_ring_h - collar_seat_depth - chamfer_h])
                cylinder(d1 = inner_body_d, d2 = inner_collar_d, h = chamfer_h + 0.05);

            translate([0, 0, eff_ring_h - collar_seat_depth])
                cylinder(d = inner_collar_d, h = collar_seat_depth + 1.0);
        }

        // 6. FOUR FULL-HEIGHT FEMALE THROUGH-NOTCHES (100% open top-to-bottom)
        for (i = [0 : 3]) {
            ang = notch_start_angle + i * 90.0;
            translate([0, ring_center_y, ring_bottom_z - 1.0])
                rotate([0, 0, ang])
                    translate([inner_body_d / 2.0 - 1.0, -notch_width / 2.0, 0])
                        cube([notch_depth + 1.0, notch_width, eff_ring_h + 2.0]);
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

// ---------------- Quick 10-Minute Fit-Test Ring (16 mm tall, 0 supports) ----------------
module fit_test_ring() {
    test_h = max(16.0, 4.0 + chamfer_h + 3.0);
    difference() {
        cylinder(d = outer_ring_d, h = test_h);
        translate([0, 0, -0.5])
            cylinder(d = inner_body_d, h = test_h + 1.0);
        translate([0, 0, test_h - 4.0 - chamfer_h])
            cylinder(d1 = inner_body_d, d2 = inner_collar_d, h = chamfer_h + 0.05);
        translate([0, 0, test_h - 4.0])
            cylinder(d = inner_collar_d, h = 4.5);
        for (i = [0 : 3]) {
            ang = notch_start_angle + i * 90.0;
            rotate([0, 0, ang])
                translate([inner_body_d / 2.0 - 1.0, -notch_width / 2.0, -0.5])
                    cube([notch_depth + 1.0, notch_width, test_h + 1.0]);
        }
    }
}

// ---------------- Final Render & Optional A1 Mini Bed Preview ----------------
if (test_fit_ring_only) {
    if (print_upside_down) {
        test_h = max(16.0, 4.0 + chamfer_h + 3.0);
        translate([0, 0, test_h])
            mirror([0, 0, 1])
                fit_test_ring();
    } else {
        fit_test_ring();
    }
} else if (print_upside_down) {
    translate([0, 0, plate_height])
        mirror([0, 0, 1])
            full_bracket_upright();
} else {
    full_bracket_upright();
}

if (show_a1_mini_bed) {
    %translate([-90, -4.5, -1])
        cube([180, 180, 1]);
}
