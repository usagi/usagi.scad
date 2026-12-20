include <Cherry_MX_Red.scad>
include <../../../../utility/vector/concat_without_duplication.scad>

/// Kailh Pro Burgundy (赤茶リニア / 1.7mm 浅めアクチュエーション — Issue #2「茶(linear)」対応)
reference_switch_parameters_Kailh_Pro_Burgundy =
  [ [ "Kailh Pro Burgundy"
    , concat_without_duplication
      ( reference_switch_parameters_Cherry_MX_Red[ 0 ][ 1 ]
      , [ [ "stem_craw_extruding_map"
          , [ [ 2.95, 0.35 ]
            , [ 6.90, 1.00 ]
            ]
          ]
        , [ "stem_bottom_shaft_height", [ 9.35, 0.00 ] ] // 3.6mm ショートストローク用ロングポール
        , [ "stem_color", to_RGB_from_HSL( [ 352, 0.72, 0.24 ] ) ]
        ]
      )
    ]
  ];
