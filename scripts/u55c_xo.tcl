# Called from the private build directory containing the generated wrapper.
set root [file normalize [file join [file dirname [info script]] ..]]
set work [pwd]
set ip [file join $work packaged]
source [file join $root boards u55c sources.tcl]
create_project xo_project [file join $work project] -part xcu55c-fsvh2892-2L-e
foreach src $U55C_SOURCES {
    add_files -norecurse [file join $root rtl $src]
}
add_files -norecurse [file join $work bitnet_xrt.v]
set_property top bitnet_xrt [current_fileset]
update_compile_order -fileset sources_1
ipx::package_project -root_dir $ip -vendor bitnet.local -library rtl -taxonomy /KernelIP -import_files -set_current true
set core [ipx::current_core]
set_property sdx_kernel true $core
set_property sdx_kernel_type rtl $core
set_property ipi_drc {ignore_freq_hz true} $core
set_property vitis_drc {ctrl_protocol user_managed} $core
foreach bus {s_axi_control m_axi_main m_axi_mvm m_axi_vec m_axi_attn} {
    if {[llength [ipx::get_bus_interfaces $bus -of_objects $core]] != 1} {
        error "Missing AXI interface $bus"
    }
    ipx::associate_bus_interfaces -busif $bus -clock ap_clk $core
}
set map [ipx::add_memory_map s_axi_control $core]
set block [ipx::add_address_block registers $map]
set_property range 65536 $block
set_property width 32 $block
set reg [ipx::add_register core_id $block]
set_property address_offset 0 $reg
set_property size 32 $reg
set_property access read-only $reg
# Describe implemented AXI pointer registers used by each memory master.
foreach {name offset bus} {
    ddr_addr 0x108 m_axi_main
    mvm_activation_addr 0x208 m_axi_mvm
    vec_a_addr 0x308 m_axi_vec
    attn_q_addr 0x408 m_axi_attn
} {
    set ptr [ipx::add_register $name $block]
    set_property address_offset $offset $ptr
    set_property size 64 $ptr
    set_property access read-write $ptr
    set association [ipx::add_register_parameter ASSOCIATED_BUSIF $ptr]
    set_property value $bus $association
}
set_property slave_memory_map_ref s_axi_control [ipx::get_bus_interfaces s_axi_control -of_objects $core]
ipx::create_xgui_files $core
ipx::update_checksums $core
ipx::check_integrity -kernel $core
ipx::save_core $core
package_xo -xo_path [file join $work bitnet_xrt.xo] -kernel_name bitnet_xrt -ip_directory $ip -ctrl_protocol user_managed
