include <../shared/Constants.scad>
//Spindle for Sprocket Components

module dd_shaft(hgt, dia, offset) {
    difference() {
        cylinder(h=hgt, d=dia, center=true, $fn=32);
        translate([0, dia - offset, 0]) cube([dia, dia, hgt+0.1], center=true);
        translate([0, -(dia - offset), 0]) cube([dia, dia, hgt+0.1], center=true);
    }
}

module spindle() {
     {
        rotate([0, 180, 0]) difference() {
            union() {
                cylinder(h=spindle_length + (collar_thickness*1), d=spindle_outer_dia, $fn=6, center=true);
                translate([0, 0, (spindle_length + spindle_shoulder_width + collar_thickness)/2]) cylinder(h=spindle_shoulder_width, d=spindle_shoulder_dia, $fn=32, center=true);
            }
        translate([0, 0, (spindle_drive_shaft_length + (collar_thickness/2) + 0.1)/2]) dd_shaft(spindle_drive_shaft_length, spindle_dee_shaft_dia, spindle_dee_shaft_offset);
        translate([0, 0, 0]) cylinder(h=spindle_length + collar_thickness + 2, d=spindle_bearing_shaft_dia*1.03, center=true, $fn=6);
        //grub screw hole
        translate([0, spindle_shoulder_dia/2, -spindle_length/2]) rotate([90, 0, 0]) cylinder(h=spindle_shoulder_dia, d=collar_screw_hole_dia, $fn=32, center=true);
        }
    }
}
translate([0, 0, collar_thickness/2]) spindle();
