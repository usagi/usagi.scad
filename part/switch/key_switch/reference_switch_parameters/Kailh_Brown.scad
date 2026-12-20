include <Cherry_MX_Brown.scad>
include <../../../../utility/vector/concat_without_duplication.scad>

/// Kailh Brown (スタンダード茶軸タクタイル)
reference_switch_parameters_Kailh_Brown =
  [ [ "Kailh Brown"
    , concat_without_duplication
      ( reference_switch_parameters_Cherry_MX_Brown[ 0 ][ 1 ]
      , [ [ "stem_craw_extruding_map"
          , [ [ 3.15, 0.40 ]
            , [ 3.95, 0.84 ]
            , [ 4.95, 0.74 ]
            , [ 6.90, 0.90 ]
            ]
          ]
        , [ "stem_color", to_RGB_from_HSL( [ 22, 0.52, 0.24 ] ) ]
        ]
      )
    ]
  ];
