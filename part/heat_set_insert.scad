/// 3Dプリント筐体・自作キーボードケース向け 熱圧入(ヒートセット)インサート用ボス＆下穴モジュール
/// @note 一般的なメートル並目ローレット真鍮インサートナット (M2 / M2.5 / M3 / M4 / M5) で扱いやすい
///       2段テーパー導入部＋溶融樹脂逃げ段差＋ねじ先端逃げ穴を一発造形します。

/// @return [ 0:導入ガイド径, 1:圧入下穴径, 2:標準インサート長, 3:ねじ貫通逃げ径, 4:推奨ボス外径 ]
function get_heat_set_insert_parameters( diameter ) =
  diameter == 2   ? [ 3.30, 3.10, 3.0, 2.25, 6.0 ] :
  diameter == 2.5 ? [ 3.90, 3.65, 4.0, 2.75, 6.8 ] :
  diameter == 3   ? [ 4.40, 4.10, 4.0, 3.30, 7.8 ] :
  diameter == 4   ? [ 5.80, 5.45, 5.8, 4.35, 9.8 ] :
  diameter == 5   ? [ 6.90, 6.50, 7.0, 5.40, 11.5 ] :
  0
  ;

/// @brief difference() で筐体から引き算するための熱圧入インサート用段付き下穴カッター (開口面が Z = 0、-Z 方向へ掘る)
/// @param diameter       ねじ呼び径 (2 / 2.5 / 3 / 4 / 5)
/// @param insert_length  使用するインサートの長さ [mm] (0 の場合は規格標準長を自動採用)
/// @param through_depth  インサート奥のねじ先端逃げ穴の追加深さ [mm]
/// @param xy_clearance   3Dプリンターの穴縮み補正値 [mm] (+で下穴を広げる, -で狭める; FDM目安 +0.05〜+0.12)
module heat_set_insert_hole
( diameter = 3
, insert_length = 0
, through_depth = 2.5
, xy_clearance = 0.0
, $fn = 48
)
{
  ps = get_heat_set_insert_parameters( diameter );
  if ( ps == 0 )
    echo( str( "heat_set_insert_hole: 未対応の呼び径 M", diameter, " です (対応: M2 / M2.5 / M3 / M4 / M5)。" ) );
  else
  {
    d_lead = ps[ 0 ] + xy_clearance * 2;
    d_bore = ps[ 1 ] + xy_clearance * 2;
    ins_h  = insert_length > 0 ? insert_length : ps[ 2 ];
    d_thru = ps[ 3 ] + xy_clearance * 2;
    lead_h = min( 1.0, ins_h * 0.28 );

    union()
    {
      // 1. 入り口の位置決め導入ストレート＆面取り (ハンダごて熱圧入時に真っ直ぐ自立させる段差)
      translate( [ 0, 0, -lead_h ] )
        cylinder( d1 = d_bore, d2 = d_lead + 0.25, h = lead_h + 0.05 );
      // 2. ローレット食い込み圧入部 (わずかにテーパーさせて奥への樹脂流れを安定化)
      translate( [ 0, 0, -ins_h - 0.35 ] )
        cylinder( d1 = d_bore - 0.12, d2 = d_bore, h = ins_h - lead_h + 0.40 );
      // 3. ねじ先端逃げ穴
      if ( through_depth > 0 )
        translate( [ 0, 0, -ins_h - 0.35 - through_depth ] )
          cylinder( d = d_thru, h = through_depth + 0.10 );
    }
  }
}

/// @brief ケース底面 (Z = 0) から立ち上がるフィレット付き熱圧入インサート用スタンドオフ・ボス (天面 Z = height)
/// @param diameter       ねじ呼び径 (2 / 2.5 / 3 / 4 / 5)
/// @param height         ボスの全高 [mm]
/// @param insert_length  インサート長 [mm] (0 で標準長)
/// @param outer_diameter ボス外径 [mm] (0 で推奨外径を自動採用)
/// @param base_fillet    根元補強フィレット半径 [mm] (折れ防止)
/// @param xy_clearance   3Dプリンターの穴縮み補正値 [mm]
module heat_set_insert_boss
( diameter = 3
, height = 6.5
, insert_length = 0
, outer_diameter = 0
, base_fillet = 1.4
, xy_clearance = 0.0
, $fn = 48
)
{
  ps = get_heat_set_insert_parameters( diameter );
  if ( ps == 0 )
    echo( str( "heat_set_insert_boss: 未対応の呼び径 M", diameter, " です (対応: M2 / M2.5 / M3 / M4 / M5)。" ) );
  else
  {
    ins_h = insert_length > 0 ? insert_length : ps[ 2 ];
    od    = outer_diameter > 0 ? outer_diameter : ps[ 4 ];
    thru  = max( 0, height - ins_h - 1.2 );
    f_r   = min( base_fillet, height * 0.45 );

    difference()
    {
      union()
      {
        cylinder( d = od, h = height );
        // 根元フィレットスカート
        if ( f_r > 0.05 )
          rotate_extrude()
            difference()
            {
              square( [ od / 2 + f_r, f_r ] );
              translate( [ od / 2 + f_r, f_r ] )
                circle( r = f_r );
            }
      }
      translate( [ 0, 0, height ] )
        heat_set_insert_hole
        ( diameter = diameter
        , insert_length = ins_h
        , through_depth = thru
        , xy_clearance = xy_clearance
        , $fn = $fn
        );
    }
  }
}
