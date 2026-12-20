/// Mechanical parts showcase: bearing, pipe, shaft, shaft_support_block_T, rounded_cube
include <../../usagi.scad>

$fa = 4;
$fs = $preview ? 0.25 : 0.10;

// 1. Shielded radial ball bearing (608 proportion: 8x22x7)
color( [ 0.72, 0.76, 0.82 ] )
  translate( [ -22, 0, 0 ] )
    bearing
    ( inner_diameter    = 8
    , outer_diameter    = 22
    , length            = 7
    , chamfering_radius = 0.4
    , number_of_ball    = 7
    , shield            = true
    );

// 2. Open ball bearing showing 8 balls evenly spaced (606 proportion: 6x17x6)
color( [ 0.82, 0.84, 0.88 ] )
  translate( [ 4, 0, 0 ] )
    bearing
    ( inner_diameter    = 6
    , outer_diameter    = 17
    , length            = 6
    , chamfering_radius = 0.3
    , number_of_ball    = 8
    , shield            = false
    );

// 3. T-type shaft support block + R-chamfered shaft
translate( [ 25, -3, 5 ] )
{
  color( [ 0.78, 0.82, 0.88 ] )
    shaft_support_block_T
    ( shaft_diameter          = 4
    , shaft_bottom_height     = 5
    , shaft_upper_height      = 5.5
    , block_length            = 6
    , slit_length             = 0.5
    , slit_hole_diameter      = 2.2
    , top_width               = 7
    , bottom_width            = 16
    , bottom_height           = 3.0
    , bottom_hole_diameter    = 2.2
    , bottom_hole_position    = 5.8
    , bottom_center_clearance = 0.6
    );
  color( [ 0.92, 0.64, 0.24 ] )
    translate( [ 0, -3, 0 ] )
      rotate( [ -90, 0, 0 ] )
        shaft( 3.9, 12, chamfering_length = 0.6, chamfering_type = "R" );
}

// 4. R/C-chamfered pipe + rounded_cube base
color( [ 0.38, 0.74, 0.62 ] )
  translate( [ -10, 20, 0 ] )
    pipe
    ( inner_diameter           = 6
    , outer_diameter           = 14
    , length                   = 9
    , outer_chamfering_length  = 1.2
    , outer_chamfering_type    = "R"
    , inner_chamfering_length  = 0.8
    , inner_chamfering_type    = "C"
    );

color( [ 0.64, 0.54, 0.86 ] )
  translate( [ 12, 20, 4 ] )
    rounded_cube( [ 14, 10, 8 ], radius = 1.5, center = true );
