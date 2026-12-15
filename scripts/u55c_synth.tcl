# Complete inference core synthesis. This is an OOC checkpoint, not a bitstream.
set root [file normalize [file join [file dirname [info script]] ..]]
set out [file join $root build u55c_synth]
file mkdir $out
file delete -force [file join $out result.json]
set work [file join $out work]
file mkdir $work
# In-memory runs may clean up readmemh files in their working directory.
# Never let Vivado use the tracked rtl directory as its scratch directory.
cd $work
set_param general.maxThreads 4
source [file join $root boards u55c sources.tcl]
create_project -in_memory -part xcu55c-fsvh2892-2L-e
set_property target_language Verilog [current_project]
foreach name $U55C_SOURCES {
    set path [file join $root rtl $name]
    if {[file extension $path] eq ".mem"} {
        file copy -force $path [file join $work $name]
        add_files [file join $work $name]
    } else { read_verilog -sv $path }
}
read_xdc [file join $root boards u55c core_ooc.xdc]
# readmemh resolves only the private working copies prepared above.
synth_design -top bitnet_u55c -part xcu55c-fsvh2892-2L-e -mode out_of_context -flatten_hierarchy rebuilt
if {[llength [get_cells -hierarchical -filter {IS_BLACKBOX == 1}]] != 0} {
    error "Unresolved black boxes in U55C inference core"
}
write_checkpoint -force [file join $out bitnet_u55c.dcp]
report_utilization -file [file join $out utilization.rpt]
report_utilization -hierarchical -file [file join $out utilization_hierarchical.rpt]
report_timing_summary -file [file join $out timing_synth.rpt]
report_drc -file [file join $out drc_synth.rpt]
set fp [open [file join $out result.json] w]
puts $fp "{\"passed\":true,\"part\":\"xcu55c-fsvh2892-2L-e\",\"top\":\"bitnet_u55c\",\"clock_hz\":200000000,\"scope\":\"out-of-context synthesis; not implementation or timing closure\"}"
close $fp
puts "U55C_SYNTH_PASS"
