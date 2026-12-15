# Create/update the isolated generated Vivado project for interactive inspection.
set root [file normalize [file join [file dirname [info script]] ..]]
set directory [file join $root build u55c_project]
source [file join $root boards u55c sources.tcl]
if {[file exists [file join $directory bitnet_u55c.xpr]]} {
    open_project [file join $directory bitnet_u55c.xpr]
    if {[get_property PART [current_project]] ne "xcu55c-fsvh2892-2L-e"} {
        error "Existing project targets a different FPGA"
    }
} else {
    create_project bitnet_u55c $directory -part xcu55c-fsvh2892-2L-e
}
set_property target_language Verilog [current_project]
foreach name $U55C_SOURCES {
    set path [file join $root rtl $name]
    if {[llength [get_files -quiet $path]] == 0} { add_files $path }
}
set_property top bitnet_u55c [get_filesets sources_1]
set xdc [file join $root boards u55c core_ooc.xdc]
if {[llength [get_files -quiet $xdc]] == 0} { add_files -fileset constrs_1 $xdc }
set_property -name {STEPS.SYNTH_DESIGN.ARGS.MORE OPTIONS} -value {-mode out_of_context} -objects [get_runs synth_1]
set tb [file join $root tests u55c_address_map_tb.sv]
if {[llength [get_files -quiet $tb]] == 0} { add_files -fileset sim_1 $tb }
set_property top u55c_address_map_tb [get_filesets sim_1]
set_property xsim.simulate.runtime all [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
puts "U55C_PROJECT_READY: $directory/bitnet_u55c.xpr"
