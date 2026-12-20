// 自作キーボード 3Dプリント造形サンプル (キーキャップ・EC11ノブ・熱圧入インサート・皿ボルト・The MX of the Ring)
include <../../usagi.scad>

$fs = 0.12;
$fa = 4;

// 1. Cherry MX / Kailh BOX 対応 1U シリンドリカル・ホーミングキーキャップ
translate( [ -24, 12, 0 ] )
  keycap( mount = "MX", u_width = 1.0, profile = "cylindrical", legend = "U", homing = "bar", stem_clearance = 0.04 );

// 2. Kailh Choc V1 ロープロファイル 1.5U キーキャップ
translate( [ 0, 12, 0 ] )
  keycap
  ( mount = "Choc"
  , u_width = 1.5
  , profile = "spherical"
  , legend = "FN"
  , legend_size = 3.6
  , cap_color = [ 0.20, 0.24, 0.32 ]
  , homing = "dot"
  );

// 3. EC11 ロータリーエンコーダー用フルートノブ
translate( [ 25, 12, 0 ] )
  rotary_encoder_knob( outer_diameter = 18.5, height = 14.5, shaft_type = "D", top_indicator = "line" );

// 4. 内周＆外周刻印付き The MX of the Ring
translate( [ -24, -14, 10 ] )
  color( [ 0.90, 0.78, 0.38 ] )
    the_MX_of_the_ring
    ( inner_circumference = 51.3
    , width = 5.0
    , stage_rotation = 45
    , inner_text = "USAGI"
    , outer_text = "MX RING"
    );

// 5. キーボードケース用 M3 熱圧入インサートボス & JIS B 1194 M3x8 六角穴付き皿ボルト
translate( [ 0, -14, 0 ] )
  color( [ 0.24, 0.72, 0.78 ] )
    heat_set_insert_boss( diameter = 3, height = 6.5, xy_clearance = 0.05 );

translate( [ 14, -14, 0 ] )
  color( [ 0.78, 0.82, 0.88 ] )
    screw( diameter = 3, length = 8, type = 101, resolution = 0.08 );

// 6. 防塵ウォール付き Kailh BOX White ステム
translate( [ 26, -14, 9.2 ] )
  key_switch_stem( make_switch_parameters( "Kailh BOX White" ) );
