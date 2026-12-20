# usagi.scad

**[日本語](README.md)** | **[English](README.en.md)**

[![CI](https://github.com/usagi/usagi.scad/actions/workflows/ci.yml/badge.svg)](https://github.com/usagi/usagi.scad/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/usagi/usagi.scad)](https://github.com/usagi/usagi.scad/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

わたしが欲しい気がした JIS/ISO 規格に形だけでも互換性の高いボルト類やナットの造形が可能な OpenSCAD のライブラリーです。  
…でしたが、自作キーボード部品（キースイッチ・ステム15種、キーキャップ、EC11ノブ、熱圧入インサートボス、刻印リング）や機械要素・3Dプリンター膨張収縮補正ゲージも含めた総合パラメトリック造形ライブラリーに進化しました。

<table>
<tr>
<td width="50%"><img alt="Keyboard & Customizer Parts" src="docs/images/showcase_keyboard_products.webp"/></td>
<td width="50%"><img alt="15 Built-in Switch Stem Presets" src="docs/images/showcase_switches_stems.webp"/></td>
</tr>
<tr>
<td width="50%"><img alt="JIS Fasteners & Accuracy Gauges" src="docs/images/showcase_fasteners_testers.webp"/></td>
<td width="50%"><img alt="Chamfered Geometry & Mechanical Parts" src="docs/images/showcase_geometry_bearings.webp"/></td>
</tr>
</table>

> [!TIP]
> **すぐにスライサーへ投げ込める `.3mf` パックを Releases で配布しています**  
> リポジトリー本体を軽量（Git LFS 不使用・純 `.scad` ソース構成）に保つため、造形済みの **マルチカラー＆単位・ライセンスメタデータ入り `.3mf` パック（全17モデル収録）** は **[GitHub Releases](https://github.com/usagi/usagi.scad/releases)** に `.zip` で添付しています。Bambu Studio / OrcaSlicer / PrusaSlicer / Cura 等にそのままドラッグ＆ドロップして造形できます。  
> KiCad 側の基板・3Dモデルライブラリー **[usagi.kicad](https://github.com/usagi/usagi.kicad)** と対になるメカ・外装設計キットとしても活用できます。

---

## Highlights in 2.0

1. **OpenSCAD Customizer オールインワン窓口 [`usagi_studio.scad`](usagi_studio.scad)**
   - コードを1行も書かずに、OpenSCAD GUI 右側の **Customizer** パネルからパーツ種別・スイッチ軸・U幅・刻印・クリアランス補正値を選んでその場でプレビュー＆ `.3mf` エクスポートできます。
2. **FDM 膨張・光造形（SLA/MSLA）収縮や露光太りに正面対応した寸法補正設計**
   - 3Dプリンターやフィラメント／レジンの個性でどうしても生じる「ちょっと太る・縮む」を吸収するため、主要嵌合モジュールすべてに **`xy_offset` / `stem_clearance` / `xy_clearance` / `hole_clearance`**（`mm` 単位の片側オフセット）を標準搭載しました。
   - 付属の **[`test/keycap_stem_tester.scad`](test/keycap_stem_tester.scad)**（MX & Choc 4段階クリアランスゲージ）および **[`test/3d-printer.scad`](test/3d-printer.scad)**（JISネジ・ナット精度ゲージ）を1回出力するだけで、手元のプリンターに最適な補正値がすぐ求まります。
3. **キースイッチ・ステム内蔵プリセット 15種（Cherry MX / Invyr / Kailh Pro・Speed・BOX / Choc V1）**
   - `Cherry MX Blue` や `Kailh Speed Gold` の **2パーツ分離クリックジャケット構造** や、`Kailh BOX Red / White` の **角型防塵ウォール（`stem_box_wall`）** までパラメトリックに再現しています。
4. **OpenSCAD `2021.01` 安定版 & 最新 `Manifold` バックエンド（`--hardwarnings`）両対応**
   - 高速な `--backend=Manifold` + `--enable=lazy-union` 環境で全サンプル・全テスターが **警告ゼロ（`--hardwarnings`）** でビルド検証済みです。

---

## Quick Start

### A. GUI（OpenSCAD Customizer）でポチポチ作る

1. OpenSCAD で [`usagi_studio.scad`](usagi_studio.scad) を開きます（`Manifold` バックエンド有効化を推奨）。
2. 画面右側の **Customizer** で `PART`（`keycap` / `knob` / `ring` / `stem` / `bolt` / `nut` / `insert_boss` / `stem_tester` / `printer_tester`）と寸法・補正値を選びます。
3. `F6`（Render）→ **Export as 3MF** で出力します。

### B. 自分の `.scad` からライブラリーとして `include` する

```scad
include <usagi.scad>

$fa = 4;
$fs = $preview ? 0.25 : 0.06;

// 1. Cherry MX / Kailh BOX 互換 1U シリンドリカル・ホーミングキーキャップ (+0.04mm 嵌合クリアランス)
keycap( mount = "MX", u_width = 1.0, profile = "cylindrical", legend = "U", homing = "bar", stem_clearance = 0.04 );

// 2. Kailh Speed Gold (黄土クリッキー・2パーツ分離ジャケット) ステム
translate( [ 22, 0, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Speed Gold" ), xy_offset = -0.02 );

// 3. EC11 ロータリーエンコーダー用フルートノブ (D軸 +0.08mm クリアランス)
translate( [ 44, 0, 0 ] )
  rotary_encoder_knob( outer_diameter = 18.5, height = 14.5, shaft_type = "D", shaft_clearance = 0.08 );

// 4. キーボードケース用 M3 熱圧入インサートボス & JIS B 1194 M3x8 六角穴付き皿ボルト
translate( [ 0, -22, 0 ] )
  heat_set_insert_boss( diameter = 3, height = 6.5, xy_clearance = 0.05 );

translate( [ 14, -22, 0 ] )
  screw( diameter = 3, length = 8, type = 101, resolution = 0.08 );
```

### C. CLI でマルチカラー＆メタデータ付き `.3mf` を高速出力する

```bash
openscad \
  --backend=Manifold \
  --enable=lazy-union \
  --hardwarnings \
  -O export-3mf/material-type=color \
  -O export-3mf/color-mode=model \
  -O export-3mf/unit=millimeter \
  -D 'PART="stem"' -D 'STEM_PRESET="Kailh BOX White"' \
  -o Kailh_BOX_White.3mf \
  usagi_studio.scad
```

---

## Module Catalog

### `product/` — パラメトリック製品ライブラリー

- [`product/keycap.scad`](product/keycap.scad) — **MX / Kailh BOX & Kailh Choc V1 対応キーキャップ**
  - `1U`〜`2.25U`、ディッシュ形状（`cylindrical` / `spherical` / `flat`）、ホーミング（`bar` / `dot` / `none`）、トップ刻印（`legend`）、`stem_clearance` 補正対応
- [`product/rotary_encoder_knob.scad`](product/rotary_encoder_knob.scad) — **`EC11` ロータリーエンコーダー用フルートノブ**
  - D軸（`D`）／スリット付き丸軸（`slotted`）切替、固定ナット隠しスカート、天面インジケーター（`line` / `dimple` / `none`）、`shaft_clearance` 補正対応
- [`product/the_MX_of_the_ring.scad`](product/the_MX_of_the_ring.scad) — **"The MX of the Ring"**
  - Cherry MX または Kailh Choc ステムマウントを備えた指輪。号数相当の内周長（`inner_circumference`）または内径指定に加え、**内周刻印（`inner_text`）・外周刻印（`outer_text`）** と `stem_xy_offset` に対応

### `part/` — 機械要素・スイッチ部品ライブラリー

- [`part/screw.scad`](part/screw.scad) — **JIS/ISO 規格メートルねじ・ナット・ワッシャー・スペーサー**（次節参照、`xy_offset` / `hole_clearance` 対応）
- [`part/heat_set_insert.scad`](part/heat_set_insert.scad) — **熱圧入（ヒートセット）真鍮インサートナット用の2段ガイド下穴 & スタンドオフボス**
  - `heat_set_insert_hole()` / `heat_set_insert_boss()`（`M2` / `M2.5` / `M3` / `M4` / `M5` プリセット内蔵、`xy_clearance` 対応）
- [`part/bearing.scad`](part/bearing.scad) — ラジアル玉軸受（オープン／シールド付き観賞・レイアウト確認モデル）
- [`part/pipe.scad`](part/pipe.scad) — 内外径・上下独立 C/R 面取り対応パイプ
- [`part/shaft.scad`](part/shaft.scad) — 上下独立 C/R 面取り対応シャフト
- [`part/shaft_support_block.scad`](part/shaft_support_block.scad) — T型シャフトサポートブロック（`shaft_support_block_T`）
- [`part/switch/key_switch/stem.scad`](part/switch/key_switch/stem.scad) — **キースイッチ・ステム造形エンジン（内蔵プリセット15種 + カスタム応答プロファイル）**

| 系統 | 内蔵プリセット名 (`make_switch_parameters("<name>")`) | 特徴 |
| :--- | :--- | :--- |
| **Cherry MX / カスタム** | `Cherry MX Red` / `Cherry MX Brown` / `Cherry MX Blue` / `Cherry MX Speed Silver` / `Invyr UHMWPE Linear` | `Cherry MX Blue` は本体＋クリックジャケットの2パーツ分離造形に対応 |
| **Kailh MX / Pro / Speed** | `Kailh Pro Burgundy`（茶リニア） / `Kailh Speed Bronze`（薄茶クリッキー） / `Kailh Speed Gold`（黄土クリッキー） / `Kailh Speed Copper`（銅タクタイル） / `Kailh Brown` | ショートストローク用ロングポール、`Kailh Speed Gold` 分離ジャケット対応 |
| **Kailh BOX 防塵系** | `Kailh BOX Red` / `Kailh BOX White` | クロス周囲を囲む角型防塵ウォール（`stem_box_wall`）対応 |
| **Kailh Choc V1** | `Kailh Choc Red` / `Kailh Choc Brown` / `Kailh Choc White` | ロープロファイル2穴キーキャップコネクター＆前後レール造形 |

### `geometry/` — 形状プリミティブライブラリー

- [`geometry/arc.scad`](geometry/arc.scad) / [`geometry/generate_arc_vertices.scad`](geometry/generate_arc_vertices.scad) — 2D円弧および円弧頂点リスト生成
- [`geometry/chamfered_square.scad`](geometry/chamfered_square.scad) — 4角それぞれ独立した C面取り／R面取りに対応した2D長方形
- [`geometry/chamfered_cube.scad`](geometry/chamfered_cube.scad) — 12辺それぞれ独立した C面取り／R面取りに対応した3D直方体
- [`geometry/chamfered_hole.scad`](geometry/chamfered_hole.scad) — 開口部面取り付きの角穴・丸穴（`difference()` 用カッター形状）
- [`geometry/rounded_cube.scad`](geometry/rounded_cube.scad) — 全角R丸め直方体（`center` の3軸独立指定対応）

### `utility/` — 汎用ユーティリティーライブラリー

- `utility/vector/` — `concat_without_duplication`, `max_element_of`, `min_element_of`, `mirror`, `multiply_vector`, `pop_vector`, `pop_vector_block`, `reverse`, `shift_vector`, `slice_vector`, `translate_vector`
- `utility/number/` — `clamp`, `count_integer_part_digits`, `round_number_to_significant_figures`, `split_number_to_integer_and_fraction`
- `utility/text/` — `number_to_string_with_digit`, `substring_{left,length,range,right}`
- `utility/color/` — [`HSL.scad`](utility/color/HSL.scad)（`to_RGB_from_HSL` / `to_HSL_from_RGB`）
- `utility/angle/` — `angle_step`, `distance_of_angle_range`, `make_angle_range`, `normalize_angle`

---

### JIS 規格ねじライブラリー部 (`part/screw.scad`)

1. **JIS/ISO 規格ベースの「メートルねじ」ボルト類（`M1`〜`M20`）**
   - `type = 0` : **JIS B 1177** 六角穴付き止めねじ（イモネジ）
   - `type = 1` : ローレット付き手回しねじ
   - `type = 100` : **JIS B 1176** 六角穴付きボルト（キャップボルト）
   - `type = 101` : **JIS B 1194** 六角穴付き皿ボルト（キーボードプレートや薄型筐体のフラット締結に便利）
   - `type = 200` : **JIS B 1180** 六角ボルト（2014本体規格 / 2014附属書JA）
2. **JIS/ISO 規格ベースの「メートルねじ」ナット（`nut()`）**
   - **JIS B 1181:2014** 本体規格（スタイル1 / スタイル2 / C / 低、両面・片面・面取りなし、ワッシャーフェイス有無）
   - **JIS B 1181:2004** 附属書規格（六角 1〜4種 / 小型六角 1〜4種）
3. **JIS/ISO 規格ベースの「平座金・角座金」ワッシャー（`washer()`）**
   - **JIS B 1256:2008** 本体規格（小形 / 並形A・C / 並形面取り / 大形A・C / 特大形）および附属書角座金（小形角 / 大形角）
4. **JIS/ISO 螺子対応スペーサー（`spacer()`）**
   - 上下それぞれ雄ねじ／雌ねじ／ねじなし／クリアランス貫通穴を選択可能。丸胴・六角胴・四角胴・任意多角形胴に対応
5. **親切な規格外パラメーター診断**
   - 規格外の呼び径やピッチを与えると、`ECHO` で丁寧に理由と近傍の規格値候補を案内します

---

### 3Dプリンター精度・嵌合テスター (`test/`)

- **[`test/keycap_stem_tester.scad`](test/keycap_stem_tester.scad)**
  - `[-0.04, 0.00, +0.04, +0.08] mm` の4段階クリアランスを1枚のテストバー＆テストソケットに並べた **MX / Kailh Choc V1 嵌合キャリブレーションゲージ** です。手持ちのスイッチとキーキャップが気持ちよく挿抜できる段を見つけたら、その数値をそのまま `stem_clearance` や `xy_offset` に指定できます。
- **[`test/3d-printer.scad`](test/3d-printer.scad)**
  - 市販の金属製 JIS M2 / M3 ボルト・ナットと噛み合わせてプリンターの XY 膨張・ねじ山再現精度を確かめられる総合精度テスターです。

---

## Motivation

1. 作ってみたかった（OpenSCAD も JIS/ISO 規格も初心者だった頃の修行も兼ねて）
2. JIS 規格に形だけでもそれなりに準拠したボルトやナットや自作キーボード部品を気持ちよく造形できる OpenSCAD の OSS ライブラリーが欲しかった

## Contribution

Issue / PR 歓迎です。fork しっぱなしもご自由にどうぞ。

- 誤りを発見した場合
  - Issues へご報告いただくか PR をいただければ幸いです（意図や正誤を確認するための規格表や実測値などの参照情報を添えていただけると助かります。日本語または English 対応）。
- 新機能や改良を思いついた場合
  - fork して実装してみてうまくいったら PR をいただけると嬉しいです。merge に至った場合は原作者の判断により Authors または Contributors へ表記追加いたします。

## License

[MIT](LICENSE)

## Author

- Name: Usagi Ito
- Website: USAGI.NETWORK <https://usagi.network>

## Special Thanks

`usagi.scad` は下記のライブラリーおよび解説から基礎的な螺子・歯車造形の着想を得て作り始めました。ありがとうございます。

- `Poor_mans_openscad_screw_library` — <https://www.thingiverse.com/thing:8796> (Public Domain)
- `OpenScad (урок №6 GEAR (ШЕСТЕРНЯ №2))` — <https://www.youtube.com/watch?v=AOqM_Bkg9fY>

## References

1. **ネジ・締結部品**
   1. URK 宇都宮螺子株式会社 よく分かる規格ねじ <https://www.urk.co.jp/contents/contents.html>
   2. KONOE 株式会社コノエ ねじの資料 <http://www.konoe.co.jp/reference/menu01.html>
   3. kikakurui.com JIS B 0205-4:2001 (ISO 724:1993) <https://kikakurui.com/b0/B0205-4-2001-01.html>
   4. NBK ISO General Purpose Metric Screw Threads <https://www.nbk1560.com/~/media/PDF/en/technical/012_ISO%20General%20Purpose%20Metric%20Screw%20Threads.ashx>
   5. 池田金属工業株式会社 一般規格品一覧 <http://www.ikekin.co.jp/contents/catalog/standard/index.html>
   6. kikakurui.com JIS B 1181:2014 <https://kikakurui.com/b1/B1181-2014-01.html>
   7. kikakurui.com JIS B 1194:2006 六角穴付き皿ボルト <https://kikakurui.com/b1/B1194-2006-01.html>
   8. 日本ねじ商工連盟 六角ボルト・ナット 附属書品から本体規格品への切り替えガイド <http://www.fij.or.jp/jis-guide/>
   9. KEYCHATTER Unpacking The Kailh Box Switch Debacle <https://www.keychatter.com/2018/08/16/unpacking-the-kailh-box-switch-debacle/>
2. **面取り・OpenSCAD・3MF**
   1. Mitsuri 【面取り加工】代表的なC面取りなどの方法や種類 <https://mitsu-ri.net/articles/chamfer-corner-cut>
   2. 3MF Consortium Specification <https://3mf.io/specification/>
   3. JISC 日本産業標準調査会 JIS検索 <https://www.jisc.go.jp/app/jis/general/GnrJISSearch.html>
      - `JIS B 1176` 六角穴付きボルト / `JIS B 1177` 六角穴付き止めねじ / `JIS B 1180` 六角ボルト / `JIS B 1194` 六角穴付き皿ボルト / `JIS B 1181` 六角ナット / `JIS B 1256` 平座金 / `JIS B 4648` 六角棒スパナー / `JIS B 4630` スパナー / `JIS B 0001` 機械製図
