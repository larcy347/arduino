// Parametric floating enclosure for a micro:bit pool-alarm demonstrator.
// Set part to 0 (base), 1 (lid), 2 (assembled), or 3 (transmitter electronics).

part = 0;

$fn = 64;

// Main enclosure dimensions (mm).
body_x = 145;
body_y = 115;
body_h = 64;
body_corner_r = 14;
wall = 8;
floor = 4;

flange_x = 157;
flange_y = 127;
flange_h = 7;
flange_bottom = 58;
flange_corner_r = 16;

lid_thickness = 4;
lid_lip_h = 3;
lid_lip_clearance = 1.5;
lid_screw_clearance = 3.4;
base_screw_pilot = 2.4;

// Components may vary; adjust these to the actual micro:bit and battery pack.
board_x = 52;
board_y = 42;
board_hole_x = board_x - 4;
board_hole_y = board_y - 4;
battery_x = 53;
battery_y = 35;
battery_center_x = 31;
board_center_x = -31;

inner_x = body_x - 2 * wall;
inner_y = body_y - 2 * wall;

module rounded_profile(x, y, r) {
    offset(r = r)
        square([x - 2 * r, y - 2 * r], center = true);
}

module rounded_prism(x, y, h, r, z = 0) {
    translate([0, 0, z])
        linear_extrude(height = h)
            rounded_profile(x, y, r);
}

module screw_positions() {
    for (x = [-72, 72], y = [-57, 57])
        translate([x, y, 0])
            children();
}

module base() {
    difference() {
        union() {
            difference() {
                union() {
                    rounded_prism(body_x, body_y, body_h, body_corner_r);
                    rounded_prism(flange_x, flange_y, flange_h, flange_corner_r,
                        flange_bottom);
                }

                // Interior cavity, open at the top.
                rounded_prism(inner_x, inner_y, body_h - floor + 1,
                    body_corner_r - wall, floor);

                // Continuous gasket groove in the flange's upper face.
                translate([0, 0, flange_bottom + flange_h - 2.2])
                    linear_extrude(height = 2.3)
                        difference() {
                            rounded_profile(153, 123, 15);
                            rounded_profile(149, 119, 13);
                        }

                // Lid fastener pilot holes for plastic-threading screws.
                screw_positions()
                    translate([0, 0, flange_bottom - 0.1])
                        cylinder(h = flange_h + 0.2, d = base_screw_pilot);
            }

            // Micro:bit mounting posts; pilot holes are cut below.
            for (x = [-board_hole_x / 2, board_hole_x / 2],
                 y = [-board_hole_y / 2, board_hole_y / 2])
                translate([board_center_x + x, y, floor])
                    cylinder(h = 8, d = 6);

            // Low retaining rails for a common 2xAAA battery pack.
            for (x = [-battery_x / 2, battery_x / 2])
                translate([battery_center_x + x - 1.5, -battery_y / 2, floor])
                    cube([3, battery_y, 7]);
            for (y = [-battery_y / 2, battery_y / 2])
                translate([battery_center_x - battery_x / 2, y - 1.5, floor])
                    cube([battery_x, 3, 7]);

            // Ballast pocket for a small washer or coin.
            difference() {
                translate([0, 0, floor])
                    cylinder(h = 6, d = 36);
                translate([0, 0, floor - 0.1])
                    cylinder(h = 6.2, d = 30);
            }
        }

        // Board mounting pilot holes.
        for (x = [-board_hole_x / 2, board_hole_x / 2],
             y = [-board_hole_y / 2, board_hole_y / 2])
            translate([board_center_x + x, y, floor - 0.1])
                cylinder(h = 8.2, d = 2.2);
    }
}

module lid() {
    difference() {
        union() {
            rounded_prism(flange_x, flange_y, lid_thickness, flange_corner_r);

            // Shallow locating lip fits inside the enclosure opening.
            translate([0, 0, lid_thickness])
                linear_extrude(height = lid_lip_h)
                    difference() {
                        rounded_profile(inner_x - 2 * lid_lip_clearance,
                            inner_y - 2 * lid_lip_clearance,
                            body_corner_r - wall);
                        rounded_profile(inner_x - 2 * lid_lip_clearance - 5,
                            inner_y - 2 * lid_lip_clearance - 5,
                            body_corner_r - wall - 2.5);
                    }
        }

        screw_positions()
            translate([0, 0, -0.1])
                cylinder(h = lid_thickness + 0.2, d = lid_screw_clearance);
    }
}

module transmitter_electronics() {
    // Display-only mockups; this part is for the interactive viewer, not printing.
    translate([board_center_x, 0, floor + 8])
        union() {
            rounded_prism(board_x, board_y, 1.6, 3);

            // USB connector mockup.
            translate([-3, board_y / 2 - 1, 1.6])
                cube([13, 7, 5]);

            // LED matrix and two buttons.
            for (x = [-2:2], y = [-2:2])
                translate([x * 4, -5 + y * 4, 1.6])
                    cylinder(h = 0.8, d = 2.1);
            for (x = [-15, 15])
                translate([x, -board_y / 2 + 8, 1.6])
                    cylinder(h = 1.5, d = 5);
        }

    // Battery holder mockup seated inside the retaining rails.
    translate([battery_center_x, 0, floor + 7])
        union() {
            rounded_prism(battery_x, battery_y, 3, 4);
            translate([0, 0, 3])
                rounded_prism(battery_x - 4, battery_y - 4, 12, 3);
        }
}

if (part == 0) {
    base();
} else if (part == 1) {
    lid();
} else if (part == 2) {
    base();
    translate([0, 0, flange_bottom + flange_h + lid_thickness])
        rotate([180, 0, 0])
            lid();
} else if (part == 3) {
    transmitter_electronics();
} else {
    assert(false, "Set part to 0 (base), 1 (lid), 2 (assembled), or 3 (electronics).");
}
