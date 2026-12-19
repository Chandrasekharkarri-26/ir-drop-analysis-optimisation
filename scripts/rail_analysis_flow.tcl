##Do not edit contents of this file unless necessary

set init_gnd_net VSS
set init_lef_file {gsclib045_tech.lef gsclib045_lvt_macro.lef}
set init_verilog top_module.v
set init_pwr_net VDD
init_design

globalNetConnect VSS -type pgpin -pin VSS
globalNetConnect VDD -type pgpin -pin VDD

floorPlan -coreMarginsBy die -site CoreSite -d 400 400 10 10 10 10
#

source ./power_planning_to_edit.tcl

sroute -connect { blockPin padPin padRing corePin floatingStripe } -layerChangeRange { Metal1(1) Metal11(11) } -blockPinTarget { nearestTarget } -padPinPortConnect { allPort oneGeom } -padPinTarget { nearestTarget } -corePinTarget { firstAfterRowEnd } -floatingStripeTarget { blockring padring ring stripe ringpin blockpin followpin } -allowJogging 1 -crossoverViaLayerRange { Metal1(1) Metal11(11) } -nets { VDD VSS } -allowLayerChange 1 -blockPin useLef -targetViaLayerRange { Metal1(1) Metal11(11) }

defIn dummy_cells.def

set_pg_library_mode -celltype techonly -default_area_cap 0.5 -extraction_tech_file gpdk045.tch -lef_layermap gsclib045_tech.layermap -power_pins {VDD 1.2} -ground_pins VSS

set_rail_analysis_mode -method static -power_switch_eco false -accuracy xd -power_grid_library pg_lib_techonly.cl -process_techgen_em_rules false -enable_rlrp_analysis false -vsrc_search_distance 50 -ignore_shorts false -enable_manufacturing_effects false -report_via_current_direction false

####Use this to run from command line instead of GUI
set_pg_nets -net VDD -voltage 1.2 -threshold 1.14
set_pg_nets -net VSS -voltage 0.0 -threshold 0.06
set_power_data -reset
set_power_data -format ascii -scale 1 -bias_voltage 1.2 design.power
set_power_pads -reset
set_power_pads -net VDD -format xy -file vdd_xy_to_edit.pp
set_power_pads -net VSS -format xy -file vss_xy_to_edit.pp
set_package -reset
set_package -spice {} -mapping {}
set_net_group -reset
set_advanced_rail_options -reset
analyze_rail -type net -results_directory ./ VDD
analyze_rail -type net -results_directory ./ VSS



