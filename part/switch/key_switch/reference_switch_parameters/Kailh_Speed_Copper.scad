include <Cherry_MX_Brown.scad>
include <../../../../utility/vector/concat_without_duplication.scad>

/// Kailh Speed Copper (銅茶色・極浅1.1mmタクタイル)
reference_switch_parameters_Kailh_Speed_Copper =
  [ [ "Kailh Speed Copper"
    , concat_without_duplication
      ( reference_switch_parameters_Cherry_MX_Brown[ 0 ][ 1 ]
      , [ [ "stem_craw_extruding_map"
          , [ [ 2.65, 0.38 ]
            , [ 3.35, 0.88 ]
            , [ 4.30, 0.72 ]
            , [ 6.85, 0.90 ]
            ]
          ]
        , [ "stem_bottom_shaft_height", [ 9.45, 0.00 ] ]
        , [ "stem_color", to_RGB_from_HSL( [ 18, 0.62, 0.30 ] ) ]
        ]
      )
    ]
  ];
