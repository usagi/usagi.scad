include <../part/switch/key_switch/stem.scad>
include <../part/switch/key_switch/reference_switch_parameters/Cherry_MX.scad>
include <../part/switch/key_switch/reference_switch_parameters/Kailh_Choc.scad>
include <../part/pipe.scad>
include <../part/shaft.scad>
include <../geometry/chamfered_cube.scad>
include <../geometry/chamfered_hole.scad>

/// ジ・エムエックス・オブ・ザ・リングは世界に一つだけのアナタ専用のキーキャップを装着して初めて完成します。
/// 何時の日か、かっこいいジ・エムエックス・オブ・ザ・リングを完成させ素晴らしい名前を指輪に付けてあげて下さい。
/// @param inner_circumference   指輪の内周 [mm] ( inner_diameter 引数を使用する場合は無視されます; 9号=49.2, 11号=51.3, 13号=53.4 等 )
/// @param thickness             指輪の厚さ [mm]
/// @param width                 指輪の幅 [mm]
/// @param stage_depth           クロス台座を指輪外周から押し出す(+) / 掘り下げる(-) 深さ [mm]
/// @param stage_type            台座タイプ: "chamfered_cube" | "shaft" | [ ] (なし)
/// @param stage_size            台座寸法 ( chamfered_cube: [ X, Y ], shaft: 直径 )
/// @param stage_rotation        台座の Z 軸回転角 [deg] ( 45 deg で厨二度向上 )
/// @param stage_chamfering_parameters 台座の面取り設定 [ angle, length, "C"|"R" ]
/// @param ring_chamfering_parameters  指輪の面取り設定 [ angle, length, "C"|"R" ]
/// @param inner_diameter        指輪の内直径 [mm] ( 指定時は inner_circumference より優先 )
/// @param inner_text            指輪の内周面に彫り込む刻印文字列 ( 例: "USAGI.NETWORK" )
/// @param outer_text            指輪の外周面(下側)に彫り込む刻印文字列
/// @param text_depth            刻印の彫り込み深さ [mm]
/// @param text_font             刻印フォント
/// @param mount_type            キーキャップ接合方式: "MX" (Cherry MX十字) | "Choc" (Kailh Choc V1 二本足ソケット)
/// @param stem_xy_offset        3Dプリンター膨張・収縮補正オフセット [mm] (+で太らせる, -で細らせる)
/// @param key_switch_data       カスタムキースイッチパラメーター (省略時は Cherry MX 標準)
module the_MX_of_the_ring
( inner_circumference = 48.2
, thickness = 1.2
, width = 4.5
, stage_depth = -0.5
, stage_type = "chamfered_cube"
, stage_size = [ ]
, stage_rotation = 0
, stage_chamfering_parameters = [ 0, 0.1, "R" ]
, ring_chamfering_parameters = [ 45, 0.2, "C" ]
, inner_diameter = [ ]
, inner_text = ""
, outer_text = ""
, text_depth = 0.35
, text_font = "Yu Gothic,Noto Sans CJK JP,Liberation Sans"
, mount_type = "MX"
, stem_xy_offset = 0
, key_switch_data = [ ]
)
{
  let
  ( id = inner_diameter != [ ] ? inner_diameter : inner_circumference / PI
  , od = id + thickness * 2
  , ir = id / 2
  , or_ = od / 2
  , ring_cz = -or_ - stage_depth
  , ks_data = key_switch_data != [ ] ? key_switch_data : reference_switch_parameters_Cherry_MX
  , data_indices = search( [ "stem_cross_x_bar", "stem_cross_y_bar" ], ks_data )
  , cross_x = ks_data[ data_indices[ 0 ] ][ 1 ]
  , cross_y = ks_data[ data_indices[ 1 ] ][ 1 ]
  , default_xy = mount_type == "Choc" ? [ 8.6, 5.2 ] : [ cross_x[ 0 ], cross_y[ 1 ] ]
  )
  {
    difference()
    {
      union()
      {
        // 指輪リング本体
        difference()
        {
          translate( [ 0, 0, ring_cz ] )
            rotate( [ 90, 0, 0 ] )
              pipe( id, od, width, chamfering_parameters = ring_chamfering_parameters, center = true );
          if ( stage_depth < 0 )
            translate( [ -or_, -or_, 0 ] )
              cube( [ od, od, od ] );
        }

        // 台座
        if ( stage_type == "chamfered_cube" )
          let( st_sz = stage_size != [ ] ? stage_size : default_xy )
            rotate( [ 0, 0, stage_rotation ] )
              translate( [ -st_sz[ 0 ] / 2, -st_sz[ 1 ] / 2, -stage_depth - thickness ] )
                chamfered_cube( [ st_sz[ 0 ], st_sz[ 1 ], stage_depth + thickness ], chamfering_parameters = stage_chamfering_parameters );
        else if ( stage_type == "shaft" )
          let( st_d = stage_size != [ ] ? ( is_list( stage_size ) ? stage_size[ 0 ] : stage_size ) : default_xy[ 0 ] )
            translate( [ 0, 0, -stage_depth - thickness ] )
              shaft( st_d, stage_depth + thickness, chamfering_parameters = stage_chamfering_parameters );

        // キーキャップ接合部 (MX 十字ステム または Choc V1 ソケット台座)
        if ( mount_type == "Choc" )
        {
          choc_h = 2.6;
          difference()
          {
            translate( [ -4.3, -2.5, 0 ] )
              chamfered_cube( [ 8.6, 5.0, choc_h ], chamfering_parameters = [ 45, 0.25, "C" ] );
            for ( sx = [ -1, +1 ] )
              translate( [ sx * 2.85, 0, choc_h + 0.02 ] )
                chamfered_hole
                ( [ max( 0.4, 1.24 - stem_xy_offset * 2 ), max( 0.8, 3.04 - stem_xy_offset * 2 ), choc_h + 0.4 ]
                , apertural_angle = 110
                , apertural_length = 0.18
                , center = true
                );
          }
        }
        else
        {
          key_switch_stem
          ( ks_data
          , enable_cap_connector = true
          , enable_stage = false
          , enable_rails = false
          , enable_skirt = false
          , enable_shaft = false
          , xy_offset = stem_xy_offset
          );
        }
      }

      // 指輪の内周刻印 (下側内面を中心に1文字ずつ円筒配置)
      if ( len( inner_text ) > 0 && text_depth > 0 )
      {
        ch_size = min( width * 0.52, 2.0 );
        step_deg = min( 18, ( ch_size * 0.92 / max( 3.0, ir ) ) * ( 180 / PI ) );
        n_ch = len( inner_text );
        translate( [ 0, 0, ring_cz ] )
          for ( i = [ 0 : n_ch - 1 ] )
          {
            ang = ( i - ( n_ch - 1 ) / 2 ) * step_deg;
            rotate( [ 0, 180 + ang, 0 ] )
              translate( [ 0, 0, ir - 0.08 ] )
                linear_extrude( height = text_depth + 0.12 )
                  text( inner_text[ i ], size = ch_size, font = text_font, halign = "center", valign = "center" );
          }
      }

      // 指輪の外周刻印 (リング下側外面を中心に1文字ずつ円筒配置)
      if ( len( outer_text ) > 0 && text_depth > 0 )
      {
        ch_size = min( width * 0.55, 2.2 );
        step_deg = min( 18, ( ch_size * 0.90 / max( 4.0, or_ ) ) * ( 180 / PI ) );
        n_ch = len( outer_text );
        translate( [ 0, 0, ring_cz ] )
          for ( i = [ 0 : n_ch - 1 ] )
          {
            ang = ( i - ( n_ch - 1 ) / 2 ) * step_deg;
            rotate( [ 0, 180 - ang, 0 ] )
              translate( [ 0, 0, or_ - text_depth ] )
                linear_extrude( height = text_depth + 0.25 )
                  text( outer_text[ i ], size = ch_size, font = text_font, halign = "center", valign = "center" );
          }
      }
    }
  }
}
