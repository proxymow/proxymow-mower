//Trapezium Proxymow Target
//Remember to Slice with Top Layers = 0 and gyroid infill to expose texture!
target_width = 212;   //mm
target_length = 170;  //mm
target_radius = 20;  //mm
trap_ratio = 2.5;
echo("Lower Base: ", target_width, "Upper Base: ", target_width/trap_ratio, "Length: ", target_length, "Radius: ", target_radius);

half_target_width = target_width / 2;
half_target_length = target_length / 2;
thickness = 3;// mm

function midpoint(start_x, start_y, finish_x, finish_y) = 
    [(start_x + finish_x)/2, (start_y + finish_y)/2];

function get_point_adistance_along_line(start_x, start_y, finish_x, finish_y, d) =
  let (x_length = finish_x - start_x)
  let (y_length = finish_y - start_y)
  let (line_length = sqrt(x_length^2 + y_length^2))
  let (ratio = d / line_length)
  let (new_x = start_x + (x_length * ratio))
  let (new_y = start_y + (y_length * ratio))
  
  [new_x, new_y];
  
module trapezium() {
    v1_x = -half_target_length;
    v1_y = half_target_width;
    v2_x = -half_target_length;
    v2_y = -half_target_width;
    v3_x = half_target_length;
    v3_y = -half_target_width / trap_ratio;
    v4_x = half_target_length;
    v4_y = half_target_width / trap_ratio;
        
    v12 = get_point_adistance_along_line(v1_x, v1_y, v2_x, v2_y, target_radius);
    v21 = get_point_adistance_along_line(v2_x, v2_y, v1_x, v1_y, target_radius);
    v14 = get_point_adistance_along_line(v1_x, v1_y, v4_x, v4_y, target_radius);
    v41 = get_point_adistance_along_line(v4_x, v4_y, v1_x, v1_y, target_radius);
    v23 = get_point_adistance_along_line(v2_x, v2_y, v3_x, v3_y, target_radius);
    v32 = get_point_adistance_along_line(v3_x, v3_y, v2_x, v2_y, target_radius);
    v34 = get_point_adistance_along_line(v3_x, v3_y, v4_x, v4_y, target_radius);
    v43 = get_point_adistance_along_line(v4_x, v4_y, v3_x, v3_y, target_radius);
    v12m = midpoint(v12[0], v12[1], v23[0], v23[1]);
    v23m = midpoint(v34[0], v34[1], v21[0], v21[1]);
    v34m = midpoint(v32[0], v32[1], v41[0], v41[1]);
    v41m = midpoint(v43[0], v43[1], v12[0], v12[1]);

    linear_extrude(height=thickness, center=false) polygon(
        [
            v12,
            v12m,
            v21,
            v23,
            v23m,
            v32,
            v34,
            v34m,
            v43,
            v41,
            v41m,
            v14
        ]
    );
    
    //Uncomment following block for construction overlay
    /*
    color("black") translate([v1_x, v1_y]) circle(target_radius);
    color("black") translate([v2_x, v2_y]) circle(target_radius);
    color("black") translate([v3_x, v3_y]) circle(target_radius);
    color("black") translate([v4_x, v4_y]) circle(target_radius);

    color("red") polygon(
    [
        [v1_x, v1_y],
        [v2_x, v2_y],
        [v3_x, v3_y],
        [v4_x, v4_y],
        [v1_x, v1_y]
    ]
    );
    color("green") polygon(
        [
            v12,
            v12m,
            v21,
            v23,
            v23m,
            v32,
            v34,
            v34m,
            v43,
            v41,
            v41m,
            v14,
            v12
        ]
    );
    color("pink") translate(v12) circle(target_radius/4);
    color("green") translate(v21) circle(target_radius/4);
    color("pink") translate(v23) circle(target_radius/4);
    color("green") translate(v32) circle(target_radius/4);
    color("pink") translate(v34) circle(target_radius/4);
    color("green") translate(v43) circle(target_radius/4);
    color("pink") translate(v41) circle(target_radius/4);
    color("green") translate(v14) circle(target_radius/4);

    color("blue") translate(v12m) circle(target_radius/4);
    color("blue") translate(v23m) circle(target_radius/4);
    color("blue") translate(v34m) circle(target_radius/4);
    color("blue") translate(v41m) circle(target_radius/4);

    color("white") translate([v1_x, v1_y]) text("V1",halign="center",valign="center");
    color("white") translate([v2_x, v2_y]) text("V2",halign="center",valign="center");
    color("white") translate([v3_x, v3_y]) text("V3",halign="center",valign="center");
    color("white") translate([v4_x, v4_y]) text("V4",halign="center",valign="center");
    */
}


trapezium();
