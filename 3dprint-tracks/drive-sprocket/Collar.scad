include <../shared/Constants.scad>
//Collar to retain Sprocket Components
//Requires an M3x10 flat-bottomed self-tapping screw

module collar() {
    difference() {
        //core
        cylinder(h=collar_thickness, d=spindle_shoulder_dia, $fn=32, center=true);
        //spindle clearance hex hole
        cylinder(h=collar_thickness*2, d=spindle_outer_dia + 0.25, $fn=6, center=true);
        //grub screw hole
        translate([0, spindle_shoulder_dia/2, 0]) rotate([90, 0, 0]) cylinder(h=spindle_shoulder_dia, d=collar_screw_hole_dia, $fn=32, center=true);
        //counterbore
        translate([0, spindle_shoulder_dia - collar_screw_counterbore_depth, 0]) rotate([90, 0, 0]) cylinder(h=spindle_shoulder_dia, d=collar_screw_counterbore_dia, $fn=32, center=true);
    }
}
collar();