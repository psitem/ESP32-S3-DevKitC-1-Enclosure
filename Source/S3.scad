// ESP32-S3-DevKitC-1 wall enclosure | dual USB-C | 44 pins | millimetres
// USB end of PCB = X0. +X runs toward the antenna. Screw at negative Y.
// Lid is generated outside face down. Assembly/exploded are preview modes.
// Board with two USB-C receptacles and straight male headers.
// Measured PCB length, thickness, end projections and heights.
// Reference width and positions of the pins, LED and sockets follow the nominal layout.

/* [Output] */
part = "layout"; // [layout,base,lid,assembly,exploded,gauge,gauge_lid]
access = "both"; // [both,near,far]
cable_shelf = true;

/* [PCB and header clearance] */
pcb_length = 62.75;
pcb_width = 25.40;
pcb_thickness = 1.70;
// Extension beyond the edge of the PCB at the antenna end.
overhang = 6.40;
usb_protrusion = 1.26;
// Reference board dimensions including the thickness of the PCB.
top_to_pin_tip = 9.95;
underside_to_component_top = 5.00;
// Distance from the tip of the centered antenna to the inside end wall.
antenna_gap = 0.89;
// From board underside to BASE FLOOR, including plastic spacers and free air.
under_pcb_gap = 9.40; // [9.4:0.2:16]
first_pin = 8.0;
pitch = 2.54;
edge_gap = 0.16; // [0.10:0.01:0.35]
end_gap = 0.22;
// Distance from nominal PCB side to inside lip of each board catch.
lip = 0.38; // [0.25:0.01:0.55]
// Clearances at the tip of the ramps. Front clip lightly bears on the PCB edge.
front_tip_gap = 0.10;
rear_tip_gap = 0.20;

/* [Lid] */
// Measured from the USB end of PCB, then from the edge OPPOSITE the screw.
led_position = [29.0,7.5];
window_d = 4.6;
membrane = 0.20;
draw = 0.10; // [0:0.01:0.15]
mark_usb = true;

/* [Mount] */
screw_x = 32;
screw_shank_d = 5.0;
screw_head_d = 10.0;

/* [Hidden] */
$fn=64;
eps=0.02; e=eps;
floor_t=1.8;
pcb_z=floor_t+under_pcb_gap;
pcb_top=pcb_z+pcb_thickness;
// A local recess at each clip keeps its original free length.
root_drop=0.40;
root_z=floor_t-root_drop;
base_h=pcb_z+7.80;
plate=1.6; panel_add=0.8; rib_height=2.2; rib_wall=1.3;
body_w=pcb_width; mid=body_w/2;
inside_y0=-2.10; inside_y1=pcb_width-inside_y0;
inside_x0=-1.6; inside_x1=pcb_length+overhang+antenna_gap;
wall=2.4;
ox0=inside_x0-wall; ox1=inside_x1+wall;
oy0=inside_y0-wall; oy1=inside_y1+wall;
ix1=inside_x1; iy0=inside_y0;
corner_radius=2.4; edge_chamfer=0.4;
ear_t=4.4; ear_r=7.6;
screw_y=oy0-7.5;
apron_len=10; tie_x=ox0-apron_len/2;
apron_t=pcb_z-1.60;
bay_y0=-1.5; bay_y1=pcb_width-bay_y0;
bay_ch=0.60; cap_lip=0.60;
// Keep latch and guide stations registered to the case ends.
pocket_x=[17.4,inside_x1-27.30];
pocket_width=7.06; pocket_top=4.0; pocket_bottom=6.0;
pocket_depth=0.68;
arm_width=6.4; arm_thickness=0.90; arm_space=0.15;
tooth=0.60; ramp=0.80; root_r=0.55; peak_flat=0.32;
reach=5.8; guide_gap=0.14;
slope=tooth/ramp; start=pocket_top-draw-arm_space/slope;
peak=start+ramp;
key_left=4.6; key_right=11.1;
// Assumed socket centers and shell envelope for clearance checks.
usb_center_y=[mid-6.7,mid+6.7];
socket_w=9.4; socket_h=3.30;
pin_projection=top_to_pin_tip-pcb_thickness;
component_height=underside_to_component_top-pcb_thickness;
assert(under_pcb_gap-pin_projection>=0.6 && pin_projection>=2.54);
assert(antenna_gap>end_gap && base_h-rib_height>pcb_z+underside_to_component_top);
assert(front_tip_gap>0 && rear_tip_gap>0);
assert(pcb_width>23 && pcb_length>57 && under_pcb_gap>=8);
assert(window_d>0 && window_d<7.0 && membrane>0 && membrane<plate);
assert(screw_head_d>screw_shank_d && screw_head_d<2*(ear_r-1.4));
assert(draw>=0 && draw<=0.17 && arm_width<pocket_width);
assert(arm_space<tooth && tooth-arm_space<pocket_depth);
assert(reach<pocket_bottom && reach-peak-peak_flat>=tooth);
assert(access=="both" || access=="near" || access=="far");

module rrect(x0,x1,y0,y1,r,z,h) {
    assert(x1-x0>2*r && y1-y0>2*r);
    translate([0,0,z]) linear_extrude(height=h)
        hull() for(x=[x0+r,x1-r],y=[y0+r,y1-r])
            translate([x,y]) circle(r=r);
}
module cuboid(x0,x1,y0,y1,z0,z1) {
    translate([x0,y0,z0]) cube([x1-x0,y1-y0,z1-z0]);
}
module opposite_side() {
    translate([0,pcb_width,0]) mirror([0,1,0]) children();
}
module yz_prism(x0,w,points) {
    translate([x0,0,0]) rotate([90,0,90])
        linear_extrude(height=w) polygon(points);
}
module xz_prism(y0,w,points) {
    translate([0,y0+w,0]) rotate([90,0,0])
        linear_extrude(height=w) polygon(points);
}

module both_sides() {
    children();
    translate([0,body_w,0]) mirror([0,1,0]) children();
}

module mounting_lug() {
    // The two tapered ribs spread the load into the sidewall.
    difference() {
        union() {
            hull() {
                translate([screw_x,screw_y,0]) cylinder(r=ear_r,h=ear_t);
                for(s=[-1,1])
                    translate([screw_x+s*8.3,oy0-0.75,0])
                        cylinder(r=2.4,h=ear_t);
            }
            for (s=[-1,1]) yz_prism(screw_x+s*8.1-1.05,2.1,[
                [oy0-3.9,ear_t-0.3],[oy0+0.28,ear_t-0.3],
                [oy0+0.28,ear_t+3.6],[oy0-0.5,ear_t+3.6],
                [oy0-3.9,ear_t+0.2]
            ]);
        }
        translate([screw_x,screw_y,-eps]) cylinder(d=screw_shank_d,h=ear_t+2*eps);
        depth=(screw_head_d-screw_shank_d)/2;
        translate([screw_x,screw_y,ear_t-depth])
            cylinder(h=depth+eps,d1=screw_shank_d,d2=screw_head_d+2*eps);
        // Recessed radial grooves leave the remaining lands flush to the wall.
        for (a=[0:30:330]) translate([screw_x,screw_y,0]) rotate([0,0,a])
            yz_prism(3.6,3.45,[[-0.74,-eps],[0.74,-eps],[0.32,0.4],[-0.32,0.4]]);
    }
}

module cable_tie_cuts() {
    // Thread up through the central slot and around either outside notch.
    // A shallow transverse recess keeps the return run against the wall flat.
    rrect(tie_x-2.15,tie_x+2.15,mid-1.18,mid+1.18,0.70,-eps,apron_t+2*eps);
    for (y=[oy0,oy1]) rrect(tie_x-2.15,tie_x+2.15,y-1.1,y+1.1,
                             0.66,-eps,apron_t+2*eps);
    xz_prism(oy0-0.1,oy1-oy0+0.2,[
        [tie_x-2.32,-eps],[tie_x+2.32,-eps],
        [tie_x+2.32,0.96],[tie_x+1.68,1.60],
        [tie_x-1.68,1.60],[tie_x-2.32,0.96]
    ]);
}
module pocket(x) {
    cuboid(x-pocket_width/2,x+pocket_width/2,iy0-pocket_depth,
           iy0+0.1,base_h-pocket_bottom,base_h-pocket_top);
    // Entry relief at the rim clears the curved outer catch root.
    yz_prism(x-pocket_width/2,pocket_width,[
        [iy0+0.08,base_h-0.84],[iy0+0.08,base_h+eps],
        [iy0-0.78,base_h+eps]
    ]);
}
module key_cut() {
    // Captured keys replace the longitudinal index formerly at the port end.
    cuboid(key_left,key_right,iy0-0.74,iy0+0.10,base_h-1.60,base_h+eps);
}
module common_bay() {
    // One unobstructed span, open to the rim. Its roof is printed on the lid.
    yz_prism(ox0-0.2,0.45-ox0+0.2,[
        [bay_y0,base_h+eps],[bay_y0,apron_t+bay_ch],
        [bay_y0+bay_ch,apron_t],[bay_y1-bay_ch,apron_t],
        [bay_y1,apron_t+bay_ch],[bay_y1,base_h+eps]
    ]);
}
module body() {
    difference() {
        union() {
            rrect(ox0,ox1,oy0,oy1,corner_radius,0,base_h);
            if (cable_shelf)
                rrect(ox0-apron_len,ox1,oy0,oy1,corner_radius,0,apron_t);
            if(part!="gauge") mounting_lug();
        }
        rrect(inside_x0,inside_x1,inside_y0,inside_y1,0.8,floor_t,base_h-floor_t+eps);
        common_bay();
        both_sides() {
            root_seat(4.0,4.4);
            root_seat(first_pin+18.5*pitch,5.4);
        }
        if (cable_shelf) cable_tie_cuts();
        both_sides() {
            for (xc=pocket_x) pocket(xc);
            key_cut();
        }
        
        // Shallow release scoop. A narrow inner rim still backs the joint.
        translate([inside_x1-15.30,oy1+0.1,base_h+5.0]) rotate([90,0,0])
            cylinder(r=6.5,h=1.90,$fn=96);
    }
}


// Each pin row has a clear, full-depth channel. Feet support only the bare
// centre of the underside. The stop sits between the connector footprints.
module supports() {
    for(x=[10.2,32,pcb_length-5])
        rrect(x-1.4,x+1.4,3.85,pcb_width-3.85,0.85,floor_t-e,under_pcb_gap+e);
    cuboid(-0.60,1.55,mid-1.45,mid+1.45,floor_t-e,pcb_z);
    cuboid(-0.60,-end_gap,mid-1.36,mid+1.36,floor_t-e,pcb_z+1.20);
    both_sides(){
        // Rear edge stops flank the 18 mm module.
        rrect(pcb_length+end_gap,pcb_length+2.75,-0.55,2.85,0.44,
              floor_t-e,pcb_top+0.30-floor_t+e);
        // Short ribs limit side play without crossing the header lanes.
        for(x=[11.8,31.0,pcb_length-2.6])
            cuboid(x-1.25,x+1.25,iy0-e,-edge_gap,floor_t-e,pcb_z+1.25);
        board_clip(4.0,4.4,3.7,front_tip_gap);
        board_clip(first_pin+18.5*pitch,5.4,1.14,rear_tip_gap);
    }
}
// Shallow relief around the spring root. The ramp blends it into the floor.
// 1.40 mm local minimum, 1.80 mm across both rows of pin tips.
module root_seat(x,w) {
    hull() {
        rrect(x-w/2-0.36,x+w/2+0.36,-1.60,0.24,0.28,root_z,0.02);
        rrect(x-w/2-0.76,x+w/2+0.76,-2.0,0.64,0.48,floor_t,eps);
    }
}
module board_clip(x,w,tip_w,tip_gap) {
    // Both sides flex out. The rear tooth lands between two soldered pins.
    a=-1.22; b=-0.10; z=pcb_top+tip_gap;
    yz_prism(x-w/2,w,[[a,root_z-e],[b,root_z-e],[b,z+0.46],
                      [a+0.40,z+1.36],[a,z+1.36]]);
    yz_prism(x-tip_w/2,tip_w,[[b-0.35,z-0.18],[b,z-0.18],[lip,z],
                  [lip,z+0.34],[b-0.18,z+1.18],[b-0.48,z+1.18]]);
}
module base() {
    union(){body(); supports();}
}
// Short print pair with both front catches. Check actual plug housings
// while the lid is on. Support the free PCB end during the test.
module gauge(){
    intersection(){base();cuboid(-30,23,oy0-1,oy1+1,-1,base_h+1);}
}
module rounded(x0,x1,y0,y1,r,h) {
    hull() for(x=[x0+r,x1-r],y=[y0+r,y1-r])
        translate([x,y,0]) cylinder(h=h,r=r);
}

module face() {
    // A full flat bearing surface spans the rim. Only the outer face is beveled.
    hull() for(x=[ox0+corner_radius,ox1-corner_radius],
               y=[oy0+corner_radius,oy1-corner_radius]) {
        translate([x,y,0])
            cylinder(h=edge_chamfer,r1=corner_radius-edge_chamfer,r2=corner_radius);
        translate([x,y,edge_chamfer-e])
            cylinder(h=plate-edge_chamfer+e,r=corner_radius);
    }
}
module window_recess() {
    // Keep the closed LED membrane flat on the build plate.
    translate([led_position[0],led_position[1],membrane])
        cylinder(h=plate-membrane+e,d=window_d,$fn=64);
}
module brace() {
    // A continuous rectangular rib connects all four corners of the inner panel.
    // A wide circular relief keeps reinforcement away from the window.
    x0=1.6; x1=ix1-2.0; y0=1.25; y1=body_w-y0; r=3.6;
    translate([0,0,plate-e]) difference() {
        rounded(x0,x1,y0,y1,r,rib_height+e);
        translate([0,0,panel_add+e])
            rounded(x0+rib_wall,x1-rib_wall,y0+rib_wall,y1-rib_wall,
                    r-rib_wall,rib_height-panel_add+e);
        translate([led_position[0],led_position[1],-e])
            cylinder(h=panel_add+3*e,r1=4.5-2*e,r2=4.5+panel_add+e);
    }
}

module catch(xpos) {
    // Both root transitions are quarter circles, tangent to the panel and arm.
    y=iy0+arm_space;
    b=y+arm_thickness;
    r=root_r;
    translate([0,0,plate]) yz_prism(xpos-arm_width/2,arm_width,concat(
        [[y-r,-eps],[b+r,-eps]],
        [for(a=[270:-10:180]) [b+r+r*cos(a),r+r*sin(a)]],
        [[b,reach],[y,reach],[y-tooth,peak+peak_flat],[y-tooth,peak],[y,start]],
        [for(a=[0:-10:-90]) [y-r+r*cos(a),r+r*sin(a)]]
    ));
}
module guide(length,h=1.8,t=1.0) {
    yz_prism(0,length,[[0,-eps],[t,-eps],[t,h],[0.34,h],[0,h-0.34]]);
}
module lid_guides() {
    translate([0,0,plate]) {
        both_sides() {
            translate([3.1,iy0+guide_gap,0]) guide(9.2);
            translate([inside_x1-19.30,iy0+guide_gap,0]) guide(9.6);
            translate([key_left+0.18,iy0-0.53,0])
                guide(key_right-key_left-0.36,1.32,0.95);
        }
        translate([ix1-guide_gap,4.1,0]) rotate([0,0,90]) guide(body_w-8.2);
    }
}
module port_roof() {
    // Printed in one piece with the lid, avoiding a bridge across the bay.
    low=bay_y0+0.34; high=bay_y1-0.34;
    // Full section of the reinforcing bar sits behind the plug housing.
    // The outside face and first 1.6 mm of the lid remain continuous.
    cuboid(-0.62,1.66,low,high,plate-eps,plate+cap_lip);
    // In print coordinates the mounting lug will be on the high-Y side.
    // Each optional lid covers one half of the bay with a broad solid wall.
    if (access!="both") {
        left=(access=="near") ? low+0.05 : mid+0.45;
        right=(access=="near") ? mid-0.45 : high-0.05;
        d=plate+base_h-apron_t-0.35;
        yz_prism(ox0,1.56,[
            [left,plate-eps],[right,plate-eps],
            [right,d-0.62],[right-0.62,d],
            [left+0.62,d],[left,d-0.62]
        ]);
    }
}

module usb_mark() {
    // Raised inside only. Viewed from the clip side the arrow points to USB.
    translate([0,0,plate+panel_add-e]) linear_extrude(height=0.4+e,convexity=5) {
        polygon([[3.9,mid],[5.9,mid-1.7],[5.9,mid+1.7]]);
        translate([6.85,mid]) text("USB",size=3.05,
            font="Liberation Sans:style=Bold",halign="left",valign="center",$fn=28);
    }
}

module lid() {
    difference() {
        union() {
            face();
            brace();
            lid_guides();
            port_roof();
            both_sides() for (x=pocket_x) catch(x);
            if(mark_usb) usb_mark();
        }
        window_recess();
    }
}

module header_plastic() {
    both_sides() cuboid(first_pin-pitch/2,first_pin+21.5*pitch,0,2.54,pcb_z-2.54,pcb_z);
}
module pins() {
    both_sides() for(i=[0:21]) {
        x=first_pin+i*pitch;
        cuboid(x-0.32,x+0.32,0.95,1.59,pcb_z-pin_projection,pcb_top+1.65);
        translate([x,1.27,pcb_top-e]) cylinder(h=1.1,d1=1.95,d2=0.95,$fn=12);
    }
}
function slot(y,z,w,h)=concat(
    [for(a=[-90:10:90]) [y+(w-h)/2+h/2*cos(a),z+h/2*sin(a)]],
    [for(a=[90:10:270]) [y-(w-h)/2+h/2*cos(a),z+h/2*sin(a)]]);
module sockets(){
    for(y=usb_center_y) {
        // Rounded USB-C shell with an explicit mouth and central tongue.
        zc=pcb_top+socket_h/2;
        difference(){
            yz_prism(-usb_protrusion,6.4+usb_protrusion,slot(y,zc,socket_w,socket_h));
            yz_prism(-usb_protrusion-e,4,slot(y,zc,8.52,2.54));
        }
        cuboid(-usb_protrusion+0.48,3.6,y-3.22,y+3.22,zc-0.30,zc+0.30);
    }
}
module pcb(){cuboid(0,pcb_length,0,pcb_width,pcb_z,pcb_top);}
module module_board(){cuboid(pcb_length-19.2,pcb_length+overhang,mid-9,mid+9,pcb_top,pcb_top+1);}
module shield(){cuboid(pcb_length-18.8,pcb_length-0.55,mid-8.8,mid+8.8,pcb_top+1,pcb_top+component_height);}
module led(){translate([led_position[0],pcb_width-led_position[1],pcb_top]) translate([-1.8,-1.8,0]) cube([3.6,3.6,1.85]);}
module components(){
    for(y=[7.5,pcb_width-7.5])
        cuboid(12,15.8,y-2.1,y+2.1,pcb_top,pcb_top+component_height);
    cuboid(18,23,9,14,pcb_top,pcb_top+2);
    cuboid(33,40,7,16,pcb_top,pcb_top+2);
}
module board_reference(){
    color("DarkSlateGray") {pcb();module_board();}
    color("Gray"){sockets();shield();}
    color("Black"){components();header_plastic();}
    color("Gold")pins();
    color("White")led();
}
module seated_lid(lift=0) {
    translate([0,body_w,base_h+plate+lift]) rotate([180,0,0]) lid();
}
if(part=="base") base();
else if(part=="lid") lid();
else if(part=="gauge") gauge();
else if(part=="gauge_lid") intersection(){
    lid();
    cuboid(-30,23,oy0-1,oy1+1,-1,base_h+1);
}
else if(part=="layout") {
    base();
    translate([0,oy1-oy0+10,0]) lid();
}
else if(part=="assembly" || part=="exploded"){
    color("SlateGray") base();
    translate([0,0,part=="exploded"?16:0]) board_reference();
    color("Gainsboro") seated_lid(part=="exploded" ? 32 : 0);
}
