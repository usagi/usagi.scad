// 3Dプリンター(FDM / 光造形)の膨張・収縮に対する「キースイッチ＆キーキャップ嵌合クリアランス」実物合わせテスター
// --------
//   手持ちの市販キースイッチ(Cherry MX / Kailh BOX / Kailh Choc V1)と市販キーキャップをこのテスターに挿し比べるだけで、
//   お使いの3Dプリンター＋樹脂/フィラメントにおけるベストな補正値 (stem_clearance / stem_xy_offset) が一発で分かります！
//   - 上段(メスボス): 市販の MX スイッチを挿して一番気持ちよく嵌まる目盛り -> keycap( stem_clearance = その値 )
//   - 中段(オス十字): 市販の MX キーキャップを挿して一番気持ちよく嵌まる目盛り -> the_MX_of_the_ring( stem_xy_offset = その値 )
//   - 下段(Choc V1): 市販の Choc V1 スイッチ/キャップとの嵌合確認用 (INCLUDE_CHOC = true 時)
// --------

/* [Tester Range] */
// テストする補正オフセットの最小値 [mm]
OFFSET_MIN = -0.06;
// テストする補正オフセットの刻み幅 [mm]
OFFSET_STEP = 0.03;
// テストする補正オフセットの最大値 [mm]
OFFSET_MAX = 0.12;
// Kailh Choc V1 テスト列も同時に造形するか
INCLUDE_CHOC = true;

/* [Appearance] */
BASE_HEIGHT = 2.0;
BASE_COLOR = [ 0.15, 0.18, 0.24 ];
FEMALE_COLOR = [ 0.22, 0.72, 0.78 ];
MALE_COLOR = [ 0.92, 0.34, 0.38 ];
CHOC_COLOR = [ 0.94, 0.76, 0.28 ];
TEXT_COLOR = [ 0.95, 0.96, 0.98 ];
TEXT_FONT = "Yu Gothic,Noto Sans CJK JP,Liberation Sans:style=Bold";

$fs = 0.15;
$fa = 5;

include <../usagi.scad>

keycap_stem_tester
( offset_min = OFFSET_MIN
, offset_step = OFFSET_STEP
, offset_max = OFFSET_MAX
, include_choc = INCLUDE_CHOC
);

module keycap_stem_tester
( offset_min = -0.06
, offset_step = 0.03
, offset_max = 0.12
, include_choc = true
)
{
  count = round( ( offset_max - offset_min ) / offset_step ) + 1;
  pitch_x = 12.0;
  total_w = count * pitch_x + 8.0;
  total_d = include_choc ? 36.0 : 26.0;
  y_female = include_choc ? 10.5 : 5.5;
  y_male   = include_choc ?  0.0 : -5.0;
  y_choc   = -10.5;

  // 1. ベースプレート
  color( BASE_COLOR )
    difference()
    {
      translate( [ -total_w / 2, -total_d / 2 - 2.0, -BASE_HEIGHT ] )
        chamfered_cube( [ total_w, total_d + 4.0, BASE_HEIGHT ], chamfering_parameters = [ 45, 0.4, "C" ] );
      // ストラップ用丸穴
      translate( [ -total_w / 2 + 3.2, total_d / 2 - 1.2, -BASE_HEIGHT - 0.1 ] )
        cylinder( d = 3.0, h = BASE_HEIGHT + 0.3, $fn = 24 );
    }

  // 2. タイトル＆数値ラベル (マルチカラー .3mf 対応で別色トップレベル配置)
  color( TEXT_COLOR )
  {
    translate( [ 0, total_d / 2 - 0.4, 0 ] )
      linear_extrude( 0.35 )
        text( "USAGI.SCAD MX/CHOC FIT TESTER [mm]", size = 2.0, font = TEXT_FONT, halign = "center", valign = "center" );

    for ( i = [ 0 : count - 1 ] )
    {
      off = offset_min + i * offset_step;
      cx = ( i - ( count - 1 ) / 2 ) * pitch_x;
      sign_str = off > 1.0e-5 ? "+" : ( off < -1.0e-5 ? "-" : "±" );
      val_ms = round( abs( off ) * 100 );
      d1 = floor( val_ms / 10 );
      d2 = val_ms - d1 * 10;
      lbl = str( sign_str, "0.", d1, d2 );

      translate( [ cx, -total_d / 2 - 0.2, 0 ] )
        linear_extrude( 0.35 )
          text( lbl, size = 1.85, font = TEXT_FONT, halign = "center", valign = "center" );
    }
  }

  // 3. 上段: MX キーキャップ用メス十字ボス (stem_clearance = off)
  color( FEMALE_COLOR )
    for ( i = [ 0 : count - 1 ] )
    {
      off = offset_min + i * offset_step;
      cx = ( i - ( count - 1 ) / 2 ) * pitch_x;
      cx_len = 4.10 + off * 2;
      cx_thk = max( 0.60, 1.17 + off * 2 );
      cy_thk = max( 0.60, 1.31 + off * 2 );
      cy_len = 4.10 + off * 2;

      translate( [ cx, y_female, -0.05 ] )
        difference()
        {
          cylinder( d = 6.20, h = 4.45, $fn = 48 );
          translate( [ 0, 0, 0.45 ] )
            linear_extrude( 4.20 )
            {
              square( [ cx_len, cx_thk ], center = true );
              square( [ cy_thk, cy_len ], center = true );
            }
        }
    }

  // 4. 中段: MX ステム用オス十字ポスト (xy_offset = off)
  color( MALE_COLOR )
    for ( i = [ 0 : count - 1 ] )
    {
      off = offset_min + i * offset_step;
      cx = ( i - ( count - 1 ) / 2 ) * pitch_x;
      translate( [ cx, y_male, 0 ] )
      {
        translate( [ -3.0, -3.0, -0.05 ] )
          chamfered_cube( [ 6.0, 6.0, 1.05 ], chamfering_parameters = [ 45, 0.25, "C" ] );
        translate( [ 0, 0, 0.98 ] )
          key_switch_stem
          ( reference_switch_parameters_Cherry_MX
          , enable_cap_connector = true
          , enable_stage = false
          , enable_rails = false
          , enable_skirt = false
          , enable_shaft = false
          , xy_offset = off
          );
      }
    }

  // 5. 下段: Choc V1 二本足メス穴ソケット (xy_offset = -off でクリアランステスト)
  if ( include_choc )
    color( CHOC_COLOR )
      for ( i = [ 0 : count - 1 ] )
      {
        off = offset_min + i * offset_step;
        cx = ( i - ( count - 1 ) / 2 ) * pitch_x;
        hx = max( 0.50, 1.20 + off * 2 );
        hy = max( 1.20, 3.00 + off * 2 );
        translate( [ cx, y_choc, -0.05 ] )
          difference()
          {
            translate( [ -4.6, -2.5, 0 ] )
              chamfered_cube( [ 9.2, 5.0, 3.25 ], chamfering_parameters = [ 45, 0.25, "C" ] );
            for ( sx = [ -1, +1 ] )
              translate( [ sx * 2.85, 0, 3.30 ] )
                chamfered_hole( [ hx, hy, 3.10 ], apertural_angle = 110, apertural_length = 0.18, center = true );
          }
      }
}
