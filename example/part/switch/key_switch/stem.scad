include <../../../../part/switch/key_switch/stem.scad>
include <../../../../part/switch/key_switch/make_switch_parameters.scad>

$fs = 0.1;
$fa = 5;

// --- 1列目: Kailh Choc V1 ロープロファイル系 ---
translate( [ -30, 0, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Choc Red" ) );

translate( [ -15, 0, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Choc Brown" ) );

translate( [ 0, 0, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Choc White" ) );

// --- 2列目: Cherry MX & Invyr UHMWPE 系 ---
translate( [ -30, 14, 0 ] )
  key_switch_stem( make_switch_parameters( "Cherry MX Red" ) );

translate( [ -15, 14, 0 ] )
  key_switch_stem( make_switch_parameters( "Cherry MX Brown" ) );

translate( [ 0, 14, 0 ] )
  key_switch_stem( make_switch_parameters( "Cherry MX Blue" ) );

translate( [ 15, 14, 0 ] )
  key_switch_stem( make_switch_parameters( "Cherry MX Speed Silver" ) );

translate( [ 30, 14, 0 ] )
  key_switch_stem( make_switch_parameters( "Invyr UHMWPE Linear" ) );

// --- 3列目: Kailh MX / Pro / Speed / 防塵 BOX 系 (#2) ---
translate( [ -30, 28, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Pro Burgundy" ) );

translate( [ -15, 28, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Speed Bronze" ) );

translate( [ 0, 28, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Speed Gold" ) );

translate( [ 15, 28, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Speed Copper" ) );

translate( [ 30, 28, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh BOX White" ) );

// --- お好み応答性＆3Dプリンター膨張補正カスタム例 ---
my_switch_parameters = make_switch_parameters
( base_name = "Cherry MX Red"
, custom_parameters =
  [ [ "stem_color", to_RGB_from_HSL( [ 330, 1, 0.85 ] ) ]
  , [ "stem_craw_extruding_map"
    , [ [ 3.20, 0.40 ]
      , [ 4.00, 0.60 ]
      , [ 4.50, 0.90 ]
      , [ 5.70, 1.00 ]
      , [ 6.90, 1.00 ]
      ]
    ]
  ]
);

translate( [ 15, 0, 0 ] )
  key_switch_stem( my_switch_parameters, xy_offset = 0.02 );
