include <../shared/Constants.scad>
//Drive Sprocket Shaft
//hex profile to mate with mk2 spindle
//print using PCTG if possible
//slice horizontally, with support

module drive_sprocket_shaft() {
    rotate([0, 180, 0]) union() {
        translate([0, 0, 0]) cylinder(h=spindle_length, d=spindle_bearing_shaft_dia, $fn=6, center=true);
        translate([0, 0, (spindle_length+open_bearing_section_length)/2]) cylinder(h=open_bearing_section_length, d=back_bearing_stub_dia, $fn=64, center=true);
    }
}
rotate([90, 0, 0]) drive_sprocket_shaft();