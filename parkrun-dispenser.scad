// Australian Parkrun Token Dispenser v1
// Dimensions: 64mm x 24mm x 0.78mm

/* [Part] */

// Which part do you want to view?
part = "all"; // [all:Everything all together,holder:The token holder,pusher:Token pusher,loader:Token loader,loadstick:Loader stick,loadcap:Loader stick cap,tokens:Token stack,token:Single token,cap:Bottom cap,poker:Token poker,sorter:Token sorter,stick:Sorter stick,sorter-all:All sorter assembly,inlays-int:Numbers inlays top,inlays-ext:Numbers inlays bottom,mask:Paint mask,scraper:Paint scraper]


/* [Design] */

// The number of tokens you want to hold
num_tokens = 80;

// Attribution
attribution = true;

/* [Tokens] */

// Default for Australian tokens is 64mm long
token_length = 64;

// Default for Australian tokens is 24mm wide
token_width = 24;

// Default for Australian tokens is 0.78mm (Credit-card width)
token_thickness = 0.78;

// When ejecting tokens we want a tiny bit of wiggle room
token_gap = 0.2;

/* [Mask] */

// The number of tokens we'll be putting in a holder
mask_size = 80;

// Which mask lot are we doing
mask_lot = 1;

/* [Hidden] */

_version = "1.3";

corner_radius = 3;
hole_diameter = 5;
hole_offset_from_end = 5;

buffer_height = 30;
token_spacing = 0.02;

wall_thickness = 2.5;
margin = 1;
bottom_clearance = 0.5;

vertical_groove_width = 15;
vertical_groove_depth = 1.5;
vertical_slit_width = 5;
vertical_slit_depth = 3;

cap_thickness = 1.2;
cap_wall_height = 5;
cap_top_radius = corner_radius + cap_thickness/3;
cap_radius = corner_radius + 1.25*cap_thickness;

total_height = (num_tokens+5) * token_thickness + (num_tokens - 1) * token_spacing + buffer_height + wall_thickness;

total_width = token_width + 2 * margin + 2 * wall_thickness;
total_length = token_length + 2 * margin + 2 * wall_thickness;

holder_inner_length = token_length + 2 * margin;
holder_inner_width = token_width + 2 * margin;
holder_inner_height = total_height + margin + bottom_clearance;

holder_outer_length = holder_inner_length + 2 * wall_thickness;
holder_outer_width = holder_inner_width + 2 * wall_thickness;
holder_outer_height = holder_inner_height + wall_thickness;

top_rounding = 3;

// Dispensing slot parameters
slot_width = 25;
slot_height = token_thickness + 0.5; // Slightly larger than token thickness for easy dispensing
// Position slot where the top token actually sits (just below the top wall)
slot_z_position = holder_outer_height - wall_thickness - slot_height;

// Sorter params
sorter_spacing = 5;

sorter_length = 20*(token_thickness + sorter_spacing) + wall_thickness * 4;
sorter_width = token_width + wall_thickness * 2;
sorter_height = 10;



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
module token_stack(spacing = token_spacing, number = num_tokens) {
    for (i = [0:number-1]) {
        translate([0, 0, i * (token_thickness + spacing)])
            parkrun_token();
    }
}

module band_tooth_profile(w = 1.5) {
    hull() {
        translate([w/2, 0, 0])
            square([w, 3]);

        translate([0, 2, 0])
            square([2*w, 1]);
    }
}

module band_profile(w = 1.5) {
    union() {
        band_tooth_profile(w);
        
        translate([1.5*w, 0, 0])
            band_tooth_profile(w);
   }
}

function band_profile_width(w = 1.5) = 3.5 * w;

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
            
            scale([1,0.5,0])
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

module token_holder_shell(offset = 0, height_offset = 0) {
    hh = holder_outer_height - top_rounding;

    union() {
        hull() {
            // Bottom left corner
            translate([corner_radius, corner_radius, 0])
                cylinder(h=hh + height_offset, r=corner_radius+offset, $fn=32);
            
            // Bottom right corner
            translate([holder_outer_length - corner_radius, corner_radius, 0])
                cylinder(h=hh + height_offset, r=corner_radius+offset, $fn=32);
            
            // Top left corner
            translate([corner_radius, holder_outer_width - corner_radius, 0])
                cylinder(h=hh + height_offset, r=corner_radius+offset, $fn=32);
            
            // Top right corner
            translate([holder_outer_length - corner_radius, holder_outer_width - corner_radius, 0])
                cylinder(h=hh + height_offset, r=corner_radius+offset, $fn=32);
        }
        
        hull() {
            translate([top_rounding, top_rounding, hh+height_offset])
                sphere(top_rounding+offset, $fn = 32);

            translate([holder_outer_length - top_rounding, top_rounding, hh+height_offset])
                sphere(top_rounding+offset, $fn = 32);

            translate([top_rounding, holder_outer_width - top_rounding, hh+height_offset])
                sphere(top_rounding+offset, $fn = 32);

            translate([holder_outer_length - top_rounding, holder_outer_width - top_rounding, hh+height_offset])
                sphere(top_rounding+offset, $fn = 32);

        }
    }
}

module token_holder_cavity() {
    translate([wall_thickness, wall_thickness, -0.1])
        cube([holder_inner_length, holder_inner_width, holder_inner_height + 0.1]);
}

function isocolese_right_side(hypotenuse) =
    hypotenuse / sqrt(2);

module token_holder_cap_grips(offset = 0, w = 1.25, l = 1) {
    a = isocolese_right_side(w);
    
    ll = total_width / 2 * l;
    in = (total_width - ll)/2;
    
    color("purple") {
        translate([-a - offset, in, 1.5])
            rotate([0, 45, 0])
                cube([w, ll, w]);

        translate([total_length - a + offset, in, 1.5])
            rotate([0, 45, 0])
                cube([w, ll, w]);
    }
}

module cutouts(offset = 0.25) {
    // Wide slits on side wall
    color("red")
        translate([holder_outer_length/2 - vertical_groove_width/2 - offset, -0.1, -0.1])
            cube([vertical_groove_width + 2*offset, vertical_groove_depth + 0.1, holder_outer_height - 15.5]);
        
    color("red")
        translate([holder_outer_length/2 - vertical_groove_width/2 - offset, holder_outer_width - vertical_groove_depth, -0.1])
            cube([vertical_groove_width + 2*offset, vertical_groove_depth + 0.1, holder_outer_height - 15.5]);

    cutout_flange(vertical_groove_width + 2*offset, -0.11);
    cutout_flange(vertical_groove_width + 2*offset, total_width - 1.4);

    // Narrow slits through side walls
    color("blue")
        translate([holder_outer_length/2 - vertical_slit_width/2 - offset, -0.1, -0.1])
            cube([vertical_slit_width + 2*offset, wall_thickness + 0.2, holder_outer_height - 12.5]);
        
    color("blue")
        translate([holder_outer_length/2 - vertical_slit_width/2 - offset, holder_outer_width - wall_thickness -0.1, -0.1])
            cube([vertical_slit_width + 2*offset, wall_thickness + 0.2, holder_outer_height - 12.5]);
            
    cutout_flange(vertical_slit_width + 2*offset, 1.01);
    cutout_flange(vertical_slit_width + 2*offset, total_width - 2.6);
}

module token_loader() {
    difference() {
    color("purple")
        token_holder_shell(offset = wall_thickness, height_offset = (28 - num_tokens)*(token_thickness+token_gap));
        
        translate([0,0,wall_thickness])
            token_holder_cavity();
        
        translate([(total_length + vertical_groove_width)/2 + 0.1, -10, -1])
            token_holder_cavity();
        
        translate([total_length - 10 + 0.1, 10, -1])
            token_holder_cavity();
        
        translate([0, 0, wall_thickness + 42*(token_thickness+token_gap)])
            token_holder(no_att = true);
        
        hull() {
            translate([wall_thickness + token_width/2, total_width/2, -1])
                cylinder(10, r=token_width/3);

            translate([wall_thickness + token_length, total_width/2 - 1.5, -1])
                cylinder(10, r=token_width/2 + 2);
        }
    }

}
                
// Holder module
module token_holder(no_att = false, no_arrow = false, no_slot = false) {       
    difference() {
        // Outer shell with rounded corners
        token_holder_shell();
        
        // Inner cavity for tokens (open bottom)
        token_holder_cavity();
        
        // Dispensing slot at narrow front end - allows token to slide out lengthwise
        // The slot is 25mm wide and cuts through just the front narrow wall (at X=0)
        if (!no_slot) {
            color("pink")
                translate([-0.1, (holder_outer_width - slot_width)/2, slot_z_position-token_gap])
                    cube([wall_thickness + margin, slot_width, slot_height+token_gap]);
        }

        // Front thumb groove (pull)
        difference() {
            color("green")
                translate([5.99, total_width/2, total_height+margin+0.45])
                    rotate([0, 0, -90])
                        thumb_groove();
                        
            color("pink")
                translate([-0.1, (holder_outer_width - slot_width)/2+0.1, slot_z_position-2*slot_height-0.1])
                    cube([wall_thickness + margin, slot_width, 3*slot_height]);
        }

        // Rear thumb groove (push)
        color("green")
            translate([total_length - 15.99, total_width/2, total_height+margin+0.45])
                rotate([0, 0, 90])
                    thumb_groove();
        
        // Side grooves
        cutouts();
            
        // Rubber band groove at top
        bpw = 3;
        translate([(total_length - band_profile_width(bpw))/2, total_width+0.5, total_height+3.25])
            color("orange")
                rotate([90,0,0])
                    linear_extrude(total_width + 1)
                        band_profile(bpw);

        // Arrow pointing to exit
        arrow_length = 15;
        arrow_width = 8;
        arrow_height = 2.5;
        
        if (!no_arrow) {
            translate([total_length/2 - 5, total_width/2, holder_outer_height-0.75])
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
        }
        
        if (attribution && !no_att) {
            // Embossed logo on back side
            translate([total_length - 22, total_width - wall_thickness + 0.3, 5])
                rotate([90, 0, 0])
                    linear_extrude(height=1.5)
                    union(){
                        logo(0.25);
                    }
                    
            translate([total_length - 22, total_width - wall_thickness + 0.1, 5])
                rotate([90, 0, 0])
                union() {
                    translate([0, -10, -0.5])
                    linear_extrude(height=1.5)
                        translate([0.5, 8, 0])
                            text(str("Dispenser v", _version), size=1.8, font="Open Sans", $fn=52);

                    linear_extrude(height=1.5)
                    union() {
                        translate([0.5, 5.2, 0])
                        text("Design by:", size=1.5, font="Open Sans", $fn=36);

                        translate([0.5, 0.8, 0])
                            square([17,0.2]);
                    }
                }
        }

    }
    
    token_holder_cap_grips();
}

// Bottom cap module
module bottom_cap(offset = 0.1) {    
    difference() {
        // Main cap body with rounded corners
        translate([corner_radius,corner_radius,0])
        hull() {
            translate([0, 0, 0])
                cylinder(h=cap_thickness + cap_wall_height, r1=cap_radius+offset, r2=cap_top_radius+offset, $fn=32);
            
            translate([total_length - corner_radius*2 + cap_thickness*2, 0, 0])
                cylinder(h=cap_thickness + cap_wall_height, r1=cap_radius+offset, r2=cap_top_radius+offset, $fn=32);
            
            translate([0, total_width - corner_radius*2 + cap_thickness*2, 0])
                cylinder(h=cap_thickness + cap_wall_height, r1=cap_radius+offset, r2=cap_top_radius+offset, $fn=32);
            
            translate([total_length - corner_radius*2 + cap_thickness*2, total_width - corner_radius*2 + cap_thickness*2, 0])
                cylinder(h=cap_thickness + cap_wall_height, r1=cap_radius+offset, r2=cap_top_radius+offset, $fn=32);
        }
      
        translate([cap_thickness, cap_thickness, cap_thickness*1.5])
            difference() {
                union() {
                    token_holder_shell(offset);
                    //token_pusher(offset);
                }
                cutouts(0.28);
            }
            
        translate([cap_thickness, cap_thickness, cap_thickness])
            difference() {
                // Outer shell with rounded corners
                union() {
                   token_holder_shell(offset);
                   
                   translate([0,0,0.3])
                   token_holder_cap_grips(0.1, 1.35, 1.1);
                   
                   translate([0,0,0])
                   scale([1, 1, 5])
                   token_holder_cap_grips(0.1, 1.35, 1.1);

               }
 
                // Inner cavity for tokens (open bottom)
                token_holder_cavity();
                
                cutouts(0.28);
            }
    }
}
/*
translate([0,25,0])
    minkowski() {
        square([token_length - 4, token_width - 4]);
        circle(2, $fn=16);
    };
translate([65,0,0])
    minkowski() {
        square([token_length - 4, token_width - 4]);
        circle(2, $fn=16);
    };
*/

module token_pusher_inside() {
    hull() {
        translate([0.5, 0.5, 0])
            rounded_box(token_length-1, token_width-1, buffer_height / 2, 3);

        translate([2, 2, buffer_height - 1.5])
            rounded_plane(token_length-4, token_width-4, 3);
    };
}
module token_pusher_inside_old() {
    hull() {
        linear_extrude(buffer_height/2)
            translate([1,1,0])
                minkowski() {
                    square([token_length - 6, token_width - 6]);
                    circle(2.75, $fn=16);
                };
                
        hull() {
            translate([3.5, 3.5, buffer_height - 1.5])
                sphere(3, $fn = 32);

            translate([token_length - 7.5, 3.5, buffer_height - 1.5])
                sphere(3, $fn = 32);

            translate([token_length - 7.5, token_width - 7.5, buffer_height - 1.5])
                sphere(3, $fn = 32);
                
            translate([3.5, token_width - 7.5, buffer_height - 1.5])
                sphere(3, $fn = 32);
        };
    };
}

module token_pusher_cutout(h = buffer_height) {
    l = token_length;
    w = token_width;

    cl = (l-8)/2;
    cw = (w-9)/2;
    
    tl = (l-16)/2;
    tw = (w-18)/2;

    hull() {
        linear_extrude(h/2)
            square([cl, cw]);

        translate([(cl-tl)/2,(cw-tw)/2,h-1])
            linear_extrude(1)
                square([tl, tw]);
    }
}

module token_pusher_inside_cutout() {
    l = token_length;
    w = token_width;
    t = wall_thickness*1.5;

    cl = (l-8)/2;
    cw = (w-9)/2;

    difference() {
        token_pusher_inside();
        
        translate([t, t, -t])
            token_pusher_cutout();
        translate([l - cl - t, t, -t])
            token_pusher_cutout();
        translate([t, w - cw - t, -t])
            token_pusher_cutout();
        translate([l - cl - t, w - cw - t, -t])
            token_pusher_cutout();
        
    }
}

module token_pusher(offset = 0) {
    thickness = wall_thickness;

    difference() {
        union() {
            translate([thickness + margin, thickness + margin, 0])
                token_pusher_inside_cutout();

            oo = 2+2*offset + 1.5;
            lw = 1.5;

            difference() {
            union() {
                color("red")
                translate([-oo, -oo, 0])
                    rounded_box(
                        l = total_length+2*oo, 
                        w = total_width+2*oo,
                        h = 18,
                        r = 3,
                    );

                color("black")
                translate([-oo-lw/2, -oo-lw/2, 0])
                    rounded_fence(total_length+2*oo+lw, total_width+2*oo+lw, lw*2, 8, 3);
            }
            
            translate([-oo/2,-oo/2,-5])
                rounded_box(
                    l = total_length+oo,
                    w = total_width+oo,
                    h = 18+10,
                    r = 1,
                );
            
            translate([-oo,-oo, 16
            ])
                cube([total_length+2*oo,total_width+2*oo, 5]);
            }
                
            color("purple")
            hull() {
                translate([(total_length - vertical_slit_width + 0.4) / 2, -5.5 - margin, 3])
                rounded_box(vertical_slit_width - 0.4, total_width + 11 + 2*margin, 8, 1);
                //cube([vertical_slit_width - 0.2, total_width+8 + 2*margin, 8]);

                translate([(total_length - vertical_slit_width + 3) / 2, -1, 0])
                rounded_box(vertical_slit_width - 3, total_width+2, 18);
                //cube([vertical_slit_width - 2, total_width+2, 20]);
            };

            // Back guide
            hull() {
                translate([(total_length - vertical_groove_width + 0.2) / 2 - offset, -2.25 - offset - margin, 0])
                    rounded_box(vertical_groove_width - 0.2 + 2*offset, oo, 10, 0.5);
                    //cube([vertical_groove_width - 0.2 + 2*offset, 2+2*offset, 10]);

                translate([(total_length - vertical_groove_width + 0.2) / 2 - offset, -2 - offset - margin, 15])
                    rounded_box(vertical_groove_width - 0.2 + 2*offset, 1+2*offset, 0.1, 0.5);
                    //cube([vertical_groove_width - 0.2 + 2*offset, 1+2*offset, 0.1]);
            }
                
            // Front guide
            hull() {
                translate([(total_length - vertical_groove_width + 0.2) / 2 - offset, total_width - 1.25 + offset + margin, 0])
                    rounded_box(vertical_groove_width - 0.2 + 2*offset, oo, 10, 0.5);
                    //cube([vertical_groove_width - 0.2 + 2*offset, 2+2*offset, 10]);

                translate([(total_length - vertical_groove_width + 0.2) / 2 - offset, total_width + 1 + offset + margin, 15])
                    rounded_box(vertical_groove_width - 0.2 + 2*offset, 1+2*offset, 0.1, 0.5);
                    //cube([vertical_groove_width - 0.2 + 2*offset, 1+2*offset, 0.1]);
            }
        };
            
        //translate([-10,-10,5])
        //    cube(token_length+20);

        color("cyan") {
            translate([(total_length - vertical_groove_width + 0.2) / 2, -4 - margin, 1-0.01])
            rounded_box(vertical_groove_width - 0.2, 1.5, 5);

            translate([(total_length - vertical_groove_width + 0.2) / 2, total_width - -2.5 + margin, 1-0.01])
            rounded_box(vertical_groove_width - 0.2, 1.5, 5);
        };
    };
}

module token_pusher_old(offset = 0) {
    thickness = wall_thickness;

    difference() {
        union() {
            translate([thickness + margin, thickness + margin, 0])
                token_pusher_inside_cutout();

            hull() {
                translate([(total_length - vertical_slit_width + 0.4) / 2, -4 - margin, 0])
                rounded_box(vertical_slit_width - 0.4, total_width + 8 + 2*margin, 8, 1);
                //cube([vertical_slit_width - 0.2, total_width+8 + 2*margin, 8]);

                translate([(total_length - vertical_slit_width + 3) / 2, -1, 0])
                rounded_box(vertical_slit_width - 3, total_width+2, 20);
                //cube([vertical_slit_width - 2, total_width+2, 20]);
            };

            // Back guide
            hull() {
                translate([(total_length - vertical_groove_width + 0.2) / 2 - offset, -0.75 - offset - margin, 0])
                    rounded_box(vertical_groove_width - 0.2 + 2*offset, 2+2*offset, 10, 0.5);
                    //cube([vertical_groove_width - 0.2 + 2*offset, 2+2*offset, 10]);

                translate([(total_length - vertical_groove_width + 0.2) / 2 - offset, -0.75 - offset - margin, 15])
                    rounded_box(vertical_groove_width - 0.2 + 2*offset, 1+2*offset, 0.1, 0.5);
                    //cube([vertical_groove_width - 0.2 + 2*offset, 1+2*offset, 0.1]);
            }
                
            // Front guide
            hull() {
                translate([(total_length - vertical_groove_width + 0.2) / 2 - offset, total_width - 1.25 + offset + margin, 0])
                    rounded_box(vertical_groove_width - 0.2 + 2*offset, 2+2*offset, 10, 0.5);
                    //cube([vertical_groove_width - 0.2 + 2*offset, 2+2*offset, 10]);

                translate([(total_length - vertical_groove_width + 0.2) / 2 - offset, total_width - .25 + offset + margin, 15])
                    rounded_box(vertical_groove_width - 0.2 + 2*offset, 1+2*offset, 0.1, 0.5);
                    //cube([vertical_groove_width - 0.2 + 2*offset, 1+2*offset, 0.1]);
            }
        };
            
        //translate([-10,-10,5])
        //    cube(token_length+20);

        color("cyan") {
            translate([(total_length - vertical_groove_width + 0.2) / 2, -2.26 - margin, -0.01])
            cube([vertical_groove_width - 0.2, 1.5, 6]);

            translate([(total_length - vertical_groove_width + 0.2) / 2, total_width - -0.76 + margin, -0.01])
            cube([vertical_groove_width - 0.2, 1.5, 6]);
        };
    };
}

module token_poker() {
    difference() {
        union() {
            color("orange")
                rounded_plane(30, total_width+6, 5);

            translate([3.5, 1.5, 0])
                rotate([0, -90, 0])
                    rounded_plane(15, total_width+3, 2);

            translate([1.5, 3.25, 0])
                rotate([90, 0, 0])
                    rounded_plane(25, 15, 2);


            translate([1.5, total_width+2.75, 0])
                rotate([90, 0, 0])
                    rounded_plane(25, 15, 2);


            color("green")
                translate([3 + 3 + wall_thickness + margin + 2, 3 + total_width/2, 0])
                    cylinder(h = total_height + 45*(token_thickness+token_gap), r = 2.25, $fn=32);
        }

        translate([3, total_width+3, total_height+6.5])
            rotate([180, 0, 0])
                token_holder(no_arrow = true, no_slot = true);
    }

    /*
    translate([3 + wall_thickness + margin, 3 + wall_thickness + margin, total_height + 3*wall_thickness])
    token_stack(number = 40);
    */
}


module token_sorter() {
    difference() {
        // Base
        hull() {
            translate([0, 0, sorter_height-2])
                rounded_plane(sorter_length, sorter_width + 20, 2);
            
            translate([2, 2, -2])
                rounded_plane(sorter_length - 4, sorter_width + 20 - 4, 1);
        }

        // Tread
        translate([5, 5, -3.501])
            intersection() {
                cube([sorter_length -10, sorter_width +20 - 10, 10]);
                
                mat_pattern(60, 30, 5, p = 2.8, s = 5);
            }

        // Token hole guide
        translate([-0.5, sorter_width / 2, sorter_height])
            rotate([0, 90, 0])
                hull() {
                    cylinder(h = sorter_length + 1, r = 3, $fn=64);
                    
                    translate([2, 0, 0])
                        cylinder(h = sorter_length + 1, r = 3, $fn=64);
                }

        // Stick holder hole
        translate([-0.5, sorter_width+8, sorter_height/2])
            rotate([0, 90, 0])
                cylinder(h = sorter_length + 1, r = 3, $fn=64);

        // Stick
        translate([-0.01, 0, 0])
            token_stick(0.1);
        
        // Cutout
        translate([3, sorter_width+2.5, sorter_height - 0.99])
            cube([sorter_length - 5, 15.5, 1]);

        // Slots
        for (i = [0:19]) {
            translate([wall_thickness*2 + i * (token_thickness + sorter_spacing) + 2, wall_thickness, 3])
                rotate([0, -75, 0])
                    color("pink")
                    hull() {
                        cube([token_length + margin, token_width, token_thickness + margin]);
                     
                        translate([token_length + margin, - token_width/4, 0])
                            cube([1, token_width * 2 + margin, token_thickness*2 + margin]);
                    }
        }
    }

    sorter_numbers();
    
    if (false)
        for (i = [0:19]) {
            translate([wall_thickness*2 + i * (token_thickness + sorter_spacing) + 1.5, wall_thickness, 3])
                rotate([0, -75, 0])
                    parkrun_token();
        }
}

module sorter_inlay_int() {
    chamfer = 0.25;
    inset = 0.1;

    difference() {
        // Cutout
        translate([3, sorter_width+2.5, sorter_height - 0.79])
            hull() {
                translate([chamfer+inset, chamfer+inset, 0])
                    cube([sorter_length - 5 - 2*(chamfer+inset), 15.5 - 2*(chamfer+inset), 0.01]);
                
                translate([inset, inset, 0.7])
                    cube([sorter_length - 5 - 2*inset, 15.5 - 2*inset, 0.01]);
            }

        sorter_numbers(0.075);
    }
}

module sorter_inlay_ext() {
    chamfer = 0.25;
    inset = 0.1;
    cut = 0.2;

    difference() {
        translate([3, sorter_width+2.5, sorter_height - 0.99])
            hull() {
                translate([chamfer+inset, chamfer+inset, 0])
                    cube([sorter_length - 5 - 2*(chamfer+inset), 15.5 - 2*(chamfer+inset), 0.01]);
                
                translate([cut, cut, 0.89])
                    cube([sorter_length - 5 - 2*cut, 15.5 - 2*cut, 0.01]);
            }

        sorter_inlay_int();
    }
}

module sorter_inlays() {
    /*
    color("black")
    translate([0,0,2])
        sorter_inlay_ext();
    */
    
    color("black")
    translate([0,0,0])
        sorter_inlay_int();
}

module sorter_numbers(offset = 0) {
    // Numbers
    for (i = [0:19]) {
        color("#ffe9e2") union() {
            translate([wall_thickness*2 + i * (token_thickness + sorter_spacing)+1.3, sorter_width + 12.5, sorter_height - 1.9])
                linear_extrude(height=2)
                    rotate([0, 0, -90])
                        minkowski() {
                            text(str(i + 1), size=4, font="SairaStencilOne", halign="center", $fn=52);
                            circle(0.0001 + offset, $fn=32);
                        }
        
            translate([wall_thickness*2 + i * (token_thickness + sorter_spacing) +2.5, sorter_width + 2.5, sorter_height - 1.9])
                linear_extrude(height=2)
                    minkowski() {
                        square([1, 5]);
                        circle(0.0001 + offset, $fn=32);
                    }
        }
    }
}

module token_stick(offset = 0) {
    r = 1.8;

    translate([0, sorter_width+8, sorter_height/2])
    union() {
        hull() {
            rotate([0, 90, 0])
                cylinder(h = 1, r = r, $fn=64);

            translate([sorter_length+2, 0, 0])
                sphere(r, $fn = 64);
        }

        translate([0, -1.7, 0])
        hull() {
            rotate([0, 90, 0])
                cylinder(h = 1.9, r = 3.7 + offset, $fn=32);

            translate([0, 8, 0])
                rotate([0, 90, 0])
                    cylinder(h = 1.9, r = 3.7 + offset, $fn=32);
        }
    
    }
}

module token_loader_stick() {
    r = 1.8;
    
    l = total_height + 25 * (token_thickness + token_gap);

    union() {
        hull() {
            rotate([0, 90, 0])
                cylinder(h = 1, r = r, $fn=64);

            translate([l+2, 0, 0])
                sphere(r, $fn = 64);
        }

        hull() {
            translate([0, -8, 0])
            rotate([0, 90, 0])
                cylinder(h = 3, r = 5, $fn=32);

            translate([0, 8, 0])
                rotate([0, 90, 0])
                    cylinder(h = 3, r = 5, $fn=32);
        }
    
    }
}

module token_loader_cap() {
    r = 1.8;

    difference() {
        hull() {
            cylinder(h = 1, r = 7, $fn=64);

            translate([0, 0, 2])
                cylinder(h = 1, r = 5, $fn=64);

        }

        translate([0, 0, -1])
            cylinder(h = 8, r = r+0.1, $fn=64);
            
        translate([0, 0, -1])
        hull() {
            cylinder(h = 1, r = r+0.3, $fn=64);
            cylinder(h = 1.5, r = r, $fn=64);
        }


        translate([2, 0, -1])
        cube([r*2, r, 10], true);
    }

    translate([1.5, r/2 - 0.2, 0])
    rotate([90, 0, 0])
    linear_extrude(r-0.4)
    scale([3, 3, 0])
    hook_shape();
}

module hook_shape() {
    polygon(points = [
        [0.4052, 1.3303], [0.3586, 1.3252], [0.3196, 1.3112], [0.2877, 1.2907], [0.2620, 1.2657], [0.2421, 1.2385], [0.2273, 1.2113], [0.2168, 1.1864], [0.2101, 1.1658], [0.2066, 1.1518], [0.2056, 1.1467], [0.0778, 0.4779], [0.0778, 0.2625], [0.0757, 0.2622], [0.0697, 0.2611], [0.0610, 0.2582], [0.0504, 0.2528], [0.0389, 0.2442], [0.0274, 0.2317], [0.0168, 0.2144], [0.0081, 0.1917], [0.0022, 0.1627], [0.0000, 0.1267], [0.0084, 0.0910], [0.0311, 0.0628], [0.0647, 0.0412], [0.1054, 0.0253], [0.1497, 0.0142], [0.1940, 0.0071], [0.2347, 0.0031], [0.2683, 0.0013], [0.2910, 0.0009], [0.2994, 0.0010], [0.2994, 0.4664], [0.4052, 1.0748], [0.4860, 0.1753], [0.4873, 0.1704], [0.4913, 0.1572], [0.4985, 0.1377], [0.5091, 0.1140], [0.5235, 0.0881], [0.5421, 0.0623], [0.5651, 0.0386], [0.5930, 0.0191], [0.6261, 0.0059], [0.6647, 0.0010], [1.0000, 0.0000], [1.0000, 0.3992], [0.6710, 0.3992], [0.6037, 1.1527], [0.6027, 1.1577], [0.5992, 1.1712], [0.5927, 1.1911], [0.5824, 1.2152], [0.5677, 1.2415], [0.5480, 1.2678], [0.5225, 1.2920], [0.4906, 1.3119], [0.4517, 1.3254], [0.4052, 1.3303]
    ]);
}

module spray_mask(i = mask_lot, n = mask_size) {
    off = 1.5;
    add = (cap_thickness+cap_radius)*2*off;
    l = total_length + add;
    w = total_width + add;
    
    s = (i - 1) * n + 1;
    e = i * n;
    
    txt = str(s, " - ", e);
    
    echo("len", total_length, "wid", total_width, "add", add, "s", s, "e", e, "txt", txt);

    cap_l = total_length - corner_radius*2 + cap_thickness*2 + cap_radius;
    cap_w = total_width - corner_radius*2 + cap_thickness*2 + cap_radius;

    
    difference() {
        cube([l, w, 3]);
        
        color("pink")
        translate([(l-cap_l)/2, (w-cap_w)/2, 1.8])
        bottom_cap(0.5);
        
        translate([l/2, w/2, -0.01]) {
            for (j = [1 : 10]) {
                d = 0.9*j/10;
                e = 0.25*(11-j)/10;

                echo("j", j, "d", d, "e", e);
                
                linear_extrude(d)
                rotate([0, 180, 0])
                    minkowski() {
                        text(txt, size=10, font="SairaStencilOne", halign="center", valign="center", $fn=52);
                        circle(e, $fn=36);
                    }
            }

            linear_extrude(2)
                rotate([0, 180, 0])
                text(txt, size=10, font="SairaStencilOne", halign="center", valign="center", $fn=52);
        }
    }
}


if (part == "holder") {
    //translate([total_length, 0, total_height + margin + bottom_clearance + wall_thickness])
    //rotate([0, 180, 0])
    token_holder();
}
if (part == "pusher") {
    token_pusher();
}
if (part == "loader") {
    token_loader();
}
if (part == "loadstick") {
    token_loader_stick();
}
if (part == "loadcap") {
    token_loader_cap();
}
if (part == "tokens") {
    token_stack(0.5);
}
if (part == "token") {
    parkrun_token();
}
if (part == "cap") {
    translate([cap_top_radius/2, cap_top_radius/2, 0])
    bottom_cap();
}
if (part == "poker") {
    token_poker();
}
if (part == "sorter") {
    token_sorter();
}
if (part == "stick") {
    token_stick();
}
if (part == "sorter-all") {
    token_sorter();
    token_stick();
    sorter_inlays();
}
if (part == "scraper") {
    paint_scraper(15.5);
}
if (part == "inlays-int") {
    sorter_inlay_int();
}
if (part == "inlays-ext") {
    sorter_inlay_ext();
}
if (part == "mask") {
    spray_mask();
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

module rounded_fence(l, w, h, fw = 2.5, r = 1, r2 = 0, o2 = 0) {
    r2 = r2 == 0 ? r : r2;

    // Clamp radii to wall thickness
    r_clamped = min(r, fw/2);
    r2_clamped = min(r2, fw/2);

    intersection() {

        union() {
            // Front wall
            rounded_box(l, fw, h, r_clamped, r2_clamped, -o2);

            // Back wall
            translate([0, w - fw, 0])
                rounded_box(l, fw, h, r_clamped, r2_clamped, o2);

            // Left wall (overlapping corners)
            rounded_box(fw, w, h, r_clamped, r2_clamped, -o2);

            // Right wall (overlapping corners)
            translate([l - fw, 0, 0])
                rounded_box(fw, w, h, r_clamped, r2_clamped, o2);
        }
    }
}

module rounded_box(l, w, h, r = 1, r2 = 0, o2 = 0) {
    rt = r2 == 0 ? r : r2;

    // Calculate effective heights after scaling
    eff_r_h = r > h/2 ? h/2 : r;  // Effective height of bottom spheres
    eff_rt_h = rt > h/2 ? h/2 : rt;  // Effective height of top spheres

    translate([0, 0, eff_r_h])
    hull() {
        rounded_plane(l, w, r, h);

        translate([o2, o2, h - eff_r_h - eff_rt_h])
            rounded_plane(l - 2*o2, w - 2*o2, rt, h);
    }
}

module rounded_plane(l = 25, w = 25, r = 1, h = 0) {
    // Use r as default height if h not specified
    hh = h == 0 ? r : h;
    h = hh > 2 * r ? 2 * r : hh;

    max_r_l = l / 2;
    max_r_w = w / 2;
    max_r_h = h / 2;
    scale_x = r > max_r_l ? max_r_l / r : 1;
    scale_y = r > max_r_w ? max_r_w / r : 1;
    scale_z = r > max_r_h ? max_r_h / r : 1;

    // Effective radii after scaling
    eff_r_x = r * scale_x;
    eff_r_y = r * scale_y;

    hull() {
        translate([eff_r_x, eff_r_y, 0])
            scale([scale_x, scale_y, scale_z])
                sphere(r, $fn=32);

        translate([l-eff_r_x, eff_r_y, 0])
            scale([scale_x, scale_y, scale_z])
                sphere(r, $fn=32);

        translate([l-eff_r_x, w-eff_r_y, 0])
            scale([scale_x, scale_y, scale_z])
                sphere(r, $fn=32);

        translate([eff_r_x, w-eff_r_y, 0])
            scale([scale_x, scale_y, scale_z])
                sphere(r, $fn=32);
    }
}

module mat_pattern(x = 10, y = 10, d = 0.2, p = 0.5, s = 1) {
    diamond_size = s;
    spacing_x = (diamond_size * sqrt(2) / 2) + p;
    spacing_y = (diamond_size * sqrt(2) / 2) + p;

    for (i = [0:x-1]) {
        offset_y = (i % 2) * (spacing_x / 2);
        for (j = [0:y-1]) {
            offset_x = (j % 2) * (spacing_x / 2);

            translate([i * spacing_x + offset_x, j * spacing_y + offset_y, 0])
                rotate([0, 0, 45])
                    linear_extrude(height = d, scale = 0.7)
                        square([s, s], center = true);
        }
    }
}

module paint_scraper(w = 5) {
    union() {
        difference() {
            linear_extrude(2.5) {
                // Handle
                union() {
                    hull() {
                        circle(6);

                        translate([5, 0, 0])
                            circle(4, $fn=32);
                    }

                    hull() {
                        translate([5, 0, 0])
                            circle(4, $fn=32);

                        translate([10, 0, 0])
                            circle(4, $fn=32);
                    }
                    
                    hull() {
                        translate([10, 0, 0])
                            circle(4, $fn=32);

                        translate([15, 0, 0])
                            circle(5, $fn=32);
                    }

                    hull() {
                        translate([15, 0, 0])
                            circle(5, $fn=32);
                    
                        translate([20, 0, 0])
                            scale([1, w/2, 0])
                                circle(0.5, $fn=32);
                    }
                }
            }
            
            // Hanging hole
            translate([-3, 0, -0.25])
                cylinder(h=3, r=1.5, $fn=32);
        }
        
        // Blade
        hull() {
            linear_extrude(2.5)
                translate([20, 0, 0])
                    scale([1, w/2, 0])
                        circle(0.5, $fn=32);
            
            translate([25, -w/2, 0])
                cube([w/2, w, 0.05]);
        }
    }    
}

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
