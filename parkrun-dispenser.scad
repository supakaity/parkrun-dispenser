// Australian Parkrun Token Dispenser v1
// Dimensions: 64mm x 24mm x 0.78mm

/* [Global] */

// The number of tokens you want to hold
num_tokens = 100;

// Part
part = "all"; // [all:Everything all together,holder:The token holder,pusher:Token pusher,tokens:Token stack,token:Single token,cap:Bottom cap]

// Attribution
attribution = true;

/* [Tokens] */

// Default for Australian tokens is 64mm long
token_length = 64;

// Default for Australian tokens is 24mm wide
token_width = 24;

// Default for Australian tokens is 0.78mm (Credit-card width)
token_thickness = 0.78;

/* [Hidden] */

corner_radius = 3;
hole_diameter = 4;
hole_offset_from_end = 6;

buffer_height = 30;
token_spacing = 0.02;

wall_thickness = 2.5;
margin = 0.5;
bottom_clearance = 0.5;

vertical_groove_width = 15;
vertical_groove_depth = 1.5;
vertical_slit_width = 5;
vertical_slit_depth = 3;

total_height = num_tokens * token_thickness + (num_tokens - 1) * token_spacing + buffer_height + wall_thickness;

total_width = token_width + 2 * margin + 2 * wall_thickness;
total_length = token_length + 2 * margin + 2 * wall_thickness;


module parkrun_token() {
    difference() {
        // Token body with rounded corners
        hull() {
            // Bottom left corner
            translate([corner_radius, corner_radius, 0])
                cylinder(h=token_thickness, r=corner_radius, $fn=32);
            
            // Bottom right corner
            translate([token_length - corner_radius, corner_radius, 0])
                cylinder(h=token_thickness, r=corner_radius, $fn=32);
            
            // Top left corner
            translate([corner_radius, token_width - corner_radius, 0])
                cylinder(h=token_thickness, r=corner_radius, $fn=32);
            
            // Top right corner
            translate([token_length - corner_radius, token_width - corner_radius, 0])
                cylinder(h=token_thickness, r=corner_radius, $fn=32);
        }
        
        // Punch hole
        translate([hole_offset_from_end, token_width/2, -0.1])
            cylinder(h=token_thickness + 0.2, d=hole_diameter, $fn=32);
    }
}

// Token stack module
module token_stack(spacing = token_spacing) {
    for (i = [0:num_tokens-1]) {
        translate([0, 0, i * (token_thickness + spacing)])
            parkrun_token();
    }
}

module band_profile() {
    union() {
        hull() {
            translate([0.5,0,0])
                square([1.5,3]);
            translate([0,2,0])
                square([5,1]);
        }
        hull() {
            translate([3,0,0])
                square([1.5,3]);
            translate([0,2,0])
                square([5,1]);
       }
   }
}

module flange_profile(r = 1, a = 15, in = 0.1, out = 0.1) {
    square([r, in]);
    
    translate([0, in, 0])
        arc(r1 = -r, a1 = 180, a2 = 180+a);
    
    translate([0, in, 0])
        rotate([0, 0, a])
            square([r, out]);
}


// Groove profile module - rectangle with quarter-circle cutout
module groove_profile() {
    profile_width = 10;  // Width of the rectangle
    profile_height = 2.6; // Height of the rectangle
    cutout_radius = 2.5;  // Radius of the quarter-circle cutout
    
    intersection() {
        translate([0,-profile_height,0])
            square([profile_width, profile_height*2]);

        union() {
            difference() {
                // Main rectangle
                square([profile_width, profile_height]);
                
                // Quarter-circle cutout at bottom-left
                translate([profile_width, 0, 0])
                    circle(r=cutout_radius, $fn=32);
            }
            
            scale([1,0.2,0])
                circle(r = profile_width - cutout_radius, $fn=32);
        }
    }
}

module logo(scale_factor = 0.3) {
    scale([scale_factor, scale_factor, 1])
    union() {
        polygon([ [27.7290, 5.7400], [30.6170, 5.7400], [30.7880, 6.5590], [29.3980, 7.4660], [29.8170, 19.9320], [22.9610, 17.9520], [23.0220, 16.7930], [23.9540, 16.3820], [25.2410, 18.2330], [27.9260, 18.4950], [27.7840, 6.7100], [24.5180, 6.8970], [24.7360, 14.6360], [17.9160, 14.3510], [18.0670, 17.0220], [17.3300, 17.0220], [16.7610, 14.9300], [15.2300, 13.6260], [16.3920, 12.7320], [16.5460, 6.7330], [13.8510, 7.0280], [9.9920, 18.2730], [8.7930, 17.9490], [4.8410, 7.6400], [2.9100, 4.5300], [7.6540, 5.2460], [7.7560, 6.1410], [5.5010, 6.2150], [6.9070, 10.1770], [9.9580, 10.5170], [9.7900, 11.3940], [7.2540, 11.2610], [9.3930, 16.5860], [11.7640, 7.4150], [10.0690, 6.5950], [10.0500, 5.7190], [18.9160, 5.7010], [18.9810, 6.6410], [17.7890, 7.8070], [17.8390, 13.3970], [22.9530, 13.1660], [23.0970, 7.3900], [21.9530, 5.5690], [27.5660, 5.7490] ]);
        polygon([ [29.8980, 10.3720], [32.5800, 13.2650], [31.7270, 14.5640], [35.4610, 14.6400], [31.3080, 10.7350], [37.5420, 3.0700], [43.9980, 3.1900], [45.4130, 3.6790], [47.0680, 5.7970], [44.6750, 12.8900], [43.4870, 14.4270], [47.3530, 14.5410], [46.1920, 13.1960], [47.8690, 7.5870], [50.1360, 13.1230], [48.5340, 13.7790], [48.6120, 14.4830], [52.1740, 14.4270], [47.2400, 3.8870], [45.0360, 2.1280], [36.7390, 1.8710], [32.1450, 7.2680] ]);
        polygon([ [56.0580, 5.6250], [54.0050, 6.2150], [52.7710, 7.6910], [52.9140, 11.9610], [55.0720, 13.9060], [58.3260, 13.4500], [58.4400, 17.9170], [57.3360, 19.3790], [60.1560, 19.9320], [59.7940, 11.1980], [56.5670, 12.5110], [54.4850, 11.7370], [54.3030, 8.0900], [55.4060, 7.1000], [58.0680, 7.6140], [58.9990, 10.0960], [59.8740, 9.9540], [59.6170, 6.8470], [56.1440, 5.6250] ]);
        polygon([ [38.2970, 11.7120], [39.0050, 14.4780], [39.9040, 14.8970], [42.5750, 10.5410], [38.7320, 8.8680], [38.5090, 6.7520], [42.6880, 6.6560], [42.4090, 8.1970], [40.0070, 7.9100], [40.4760, 8.7300], [42.9050, 9.3460], [44.7010, 6.2110], [43.9910, 5.6460], [37.2980, 5.8260], [37.8740, 9.6150], [40.9590, 11.0200], [39.9510, 13.0460], [39.3150, 12.1300], [39.7390, 10.9940], [38.6510, 10.9180], [38.2960, 11.7090] ]);
        polygon([ [62.1100, 11.7120], [62.8220, 14.4870], [63.7160, 14.8970], [66.3860, 10.5780], [65.9120, 9.8050], [62.5450, 8.8680], [62.2850, 6.7850], [66.5000, 6.6560], [66.2220, 8.1970], [63.8200, 7.9100], [64.2880, 8.7300], [66.7840, 9.3380], [68.4310, 6.0250], [61.0800, 5.8530], [61.6860, 9.6150], [64.7720, 11.0200], [63.7940, 13.0380], [63.1260, 12.1200], [63.5510, 10.9940], [62.4640, 10.9180], [62.1080, 11.7090] ]);
    }
}

module thumb_groove() {
    rotate_extrude(angle=180, $fn=64) groove_profile();

    translate([-0.001, 0.001, 0])
    rotate([90, 0, 0])
        linear_extrude(height=30, center=false)
            groove_profile();

    translate([0.001, -29.999, 0])
        rotate([90, 0, 180])
            linear_extrude(height=30, center=false)
                groove_profile();
}

module cutout_flange(width, offset) {
    tol = 0.001;
    translate([0, offset, 0])
    difference() {
        translate([(total_length - width) / 2 - 1 + tol, 0, 0-tol])
            color("cyan")
                cube([width+2 - 2*tol, 1.6 - 2*tol, 4 - 2*tol]);

        union() {
            translate([(total_length - width) / 2 + width + 5 + tol, 1.6 + 0.1, 4])
                color("purple")
                    rotate([-90, 0, 180])
                        linear_extrude(1.8)
                            flange_profile(5, 30, 1, 1);

            translate([(total_length - width) / 2 - 5 - tol, 0 - 0.1, 4])
                color("purple")
                    rotate([-90, 0, 0])
                        linear_extrude(1.8)
                            flange_profile(5, 30, 1, 1);
        }
    }
}
                
// Holder module
module token_holder() {
    holder_inner_length = token_length + 2 * margin;
    holder_inner_width = token_width + 2 * margin;
    holder_inner_height = total_height + margin + bottom_clearance;
    
    holder_outer_length = holder_inner_length + 2 * wall_thickness;
    holder_outer_width = holder_inner_width + 2 * wall_thickness;
    holder_outer_height = holder_inner_height + wall_thickness;
    
    // Dispensing slot parameters
    slot_width = 25;
    slot_height = token_thickness + 0.5; // Slightly larger than token thickness for easy dispensing
    // Position slot where the top token actually sits (just below the top wall)
    slot_z_position = holder_outer_height - wall_thickness - slot_height;
        
    difference() {
        // Outer shell with rounded corners
        hull() {
            // Bottom left corner
            translate([corner_radius, corner_radius, 0])
                cylinder(h=holder_outer_height, r=corner_radius, $fn=32);
            
            // Bottom right corner
            translate([holder_outer_length - corner_radius, corner_radius, 0])
                cylinder(h=holder_outer_height, r=corner_radius, $fn=32);
            
            // Top left corner
            translate([corner_radius, holder_outer_width - corner_radius, 0])
                cylinder(h=holder_outer_height, r=corner_radius, $fn=32);
            
            // Top right corner
            translate([holder_outer_length - corner_radius, holder_outer_width - corner_radius, 0])
                cylinder(h=holder_outer_height, r=corner_radius, $fn=32);
        }
        
        // Inner cavity for tokens (open bottom)
        translate([wall_thickness, wall_thickness, -0.1])
            cube([holder_inner_length, holder_inner_width, holder_inner_height + 0.1]);
        
        // Dispensing slot at narrow front end - allows token to slide out lengthwise
        // The slot is 25mm wide and cuts through just the front narrow wall (at X=0)
        translate([-0.1, (holder_outer_width - slot_width)/2, slot_z_position])
            cube([wall_thickness + margin + 0.2, slot_width, slot_height]);

        // Front thumb groove (pull)
        color("green")
            translate([5.99, total_width/2, total_height+0.95])
                rotate([0, 0, -90])
                    thumb_groove();

        // Rear thumb groove (push)
        color("green")
            translate([total_length - 15.99, total_width/2, total_height+0.95])
                rotate([0, 0, 90])
                    thumb_groove();
        
        // Side grooves
        color("red")
        translate([holder_outer_length/2 - vertical_groove_width/2, -0.1, -0.1])
            cube([vertical_groove_width, vertical_groove_depth + 0.1, holder_outer_height - 15.5]);
        
        color("red")
        translate([holder_outer_length/2 - vertical_groove_width/2, holder_outer_width - vertical_groove_depth, -0.1])
            cube([vertical_groove_width, vertical_groove_depth + 0.1, holder_outer_height - 15.5]);

        cutout_flange(vertical_groove_width, -0.11);
        cutout_flange(vertical_groove_width, total_width - 1.4);

            
        // Narrow slits through side walls
        color("blue")
        translate([holder_outer_length/2 - vertical_slit_width/2, -0.1, -0.1])
            cube([vertical_slit_width, wall_thickness + 0.2, holder_outer_height - 12.5]);
        
        color("blue")
        translate([holder_outer_length/2 - vertical_slit_width/2, holder_outer_width - wall_thickness -0.1, -0.1])
            cube([vertical_slit_width, wall_thickness + 0.2, holder_outer_height - 12.5]);

        cutout_flange(vertical_slit_width, 1.4);
        cutout_flange(vertical_slit_width, total_width - 2.6);
            
        // Rubber band groove at top
        translate([total_length / 2 - 2.5, total_width+0.5, total_height+2.75])
            color("orange")
                rotate([90,0,0])
                    linear_extrude(total_width + 1)
                        band_profile();

        // Arrow pointing to exit
        arrow_length = 15;
        arrow_width = 8;
        arrow_height = 2.5;
        
        translate([total_length/2 - 5, total_width/2, holder_outer_height-0.5])
        rotate([0,0,180])
        union() {
            // Arrow shaft
            translate([0, -1.5, 0])
                cube([arrow_length - 4, 3, arrow_height]);
            
            // Arrow head (triangle)
            translate([arrow_length - 4, 0, 0])
                linear_extrude(height=arrow_height)
                    polygon(points=[
                        [0, -arrow_width/2],
                        [4, 0],
                        [0, arrow_width/2]
                    ]);
        }
        
        if (attribution) {
            // Embossed logo on back side
            translate([total_length - 22, total_width - wall_thickness + 0.3, 3])
                rotate([90, 0, 0])
                    linear_extrude(height=1.5)
                    union(){
                        logo(0.25);
                    }
                    
            translate([total_length - 22, total_width - wall_thickness + 0.1, 3])
                rotate([90, 0, 0])
                    linear_extrude(height=1.5)
                    union() {
                        translate([0.5, 8, 0])
                        text("Dispenser v1.1", size=1, font="Open Sans", $fn=36);

                        translate([0.5, 5.2, 0])
                        text("Design by:", size=1.5, font="Open Sans", $fn=36);

                        translate([0.5, 0.8, 0])
                            square([17,0.2]);
                    }
        }

    }
    
    color("purple") {
        translate([-0.5, total_width/4, 1.5])
            rotate([0, 45, 0])
                cube([1, total_width/2, 1]);

        translate([total_length - 0.75, total_width/4, 1.5])
            rotate([0, 45, 0])
                cube([1, total_width/2, 1]);
    }

}

// Bottom cap module
module bottom_cap() {
    cap_thickness = 1;
    cap_wall_height = 3; // Height of walls that go up around holder
        
    
    difference() {
        // Main cap body with rounded corners
        translate([corner_radius,corner_radius,0])
        hull() {
            translate([0, 0, 0])
                cylinder(h=cap_thickness + cap_wall_height, r=corner_radius, $fn=32);
            
            translate([total_length - corner_radius*2 + cap_thickness*2, 0, 0])
                cylinder(h=cap_thickness + cap_wall_height, r=corner_radius, $fn=32);
            
            translate([0, total_width - corner_radius*2 + cap_thickness*2, 0])
                cylinder(h=cap_thickness + cap_wall_height, r=corner_radius, $fn=32);
            
            translate([total_length - corner_radius*2 + cap_thickness*2, total_width - corner_radius*2 + cap_thickness*2, 0])
                cylinder(h=cap_thickness + cap_wall_height, r=corner_radius, $fn=32);
        }
        
        translate([cap_thickness, cap_thickness, cap_thickness])
        union() {
        token_holder();
        translate([0,0,2.5])
        token_pusher();
        };
    }
}

module token_pusher() {
    difference() {
        union() {
            difference() {
                translate([wall_thickness + margin+2, wall_thickness + margin+2, 0])
                    linear_extrude(buffer_height)
                        minkowski() {
                            square([token_length - 4, token_width - 4]);
                            circle(2, $fn=16);
                        };
                        
                translate([wall_thickness + margin+2, wall_thickness + margin+2, -wall_thickness])
                    cube([(token_length - 8)/2, (token_width - 6)/2, buffer_height]);

                translate([wall_thickness + margin+2 + token_length/2, wall_thickness + margin+2, -wall_thickness])
                    cube([(token_length - 8)/2, (token_width - 6)/2, buffer_height]);
                        
                translate([wall_thickness + margin+2, wall_thickness + margin+1 + token_width/2, -wall_thickness])
                    cube([(token_length - 8)/2, (token_width - 6)/2, buffer_height]);

                translate([wall_thickness + margin+2 + token_length/2, wall_thickness + margin+1 + token_width/2, -wall_thickness])
                    cube([(token_length - 8)/2, (token_width - 6)/2, buffer_height]);
            
            };

            hull() {
                translate([(total_length - vertical_slit_width + 0.2) / 2, -4, 0])
                cube([vertical_slit_width - 0.2, total_width+8, 8]);

                translate([(total_length - vertical_slit_width + 0.2) / 2, -1, 0])
                cube([vertical_slit_width - 0.2, total_width+2, 20]);
            };

            translate([(total_length - vertical_groove_width + 0.2) / 2, -0.75, 0])
                cube([vertical_groove_width - 0.2, 2, 17]);

            translate([(total_length - vertical_groove_width + 0.2) / 2, total_width - 1.25, 0])
                cube([vertical_groove_width - 0.2, 2, 17]);

        };

        color("cyan") {
            translate([(total_length - vertical_groove_width + 0.2) / 2, -1.76, -0.01])
            cube([vertical_groove_width - 0.2, 1, 6]);

            translate([(total_length - vertical_groove_width + 0.2) / 2, total_width - -0.76, -0.01])
            cube([vertical_groove_width - 0.2, 1, 6]);
        };
    };
}



if (part == "holder") {
    token_holder();
}
if (part == "pusher") {
    token_pusher();
}
if (part == "tokens") {
    token_stack(0.5);
}
if (part == "token") {
    parkrun_token();
}
if (part == "cap") {
    bottom_cap();
}
if (part == "all") {
    color("beige") translate([0.5,0.5,20]) token_holder();
    color("grey") translate([0.5,0.5,5]) token_pusher();
    translate([wall_thickness + margin, wall_thickness + margin, buffer_height])
        color("cyan")
            translate([0.5,0.5,10])
                token_stack();
    translate([-0.15 - 0.4, -0.15 - 0.4, -2])
        color("brown")
            bottom_cap();
}

if (part == "_groove") {
    groove_profile();
}

if (part == "_band") {
    band_profile();
}

if (part == "_flange") {
    flange_profile(0.1);
}



//////// Library functions:

// https://raw.org/snippet/circular-sector-and-arcs-with-openscad/
//
// Annular sector module for OpenSCAD
// r1, r2: radii in any order (inner/outer auto-detected)
// a1, a2: start/end angles (degrees; any order; wrap handled)
// res: number of segments per 360 degree (quality); or set $fn globally
module arc(r1, r2 = 0, a1 = 0, a2 = 90, $fn = 128) {
  r0 = min(r1, r2);
  r1 = max(r1, r2);

  function N(a) = (a % 360 + 360) % 360;
  function pts(R, A, S, K) = [ for (i = [0:K]) [ R * cos(A + S * i / K), R * sin(A + S * i / K) ] ];

  a = N(a1);
  b = N(a2);
  s = let(d = (b - a) % 360) (d < 0 ? d + 360 : d);   // sweep in [0,360)

  if (s == 0) {
      difference() {
          circle(r = r1, $fn = $fn);
          if (r0 > 0) circle(r = r0, $fn = $fn);
      }
  } else {
      k = max(3, ceil($fn * s / 360));
      polygon(concat(pts(r1, a,  s, k), pts(r0, b, -s, k)));
  }
}
