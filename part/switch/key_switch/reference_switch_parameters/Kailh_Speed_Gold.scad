include <Cherry_MX_Blue.scad>
include <../../../../utility/vector/concat_without_duplication.scad>

/// Kailh Speed Gold (黄土色ステム・クリッキージャケット式 — Issue #2「黄土(clicky)」対応)
reference_switch_parameters_Kailh_Speed_Gold =
  [ [ "Kailh Speed Gold"
    , concat_without_duplication
      ( reference_switch_parameters_Cherry_MX_Blue[ 0 ][ 1 ]
      , [ [ "stem_craw_extruding_map"
          , [ [ 2.75, 0.35 ]
            , [ 3.55, 0.88 ]
            , [ 4.55, 0.76 ]
            , [ 6.80, 0.92 ]
            ]
          ]
        , [ "stem_bottom_shaft_height", [ 9.35, 0.65 ] ] // 1.4mm 浅めアクチュエーション
        , [ "stem_color", to_RGB_from_HSL( [ 40, 0.76, 0.42 ] ) ]
        , [ "stem_skirt_color", [ 0.96, 0.96, 0.96 ] ]
        ]
      )
    ]
  ];
