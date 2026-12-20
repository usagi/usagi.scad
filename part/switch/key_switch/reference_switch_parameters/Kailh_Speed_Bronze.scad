include <Cherry_MX_Red.scad>
include <../../../../utility/vector/concat_without_duplication.scad>

/// Kailh Speed Bronze (薄茶/ブロンズ・クリックバー式クリッキー — Issue #2「薄茶(clicky)」対応)
reference_switch_parameters_Kailh_Speed_Bronze =
  [ [ "Kailh Speed Bronze"
    , concat_without_duplication
      ( reference_switch_parameters_Cherry_MX_Red[ 0 ][ 1 ]
      , [ [ "stem_craw_extruding_map"
          , [ [ 2.80, 0.15 ]
            , [ 6.75, 0.98 ]
            ]
          ]
        // 背面クリックバー弾き用の突起特徴をスカート高さと切り欠きで再現
        , [ "stem_skirt_height", [ 6.40, 6.20, 5.00 ] ]
        , [ "stem_skirt_notch_length", 1.80 ]
        , [ "stem_bottom_shaft_height", [ 9.45, 0.00 ] ] // 3.5mm Speed ストローク
        , [ "stem_color", to_RGB_from_HSL( [ 28, 0.46, 0.44 ] ) ]
        ]
      )
    ]
  ];
