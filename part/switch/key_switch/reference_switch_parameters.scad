// Cherry MX 互換
include <reference_switch_parameters/Cherry_MX_Red.scad>
include <reference_switch_parameters/Cherry_MX_Brown.scad>
include <reference_switch_parameters/Cherry_MX_Blue.scad>
include <reference_switch_parameters/Cherry_MX_Speed_Silver.scad>
include <reference_switch_parameters/Invyr_UHMWPE_Linear.scad>
// Kailh MX / Pro / Speed / BOX 互換 (#2)
include <reference_switch_parameters/Kailh_Brown.scad>
include <reference_switch_parameters/Kailh_Pro_Burgundy.scad>
include <reference_switch_parameters/Kailh_Speed_Copper.scad>
include <reference_switch_parameters/Kailh_Speed_Bronze.scad>
include <reference_switch_parameters/Kailh_Speed_Gold.scad>
include <reference_switch_parameters/Kailh_BOX.scad>
// Kailh Choc V1 互換
include <reference_switch_parameters/Kailh_Choc_Red.scad>
include <reference_switch_parameters/Kailh_Choc_Brown.scad>
include <reference_switch_parameters/Kailh_Choc_White.scad>

reference_switch_parameters =
  concat
  ( reference_switch_parameters_Cherry_MX_Red
  , reference_switch_parameters_Cherry_MX_Brown
  , reference_switch_parameters_Cherry_MX_Blue
  , reference_switch_parameters_Cherry_MX_Speed_Silver
  , reference_switch_parameters_Invyr_UHMWPE_Linear
  , reference_switch_parameters_Kailh_Brown
  , reference_switch_parameters_Kailh_Pro_Burgundy
  , reference_switch_parameters_Kailh_Speed_Copper
  , reference_switch_parameters_Kailh_Speed_Bronze
  , reference_switch_parameters_Kailh_Speed_Gold
  , reference_switch_parameters_Kailh_BOX_Red
  , reference_switch_parameters_Kailh_BOX_White
  , reference_switch_parameters_Kailh_Choc_Red
  , reference_switch_parameters_Kailh_Choc_Brown
  , reference_switch_parameters_Kailh_Choc_White
  );
