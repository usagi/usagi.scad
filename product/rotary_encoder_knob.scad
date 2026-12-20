include <../part/shaft.scad>
include <../geometry/chamfered_cube.scad>

/// EC11 ロータリーエンコーダー用パラメトリック・カスタムノブ (usagi.kicad 2.0 EC11 と対になる造形モジュール)
/// @param outer_diameter   ノブ外径 [mm] (1Uキー枠内に収める場合は 18〜19mm、大型ボリュームノブなら 24〜34mm)
/// @param height           ノブ全高 [mm]
/// @param skirt_height     下部スカートの高さ [mm] (EC11 の M7 ナット・ブッシングを目隠しする段差)
/// @param shaft_type       軸穴タイプ: "D" (EC11 Dカット軸 6.0mm / D面 4.5mm) | "slotted" (ローレット割り軸 6.0mm)
/// @param shaft_diameter   エンコーダー軸径 [mm] (EC11 標準 = 6.0)
/// @param d_flat_depth     D軸の切り欠き残り幅 [mm] (EC11 標準 = 4.5)
/// @param shaft_hole_depth 軸穴の深さ [mm]
/// @param shaft_clearance  3Dプリンター膨張・収縮クリアランス [mm] (+で緩く, -できつく; 目安 +0.06〜+0.12)
/// @param knurl_count      外周ローレット(縦溝グリップ)の数 (0 で溝なしスムース円筒)
/// @param knurl_depth      外周ローレットの溝深さ [mm]
/// @param top_indicator    天面デザイン: "dimple" (指回し用ディンプル窪み) | "line" (指針マーカー) | "none"
module rotary_encoder_knob
( outer_diameter = 18.5
, height = 14.5
, skirt_height = 2.4
, shaft_type = "D"
, shaft_diameter = 6.0
, d_flat_depth = 4.5
, shaft_hole_depth = 10.5
, shaft_clearance = 0.08
, knurl_count = 28
, knurl_depth = 0.42
, top_indicator = "dimple"
, body_color = [ 0.15, 0.18, 0.23 ]
, accent_color = [ 0.92, 0.74, 0.26 ]
)
{
  r_out = outer_diameter / 2;
  skirt_h = min( skirt_height, height * 0.45 );
  grip_h = height - skirt_h;
  eff_sd = shaft_diameter + shaft_clearance * 2;
  eff_df = d_flat_depth + shaft_clearance * 2;
  boss_od = eff_sd + 3.2;

  module _knob_body()
  {
    difference()
    {
      union()
      {
        // 下部スマートスカート
        if ( skirt_h > 0 )
          shaft
          ( diameter = outer_diameter - 1.2
          , length = skirt_h + 0.4
          , bottom_chamfering_angle = 45
          , bottom_chamfering_length = 0.35
          , top_chamfering_angle = 0
          , top_chamfering_length = 0
          , $fn = 96
          );

        // 上部グリップ本体
        translate( [ 0, 0, skirt_h ] )
          shaft
          ( diameter = outer_diameter
          , length = grip_h
          , top_chamfering_angle = 45
          , top_chamfering_length = 1.15
          , bottom_chamfering_angle = 45
          , bottom_chamfering_length = 0.35
          , $fn = 96
          );
      }

      // 外周フルート溝 (ローレット)
      if ( knurl_count > 0 && knurl_depth > 0 )
        for ( i = [ 0 : knurl_count - 1 ] )
          rotate( [ 0, 0, i * 360 / knurl_count ] )
            translate( [ r_out + knurl_depth * 0.35, 0, skirt_h + 0.6 ] )
              cylinder( r = knurl_depth, h = max( 1.0, grip_h - 1.9 ), $fn = 18 );

      // 裏面軽量化＆M7ナット逃げキャビティ
      cav_d = max( boss_od + 1.5, outer_diameter - 4.4 );
      cav_z = min( height - 2.6, skirt_h + 2.4 );
      translate( [ 0, 0, -0.05 ] )
        difference()
        {
          cylinder( d = cav_d, h = cav_z + 0.05, $fn = 64 );
          translate( [ 0, 0, -0.05 ] )
            cylinder( d = boss_od, h = cav_z + 0.20, $fn = 48 );
        }

      // EC11 シャフト穴 (Dカット または 割り軸スリット板)
      hole_h = min( height - 1.6, shaft_hole_depth );
      translate( [ 0, 0, -0.05 ] )
      {
        difference()
        {
          cylinder( d = eff_sd, h = hole_h + 0.05, $fn = 48 );
          if ( shaft_type == "D" )
          {
            // Dカット平面キー (+Y 側をフラットに詰める)
            flat_y = -eff_sd / 2 + eff_df;
            translate( [ -eff_sd, flat_y, -0.1 ] )
              cube( [ eff_sd * 2, eff_sd, hole_h + 0.3 ] );
          }
          else if ( shaft_type == "slotted" )
          {
            // 割り軸の中央スリットに噛み合う薄板リブ
            translate( [ -eff_sd, -0.38, 1.5 ] )
              cube( [ eff_sd * 2, 0.76, hole_h ] );
          }
        }
        // 軸挿入口の誘いテーパー
        cylinder( d1 = eff_sd + 0.8, d2 = eff_sd, h = 0.75, $fn = 48 );
      }

      // 天面ディンプルまたは指針溝
      if ( top_indicator == "dimple" )
        translate( [ r_out * 0.52, 0, height + 1.35 ] )
          sphere( r = 2.15, $fn = 36 );
      else if ( top_indicator == "line" )
        translate( [ r_out * 0.46, 0, height - 0.55 ] )
          cube( [ r_out * 0.65, 1.10, 1.30 ], center = true );
    }
  }

  if ( body_color != [ ] )
    color( body_color )
      _knob_body();
  else
    _knob_body();

  // 指針インレイマーカー (マルチカラー .3mf 対応)
  if ( top_indicator == "line" )
  {
    if ( accent_color != [ ] )
      color( accent_color )
        translate( [ r_out * 0.44, 0, height - 0.52 ] )
          cube( [ r_out * 0.58, 1.02, 0.50 ], center = true );
    else
      translate( [ r_out * 0.44, 0, height - 0.52 ] )
        cube( [ r_out * 0.58, 1.02, 0.50 ], center = true );
  }
}
