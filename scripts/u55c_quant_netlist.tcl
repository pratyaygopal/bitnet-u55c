# Check ROM initialization across the older EWS synthesis/newer local simulator.
set root [file normalize [file join [file dirname [info script]] ..]]
set out [file join $root build u55c_quant_netlist]
file mkdir $out
set work [file join $out work]
file mkdir $work
foreach name {quant_coeff_main.mem quant_coeff_floor.mem} {
    file copy -force [file join $root rtl $name] [file join $work $name]
}
cd $work
create_project -in_memory -part xcu55c-fsvh2892-2L-e
set_param general.maxThreads 2
read_verilog -sv [file join $root rtl bitnet_float_pkg.sv]
read_verilog -sv [file join $root rtl bf16_quant_element.sv]
synth_design -top bf16_quant_element -mode out_of_context -part xcu55c-fsvh2892-2L-e
write_verilog -force -mode funcsim [file join $out quant_funcsim.v]
report_utilization -file [file join $out utilization.rpt]
puts "U55C_QUANT_NETLIST_READY"
