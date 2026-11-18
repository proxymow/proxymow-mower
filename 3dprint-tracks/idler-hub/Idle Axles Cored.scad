include <../shared/Constants.scad>
//Idler Axles
//suggest slicing with 50% infill?
//print using PCTG if possible
//insert metal core
//use washers at both ends, and one E Clip

core_hole_dia = 2.1;// for a 2.0mm welding rod
leadin_hole_dia = 2.15;//mm

module idle_axle() {
    translate([0, 0, -idle_rod_dia/2.5]) difference() {
        translate([0, 0, idle_rod_dia/2.5]) union() {
            //axle
            translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(h=idle_rod_length, d=idle_rod_dia, $fn=64);
            //end stop
            translate([-idle_rod_cap_length, 0, 0]) rotate([0, 90, 0]) cylinder(h=idle_rod_cap_length, d=idle_rod_dia*1.75, $fn=64);
            //clip slot
            translate([idle_rod_length, 0, 0]) rotate([0, 90, 0]) cylinder(h=idle_rod_clip_width, d=idle_rod_clip_dia, $fn=64);
            //clip retainer
            translate([idle_rod_length+idle_rod_clip_width, 0, 0]) rotate([0, 90, 0]) cylinder(h=idle_rod_clip_width, d=idle_rod_dia, $fn=64);
        }
        //flat bottom
        translate([-idle_rod_length, -idle_rod_length/2, -idle_rod_length]) cube([idle_rod_length * 3, idle_rod_length, idle_rod_length], center=false);
        //core hole
        translate([0, 0, idle_rod_dia/2.5]) rotate([0, 90, 0]) cylinder(h=idle_rod_length*3, d=core_hole_dia, $fn=32, center=true);
        //lead-in hole
        translate([-idle_rod_length/2, 0, idle_rod_dia/2.5]) rotate([0, 90, 0]) cylinder(h=idle_rod_length, d=leadin_hole_dia, $fn=32, center=true);
    }
}
for(n=[0:1:3]) {
    translate([0, n * 12, idle_rod_dia/2.5]) idle_axle();
}