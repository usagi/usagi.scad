// usagi.scad 2.0.0 — Customizer Studio
// OpenSCAD GUI 右側の「Customizer (パラメーター)」パネルだけで全主要パーツを調整し、
// そのまま .3mf (推奨・マルチパーツ＆色＆mm単位付き) へエクスポートできるオールインワン入口です。

/* [Target Part] */
// 造形したいパーツを選択
PART = "keycap"; // [keycap:Keycap (MX / Choc), ring:The MX of the Ring, stem:Keyswitch Stem (15 Presets), knob:EC11 Rotary Encoder Knob, insert_boss:Heat-Set Insert Boss, bolt:JIS Bolt / Screw, nut:JIS Hex Nut, spacer:JIS Spacer, fit_tester:MX & Choc Fit Tester]

/* [3D Printer Compensation] */
// 膨張・収縮クリアランス補正 [mm] (メス穴は+で広がる / オス軸は+で太る)
PRINTER_OFFSET_MM = 0.04; // [-0.15 : 0.01 : 0.20]
// 曲面分割精度 [mm] (プレビュー時は粗め、書き出し時は 0.05〜0.10 推奨)
RESOLUTION_MM = 0.08; // [0.03 : 0.01 : 0.40]

/* [Keycap & Switch Stem] */
MOUNT_TYPE = "MX"; // [MX, Choc]
STEM_PRESET = "Kailh BOX White"; // [Cherry MX Red, Cherry MX Brown, Cherry MX Blue, Cherry MX Speed Silver, Invyr UHMWPE Linear, Kailh Brown, Kailh Pro Burgundy, Kailh Speed Copper, Kailh Speed Bronze, Kailh Speed Gold, Kailh BOX Red, Kailh BOX White, Kailh Choc Red, Kailh Choc Brown, Kailh Choc White]
KEYCAP_U_WIDTH = 1.0; // [1.0, 1.25, 1.5, 1.75, 2.0, 2.25]
KEYCAP_PROFILE = "cylindrical"; // [cylindrical, spherical, flat]
KEYCAP_LEGEND = "🐰";
KEYCAP_HOMING = "bar"; // [none, bar, dot]

/* [The MX of the Ring] */
RING_CIRCUMFERENCE_MM = 51.3; // [40.0 : 0.1 : 70.0]
RING_WIDTH_MM = 4.5; // [2.0 : 0.5 : 10.0]
RING_INNER_TEXT = "USAGI.NETWORK";
RING_OUTER_TEXT = "";

/* [EC11 Knob] */
KNOB_DIAMETER_MM = 18.5; // [12.0 : 0.5 : 36.0]
KNOB_HEIGHT_MM = 14.5; // [8.0 : 0.5 : 25.0]
KNOB_SHAFT_TYPE = "D"; // [D, slotted]
KNOB_INDICATOR = "line"; // [dimple, line, none]

/* [JIS Fasteners & Heat-Set Insert] */
METRIC_DIAMETER = 3; // [1.6, 2, 2.5, 3, 4, 5, 6, 8, 10, 12]
SCREW_LENGTH_MM = 8; // [3 : 1 : 40]
SCREW_TYPE = 100; // [100:JIS B 1176 Socket Cap, 101:JIS B 1194 Countersunk, 201:JIS B 1180:2014 Hex Bolt, 1:JIS B 1177 Set Screw Flat]
NUT_STYLE = 1; // [1:Style 1, 2:Style 2, 4:Low Profile]
BOSS_HEIGHT_MM = 6.5; // [3.0 : 0.5 : 20.0]

$fs = RESOLUTION_MM;
$fa = 4;

include <usagi.scad>
use <test/keycap_stem_tester.scad>

// NOTE: keycap_stem_tester.scad 自身のトップレベル呼び出しと重ならないよう use ではなく条件分岐で造形します
if ( PART == "keycap" )
  keycap
  ( mount = MOUNT_TYPE
  , u_width = KEYCAP_U_WIDTH
  , profile = KEYCAP_PROFILE
  , stem_clearance = PRINTER_OFFSET_MM
  , legend = KEYCAP_LEGEND
  , homing = KEYCAP_HOMING
  );
else if ( PART == "ring" )
  color( [ 0.88, 0.78, 0.42 ] )
    the_MX_of_the_ring
    ( inner_circumference = RING_CIRCUMFERENCE_MM
    , width = RING_WIDTH_MM
    , stage_rotation = 45
    , mount_type = MOUNT_TYPE
    , inner_text = RING_INNER_TEXT
    , outer_text = RING_OUTER_TEXT
    , stem_xy_offset = PRINTER_OFFSET_MM
    );
else if ( PART == "stem" )
  key_switch_stem
  ( make_switch_parameters( STEM_PRESET )
  , xy_offset = PRINTER_OFFSET_MM
  );
else if ( PART == "knob" )
  rotary_encoder_knob
  ( outer_diameter = KNOB_DIAMETER_MM
  , height = KNOB_HEIGHT_MM
  , shaft_type = KNOB_SHAFT_TYPE
  , shaft_clearance = max( 0, PRINTER_OFFSET_MM )
  , top_indicator = KNOB_INDICATOR
  );
else if ( PART == "insert_boss" )
  color( [ 0.24, 0.68, 0.76 ] )
    heat_set_insert_boss
    ( diameter = METRIC_DIAMETER
    , height = BOSS_HEIGHT_MM
    , xy_clearance = PRINTER_OFFSET_MM
    );
else if ( PART == "bolt" )
  color( [ 0.78, 0.82, 0.88 ] )
    screw
    ( diameter = METRIC_DIAMETER
    , length = SCREW_LENGTH_MM
    , type = SCREW_TYPE
    , resolution = RESOLUTION_MM
    , xy_offset = -abs( PRINTER_OFFSET_MM )
    );
else if ( PART == "nut" )
  color( [ 0.88, 0.76, 0.44 ] )
    nut
    ( diameter = METRIC_DIAMETER
    , style = NUT_STYLE
    , has_washer_face = true
    , resolution = RESOLUTION_MM
    , hole_clearance = abs( PRINTER_OFFSET_MM )
    );
else if ( PART == "spacer" )
  color( [ 0.56, 0.82, 0.62 ] )
    spacer
    ( diameter = METRIC_DIAMETER
    , body_length = SCREW_LENGTH_MM
    , top_screw_length = -2.5
    , bottom_screw_length = 2.5
    , resolution = RESOLUTION_MM
    );
else if ( PART == "fit_tester" )
  keycap_stem_tester();
