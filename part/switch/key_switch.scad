/// Cherry MX convertible switch

include <../shaft.scad>
include <../../geometry/chamfered_cube.scad>
include <../../utility/color/HSL.scad>

include <key_switch/make_switch_parameters.scad>
include <key_switch/reference_switch_parameters.scad>
include <key_switch/stem.scad>
include <key_switch/housing_bottom.scad>
include <key_switch/housing_top.scad>
include <key_switch/spring.scad>

module key_switch
( data = [ ]
, no_spring = true
)
{
  echo( "key_switch: ハウジング・スプリングは試作スタブです。造形には key_switch_stem( data ) を使用してください。" );
  
  let( data = data == [ ] ? reference_switch_parameters_Cherry_MX : data )
  {
    key_switch_stem( data );
    if ( ! no_spring )
      key_switch_spring( data );
    key_switch_housing_bottom( data );
    key_switch_housing_top( data );
  }
}
