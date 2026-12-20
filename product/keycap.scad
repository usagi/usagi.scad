include <../geometry/rounded_cube.scad>
include <../geometry/chamfered_cube.scad>

/// 自作キーボード＆ The MX of the Ring 向けパラメトリック・キーキャップ造形モジュール
/// @param mount          スイッチ接合タイプ: "MX" (Cherry MX / Kailh / BOX 十字軸対応) | "Choc" (Kailh Choc V1 二本足)
/// @param u_width        キー幅 [U] (1.0 = 1U, 1.25, 1.5, 1.75, 2.0 ...)
/// @param u_depth        キー奥行 [U] (1.0 = 1U)
/// @param profile        天面形状: "cylindrical" (円筒ディッシュ) | "spherical" (球面ディッシュ/DSA風) | "flat" (フラット)
/// @param total_height   キーキャップ全高 [mm] (省略0時は MX=8.2mm, Choc=4.2mm を自動採用)
/// @param wall_thickness 外壁の厚み [mm]
/// @param stem_clearance 3Dプリンター膨張・収縮補正クリアランス [mm]
///                         +: 十字穴を広げる / Choc足を細くする (FDM の太り対策、目安 +0.04〜+0.10)
///                         -: 十字穴を狭める / Choc足を太くする (きつめ嵌合・収縮対策、目安 -0.04〜0.00)
/// @param legend         天面に彫り込む刻印テキスト (空文字 "" で刻印なし)
/// @param legend_size    刻印フォントサイズ [mm]
/// @param legend_depth   刻印深さ [mm]
/// @param homing         ホームポジション突起: "none" | "bar" | "dot"
/// @param cap_color      本体カラー (RGB/RGBA または色名, [ ] で色指定なし)
/// @param legend_color   インレイ/突起カラー
module keycap
( mount = "MX"
, u_width = 1.0
, u_depth = 1.0
, profile = "cylindrical"
, total_height = 0
, wall_thickness = 1.35
, stem_clearance = 0.04
, legend = ""
, legend_size = 4.2
, legend_depth = 0.45
, homing = "none"
, cap_color = [ 0.16, 0.20, 0.26 ]
, legend_color = [ 0.94, 0.76, 0.28 ]
, text_font = "Yu Gothic,Noto Sans CJK JP,Liberation Sans:style=Bold"
)
{
  is_choc = ( mount == "Choc" );
  pitch_x = is_choc ? 18.0 : 19.05;
  pitch_y = is_choc ? 17.0 : 19.05;
  gap     = is_choc ? 0.50 : 0.90;

  base_w  = u_width * pitch_x - gap;
  base_d  = u_depth * pitch_y - gap;
  taper_x = is_choc ? 2.10 : 4.60;
  taper_y = is_choc ? 2.10 : 4.60;
  top_w   = max( 6.0, base_w - taper_x );
  top_d   = max( 6.0, base_d - taper_y );

  h_cap   = total_height > 0 ? total_height : ( is_choc ? 4.20 : 8.20 );
  top_thick = is_choc ? 1.25 : 1.65;
  cav_h   = max( 1.2, h_cap - top_thick );
  dish_depth = profile == "flat" ? 0 : ( is_choc ? 0.55 : 0.95 );
  top_z   = h_cap - dish_depth * 0.65;

  module _frustum_shell( bw, bd, tw, td, h, r_bot, r_top )
  {
    hull()
    {
      translate( [ 0, 0, 0.05 ] )
        linear_extrude( 0.10 )
          offset( r = r_bot )
            square( [ max( 0.5, bw - r_bot * 2 ), max( 0.5, bd - r_bot * 2 ) ], center = true );
      translate( [ 0, 0, max( 0.2, h - 0.10 ) ] )
        linear_extrude( 0.10 )
          offset( r = r_top )
            square( [ max( 0.5, tw - r_top * 2 ), max( 0.5, td - r_top * 2 ) ], center = true );
    }
  }

  module _top_dish()
  {
    if ( profile == "cylindrical" )
    {
      r_cyl = ( top_w * top_w ) / ( 8 * dish_depth ) + dish_depth / 2;
      translate( [ 0, 0, h_cap + r_cyl - dish_depth ] )
        rotate( [ 90, 0, 0 ] )
          cylinder( r = r_cyl, h = base_d + 4, center = true, $fn = 96 );
    }
    else if ( profile == "spherical" )
    {
      span = max( top_w, top_d );
      r_sph = ( span * span ) / ( 8 * dish_depth ) + dish_depth / 2;
      translate( [ 0, 0, h_cap + r_sph - dish_depth ] )
        sphere( r = r_sph, $fn = 96 );
    }
  }

  // 1. キーキャップ外殻 + ステム接合構造
  if ( cap_color != [ ] )
    color( cap_color )
      _cap_solid();
  else
    _cap_solid();

  module _cap_solid()
  {
    difference()
    {
      union()
      {
        // 外殻 (中空スカート)
        difference()
        {
          _frustum_shell( base_w, base_d, top_w, top_d, h_cap, 1.10, 1.60 );
          translate( [ 0, 0, -0.05 ] )
            _frustum_shell
            ( base_w - wall_thickness * 2
            , base_d - wall_thickness * 2
            , top_w - wall_thickness * 1.6
            , top_d - wall_thickness * 1.6
            , cav_h + 0.05
            , 0.55
            , 0.80
            );
          _top_dish();
        }

        // スイッチ嵌合部
        if ( is_choc )
        {
          // Kailh Choc V1 二本足プラグ (ピッチ 5.70mm, 標準 1.20 x 3.00mm)
          leg_x = max( 0.55, 1.18 - stem_clearance * 2 );
          leg_y = max( 1.20, 2.96 - stem_clearance * 2 );
          leg_h = 3.20;
          for ( sx = [ -1, +1 ] )
            translate( [ sx * 2.85, 0, cav_h - leg_h ] )
              chamfered_cube
              ( [ leg_x, leg_y, leg_h + 0.35 ]
              , bottom_chamfering_parameters = [ 45, min( 0.22, leg_x * 0.25 ), "C" ]
              , center = [ true, true, false ]
              );
        }
        else
        {
          // Cherry MX & Kailh BOX 両対応の薄肉円柱ボス (外径 5.50mm なので BOX 6.0mm 内壁にも干渉しない！)
          stem_len = min( cav_h + 0.2, 4.40 );
          cross_x_len = 4.10 + stem_clearance * 2;
          cross_x_thk = max( 0.60, 1.17 + stem_clearance * 2 );
          cross_y_thk = max( 0.60, 1.31 + stem_clearance * 2 );
          cross_y_len = 4.10 + stem_clearance * 2;
          cross_depth = min( stem_len - 0.2, 3.80 );

          translate( [ 0, 0, cav_h - stem_len ] )
            difference()
            {
              cylinder( d = 5.50, h = stem_len + 0.25, $fn = 48 );
              // 十字メス穴
              translate( [ 0, 0, -0.05 ] )
              {
                linear_extrude( cross_depth + 0.05 )
                {
                  square( [ cross_x_len, cross_x_thk ], center = true );
                  square( [ cross_y_thk, cross_y_len ], center = true );
                }
                // 入り口の誘い面取り
                hull()
                {
                  linear_extrude( 0.02 )
                  {
                    square( [ cross_x_len + 0.35, cross_x_thk + 0.35 ], center = true );
                    square( [ cross_y_thk + 0.35, cross_y_len + 0.35 ], center = true );
                  }
                  translate( [ 0, 0, 0.30 ] )
                    linear_extrude( 0.02 )
                    {
                      square( [ cross_x_len, cross_x_thk ], center = true );
                      square( [ cross_y_thk, cross_y_len ], center = true );
                    }
                }
              }
            }
        }
      }

      // 天面レジェンド彫り込み
      if ( len( legend ) > 0 && legend_depth > 0 )
        translate( [ 0, 0, top_z - legend_depth ] )
          linear_extrude( legend_depth + 1.5 )
            text( legend, size = legend_size, font = text_font, halign = "center", valign = "center" );
    }
  }

  // 2. ホーミング突起 (F / J キー用、別色マルチカラー .3mf でも映えるよう分離出力)
  if ( homing == "bar" )
  {
    if ( legend_color != [ ] )
      color( legend_color )
        translate( [ 0, -top_d * 0.28, top_z - 0.15 ] )
          rounded_cube( [ min( 4.2, top_w * 0.36 ), 0.65, 0.50 ], radius = 0.22, center = [ true, true, false ] );
    else
      translate( [ 0, -top_d * 0.28, top_z - 0.15 ] )
        rounded_cube( [ min( 4.2, top_w * 0.36 ), 0.65, 0.50 ], radius = 0.22, center = [ true, true, false ] );
  }
  else if ( homing == "dot" )
  {
    if ( legend_color != [ ] )
      color( legend_color )
        translate( [ 0, 0, top_z - 0.05 ] )
          sphere( r = 0.45, $fn = 24 );
    else
      translate( [ 0, 0, top_z - 0.05 ] )
        sphere( r = 0.45, $fn = 24 );
  }
}
