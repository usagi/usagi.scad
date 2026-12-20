include <Cherry_MX_Red.scad>
include <../../../../utility/vector/concat_without_duplication.scad>

/// Kailh BOX Red (防塵角囲み BOX クロス・リニア)
reference_switch_parameters_Kailh_BOX_Red =
  [ [ "Kailh BOX Red"
    , concat_without_duplication
      ( reference_switch_parameters_Cherry_MX_Red[ 0 ][ 1 ]
      , [ [ "stem_box_wall", [ 6.00, 6.00, 0.58, 3.60, 0.55 ] ]
        , [ "stem_bottom_shaft_height", [ 9.20, 0.00 ] ]
        , [ "stem_color", to_RGB_from_HSL( [ 2, 0.86, 0.46 ] ) ]
        ]
      )
    ]
  ];

/// Kailh BOX White (防塵角囲み BOX クロス・クリックバー式クリッキー)
reference_switch_parameters_Kailh_BOX_White =
  [ [ "Kailh BOX White"
    , concat_without_duplication
      ( reference_switch_parameters_Kailh_BOX_Red[ 0 ][ 1 ]
      , [ [ "stem_skirt_notch_length", 1.80 ]
        , [ "stem_color", [ 0.95, 0.96, 0.98 ] ]
        ]
      )
    ]
  ];
