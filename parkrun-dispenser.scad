// Australian Parkrun Token Replica
// Dimensions: 64mm x 24mm x 0.78mm

// Token parameters
token_length = 64;
token_width = 24;
token_thickness = 0.78;
corner_radius = 3;
hole_diameter = 4;
hole_offset_from_end = 6;

// Stack parameters
num_tokens = 100;
token_spacing = 0.02;

// Main token module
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
module token_stack() {
    for (i = [0:num_tokens-1]) {
        translate([0, 0, i * (token_thickness + token_spacing)])
            parkrun_token();
    }
}

// Calculate total stack height
total_height = num_tokens * token_thickness + (num_tokens - 1) * token_spacing;
echo(str("Total stack height: ", total_height, "mm"));

// Holder parameters
wall_thickness = 2.5;
margin = 0.5;
bottom_clearance = 0.5; // Extra clearance at bottom for easy token removal

// Holder module
module token_holder() {
    holder_inner_length = token_length + 2 * margin;
    holder_inner_width = token_width + 2 * margin;
    holder_inner_height = total_height + margin + bottom_clearance;
    
    holder_outer_length = holder_inner_length + 2 * wall_thickness;
    holder_outer_width = holder_inner_width + 2 * wall_thickness;
    holder_outer_height = holder_inner_height + wall_thickness;
    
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
        
        // Finger cutout for easy token removal
        translate([holder_outer_length/2, -0.1, -0.1])
            cylinder(h=holder_outer_height/3, d=20, $fn=32);
        
        translate([holder_outer_length/2, holder_outer_width + 0.1, -0.1])
            cylinder(h=holder_outer_height/3, d=20, $fn=32);
    }
}

// Render options - uncomment the one you want
// token_stack();  // Just the tokens
token_holder();  // Just the holder
// To see both for visualization (not for printing):
// translate([0, 0, 0]) token_holder();
// translate([wall_thickness + margin, wall_thickness + margin, bottom_clearance]) token_stack();