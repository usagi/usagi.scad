# usagi.scad

**[日本語](README.md)** | **[English](README.en.md)**

[![CI](https://github.com/usagi/usagi.scad/actions/workflows/ci.yml/badge.svg)](https://github.com/usagi/usagi.scad/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/usagi/usagi.scad)](https://github.com/usagi/usagi.scad/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

`usagi.scad` started as a parametric OpenSCAD library for modeling JIS/ISO metric screws, nuts, washers, and standoffs — and has grown into a full mechanical & custom keyboard 3D-printing library featuring **15 key-switch stem presets**, **MX/BOX/Choc keycaps**, **EC11 rotary encoder knobs**, **heat-set insert bosses**, **engraved rings**, **12-edge C/R chamfered primitives**, and **first-class FDM/SLA dimensional compensation**.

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
> **Ready-to-Slice Multi-Color `.3mf` Pack on GitHub Releases**  
> To keep the repository ultra-lightweight (pure `.scad` sources, zero `.stl`/`.3mf` blobs, zero Git LFS), pre-built **multi-color `.3mf` models with millimeter unit & license metadata (17 models)** are attached to **[GitHub Releases](https://github.com/usagi/usagi.scad/releases)** as a `.zip` archive ready for Bambu Studio, OrcaSlicer, PrusaSlicer, or Cura.  
> Pairs naturally with **[usagi.kicad](https://github.com/usagi/usagi.kicad)** for custom mechanical keyboard PCB + enclosure design.

---

## Highlights in 2.0

1. **All-in-One OpenSCAD Customizer Entry Point ([`usagi_studio.scad`](usagi_studio.scad))**
   - Select parts, switch stem presets, keycap legends/widths, screw sizes, and printer tolerances directly from the OpenSCAD GUI **Customizer** panel without writing code.
2. **First-Class FDM Swelling & SLA Resin Shrinkage Compensation**
   - Every mating feature exposes explicit radial/per-side tolerance offsets (`xy_offset`, `stem_clearance`, `xy_clearance`, `hole_clearance` in `mm`).
   - Print **[`test/keycap_stem_tester.scad`](test/keycap_stem_tester.scad)** (`[-0.04, 0.00, +0.04, +0.08] mm` MX & Choc gauge) or **[`test/3d-printer.scad`](test/3d-printer.scad)** once to dial in your exact printer & material offset.
3. **15 Built-in Key-Switch Stem Presets**
   - Includes **2-part split click-jacket** stems (`Cherry MX Blue`, `Kailh Speed Gold`), **square dustproof BOX walls** (`Kailh BOX Red`, `Kailh BOX White`), **Kailh Pro / Speed** long-pole stems (`Kailh Pro Burgundy`, `Kailh Speed Bronze`, `Kailh Speed Copper`, `Kailh Brown`), `Cherry MX Red / Brown / Speed Silver`, `Invyr UHMWPE Linear`, and low-profile `Kailh Choc V1 Red / Brown / White`.
4. **Zero-Warning Compatibility with `OpenSCAD 2021.01` & Modern `Manifold` (`--hardwarnings`)**
   - Continuously verified in CI with `--backend=Manifold --enable=lazy-union --hardwarnings`.

---

## Quick Start

```scad
include <usagi.scad>

$fa = 4;
$fs = $preview ? 0.25 : 0.06;

// 1U MX / Kailh BOX cylindrical homing keycap (+0.04 mm clearance per side)
keycap( mount = "MX", u_width = 1.0, profile = "cylindrical", legend = "U", homing = "bar", stem_clearance = 0.04 );

// Kailh Speed Gold 2-part split click-jacket stem
translate( [ 22, 0, 0 ] )
  key_switch_stem( make_switch_parameters( "Kailh Speed Gold" ), xy_offset = -0.02 );

// EC11 rotary encoder fluted knob (D-shaft +0.08 mm clearance)
translate( [ 44, 0, 0 ] )
  rotary_encoder_knob( outer_diameter = 18.5, height = 14.5, shaft_type = "D", shaft_clearance = 0.08 );

// M3 heat-set brass insert boss & JIS B 1194 M3x8 countersunk socket screw
translate( [ 0, -22, 0 ] )
  heat_set_insert_boss( diameter = 3, height = 6.5, xy_clearance = 0.05 );

translate( [ 14, -22, 0 ] )
  screw( diameter = 3, length = 8, type = 101, resolution = 0.08 );
```

---

## Module Overview

- **`product/`**
  - [`product/keycap.scad`](product/keycap.scad) — Parametric MX/BOX & Kailh Choc V1 keycaps (`1U`–`2.25U`, `cylindrical` / `spherical` / `flat`, homing bar/dot, top legend)
  - [`product/rotary_encoder_knob.scad`](product/rotary_encoder_knob.scad) — Fluted `EC11` knob (D-shaft / slotted shaft, nut-hiding skirt, line/dimple indicator)
  - [`product/the_MX_of_the_ring.scad`](product/the_MX_of_the_ring.scad) — *The MX of the Ring* with MX/Choc stem mount and cylindrical `inner_text` / `outer_text` engraving
- **`part/`**
  - [`part/screw.scad`](part/screw.scad) — Metric fasteners (`M1`–`M20`): `JIS B 1176` socket cap (`type=100`), `JIS B 1194` countersunk socket (`type=101`), `JIS B 1180` hex (`type=200`), `JIS B 1177` set screw (`type=0`), knurled thumb screw (`type=1`), `JIS B 1181` nuts, `JIS B 1256` washers, and multi-style standoffs/spacers
  - [`part/heat_set_insert.scad`](part/heat_set_insert.scad) — Two-stage tapered holes & bosses for `M2`–`M5` brass knurled heat-set inserts
  - [`part/switch/key_switch/stem.scad`](part/switch/key_switch/stem.scad) — Parametric switch stem engine + 15 presets
  - [`part/bearing.scad`](part/bearing.scad), [`part/pipe.scad`](part/pipe.scad), [`part/shaft.scad`](part/shaft.scad), [`part/shaft_support_block.scad`](part/shaft_support_block.scad)
- **`geometry/` & `utility/`**
  - [`geometry/chamfered_square.scad`](geometry/chamfered_square.scad), [`geometry/chamfered_cube.scad`](geometry/chamfered_cube.scad), [`geometry/chamfered_hole.scad`](geometry/chamfered_hole.scad), [`geometry/rounded_cube.scad`](geometry/rounded_cube.scad), [`geometry/arc.scad`](geometry/arc.scad), [`utility/color/HSL.scad`](utility/color/HSL.scad), vector/number/text/angle helpers
- **`test/`**
  - [`test/keycap_stem_tester.scad`](test/keycap_stem_tester.scad) — 4-step MX & Choc stem/socket fit calibration gauge
  - [`test/3d-printer.scad`](test/3d-printer.scad) — JIS screw/nut & dimensional accuracy tester

---

## License & Author

- **License**: [MIT](LICENSE)
- **Author**: Usagi Ito — USAGI.NETWORK (<https://usagi.network>)
